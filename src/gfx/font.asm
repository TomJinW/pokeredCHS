PokemonLogoGraphics: INCBIN "gfx/title/pokemon_logo.2bpp"
FontGraphics:: INCBIN "gfx/font/font.1bpp"
FontGraphicsEnd::

ABTiles: INCBIN "gfx/font/AB.2bpp"

IF GEN_2_GRAPHICS
HpBarAndStatusGraphics:: INCBIN "gfx/gs/gen2_hp_bar_and_status.2bpp"
HpBarAndStatusGraphicsEnd::

BattleHudTiles1: INCBIN "gfx/gs/gen2_battle_arrow.1bpp"
BattleHudTiles1End:
BattleHudTiles2: INCBIN "gfx/gs/gen2_battle_arrow_lines.1bpp"
BattleHudTiles3: INCBIN "gfx/gs/gen2_battle_arrow_more_lines.1bpp"
BattleHudTiles3End:
ELSE
HpBarAndStatusGraphics::
IF DEF(_BLUE)
INCBIN "gfx/font/font_battle_extra.2bpp"
ELSE
INCBIN "gfx/font/font_battle_extra_RG.2bpp"
ENDC
HpBarAndStatusGraphicsEnd::

BattleHudTiles1: INCBIN "gfx/battle/battle_hud_1.1bpp"
BattleHudTiles1End:
BattleHudTiles2: INCBIN "gfx/battle/battle_hud_2.1bpp"
BattleHudTiles3: INCBIN "gfx/battle/battle_hud_3.1bpp"
BattleHudTiles3End:

ENDC

NintendoCopyrightLogoGraphics:
IF DEF(_BLUE)
INCBIN "gfx/splash/copyright_b.2bpp"
ELSE
INCBIN "gfx/splash/copyright.2bpp"
ENDC

GamefreakLogoGraphics: INCBIN "gfx/title/gamefreak_inc.2bpp"
GamefreakLogoGraphicsEnd:

TextBoxGraphics::
IF DEF(_BLUE)
INCBIN "gfx/font/font_extra.2bpp"
ELSE
INCBIN "gfx/font/font_extra_RG.2bpp"
ENDC
TextBoxGraphicsEnd::

PokedexTileGraphics: INCBIN "gfx/pokedex/pokedex.2bpp"
PokedexTileGraphicsEnd:

WorldMapTileGraphics: INCBIN "gfx/town_map/town_map.2bpp"
WorldMapTileGraphicsEnd:

PlayerCharacterTitleGraphics:
IF DEF(_BLUE)
INCBIN "gfx/title/player_b.2bpp"
ELSE
INCBIN "gfx/title/player.2bpp"
ENDC
PlayerCharacterTitleGraphicsEnd:
