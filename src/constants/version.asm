; Settings-menu version shared by all Red/Green/Blue translation variants.
; Keep the version out of xlsx/data.xlsx.
DEF CHS_VERSION EQUS "\"v130\""
ASSERT STRLEN(CHS_VERSION) > 0 && STRLEN(CHS_VERSION) <= 8
