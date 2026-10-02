#!/usr/bin/env python3
"""Generate a VC-only text wait patch from matching RGB color build artifacts."""
import argparse
from pathlib import Path
import re
import os
import tempfile

BEGIN = '; >>> RGB VC text wait >>>'
END = '; <<< RGB VC text wait <<<'


def symbols(path):
    result = {}
    for line in path.read_text().splitlines():
        m = re.fullmatch(r'([\da-fA-F]+):([\da-fA-F]+) (\S+)', line)
        if m:
            result[m[3]] = (int(m[1], 16), int(m[2], 16))
    return result


def generate(rom_path, sym_path, map_path, patch_path):
    rom = rom_path.read_bytes()
    syms = symbols(sym_path)
    if rom[0x143] != 0xc0:
        raise ValueError('Expected GBC-only color ROM')
    def rom0(name):
        bank, address = syms[name]
        if bank != 0 or not 0 <= address < 0x4000:
            raise ValueError(f'{name} must be in ROM0')
        return address
    wait = rom0('PrintLetterDelay.buttonsNotPressed')
    check = rom0('PrintLetterDelay.checkButtons')
    done = rom0('PrintLetterDelay.done')
    delay = rom0('DelayFrame')
    counter = syms['hFrameCounter'][1]
    if not 0xff80 <= counter < 0xffff:
        raise ValueError('Expected HRAM frame counter')
    expected = bytes([0xf0, counter & 255, 0xa7, 0x20, (check - wait - 5) & 255])
    if rom[wait:wait+5] != expected or done != wait+5:
        raise ValueError('Text wait instructions do not match')
    if rom[delay+4:delay+5] != b'\x76':
        raise ValueError('Expected color DelayFrame HALT loop')
    # Test before waiting, so a completed/zero counter does not gain an extra frame.
    # Return A and Z exactly as the replaced LDH / AND; existing JR NZ stays intact.
    trampoline = (bytes([0xf0, counter & 255, 0xa7, 0xc8, 0xcd])
                  + delay.to_bytes(2, 'little') + bytes([0xf0, counter & 255, 0xa7, 0xc9]))
    raw = patch_path.read_bytes()
    text = raw.decode('utf-8-sig')
    if text.count(BEGIN) != text.count(END) or text.count(BEGIN) > 1:
        raise ValueError('Malformed existing text wait block')
    text = re.sub(re.escape(BEGIN) + r'.*?' + re.escape(END), '', text, flags=re.S)
    occupied = []
    for block in re.split(r'(?m)^\[', text):
        if not re.search(r'(?mi)^Mode\s*=\s*1\s*$', block):
            continue
        addr = re.search(r'(?mi)^Address\s*=\s*0x([\da-f]+)\s*$', block)
        fix = re.search(r'(?mi)^Fixcode\s*=\s*a(\d+):([^\r\n]+)', block)
        single = re.search(r'(?mi)^Fixcode\s*=\s*0x([\da-f]{1,2})\s*$', block)
        if not addr or not (fix or single):
            raise ValueError('Cannot validate an existing Mode 1 patch')
        data = bytes.fromhex(fix[2].split(';')[0]) if fix else bytes([int(single[1], 16)])
        if fix and len(data) != int(fix[1]):
            raise ValueError('Malformed existing Fixcode length')
        start = int(addr[1], 16)
        occupied.append((start, start + len(data)))
    def available(start, size):
        return not any(start < end and first < start+size for first, end in occupied)
    if not available(wait, 3):
        raise ValueError('Text wait overlaps an existing patch')
    in_rom0 = False
    free = None
    for line in map_path.read_text().splitlines():
        if line.startswith('ROM0 bank #0'):
            in_rom0 = True
            continue
        if in_rom0 and re.match(r'^\S', line):
            break
        m = re.search(r'EMPTY: \$([\da-fA-F]+)-\$([\da-fA-F]+)', line) if in_rom0 else None
        if m:
            start, end = max(0x150, int(m[1], 16)), min(0x3ffd, int(m[2], 16))
            for address in range(start, end-len(trampoline)+2):
                if (available(address, len(trampoline))
                        and rom[address:address+len(trampoline)] == bytes(len(trampoline))):
                    free = address
                    break
        if free is not None:
            break
    if free is None:
        raise ValueError('No unused, zero-filled ROM0 space for trampoline')
    entries = [('RGB Text Wait Helper', free, trampoline),
               ('RGB Text Wait', wait, b'\xcd' + free.to_bytes(2, 'little'))]
    lines = [BEGIN, '; Wait only while hFrameCounter is nonzero; keep double speed.']
    for name, address, data in entries:
        lines += [f'[{name}]', 'Mode = 1', f'Address = 0x{address:X}',
                  f'Fixcode = a{len(data)}:{data.hex(" ").upper()}', '']
    lines.append(END)
    # Preserve the original body and BOM. Only append/replace our own block.
    output = text.rstrip('\r\n') + '\r\n\r\n' + '\r\n'.join(lines) + '\r\n'
    encoded = (b'\xef\xbb\xbf' if raw.startswith(b'\xef\xbb\xbf') else b'') + output.encode()
    return encoded, entries


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('build', type=Path)
    p.add_argument('base', choices=['pokered', 'pokegreen', 'pokeblue'])
    p.add_argument('output', type=Path, nargs='?', help='Output .patch; default: update the build patch')
    args = p.parse_args()
    paths = [args.build / (args.base + ext) for ext in ('.gbc', '.sym', '.map', '.patch')]
    output = args.output or paths[3]
    if output.resolve() in [path.resolve() for path in paths[:3]]:
        p.error('Output cannot overwrite ROM, symbols or map')
    encoded, entries = generate(*paths)
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=output.parent, delete=False) as stream:
        temporary = Path(stream.name)
        stream.write(encoded)
    try:
        os.replace(temporary, output)
    finally:
        temporary.unlink(missing_ok=True)
    for name, addr, data in entries:
        print(f'{name}: 0x{addr:06X} {data.hex(" ")}')


if __name__ == '__main__':
    main()
