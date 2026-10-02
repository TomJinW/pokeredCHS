	db DEX_WEEPINBELL ; pokedex id

	db  65,  90,  50,  55,  85
	;   hp  atk  def  spd  spc

	db GRASS, POISON ; type
	db 120 ; catch rate
	db 151 ; base exp

IF GEN_2_GRAPHICS
IF DEF(_RED)
	INCBIN "gfx/pokemon/gs_pokemon/weepinbell/front_gold.pic", 0, 1 ; sprite dimensions
ELIF DEF(_GREEN)
	INCBIN "gfx/pokemon/gs_pokemon/weepinbell/front_silver.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/crystal_pokemon/weepinbell/front.pic", 0, 1 ; sprite dimensions
ENDC
ELIF DEF(_BLUE)
	INCBIN "gfx/pokemon/front/weepinbell.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/front_rg/weepinbell.pic", 0, 1 ; sprite dimensions
ENDC

	dw WeepinbellPicFront, WeepinbellPicBack

	db VINE_WHIP, GROWTH, WRAP, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm SWORDS_DANCE, TOXIC,        TAKE_DOWN,    DOUBLE_EDGE,  RAGE,         \
	     MEGA_DRAIN,   SOLARBEAM,    MIMIC,        DOUBLE_TEAM,  REFLECT,      \
	     BIDE,         REST,         SUBSTITUTE,   CUT
	; end

	db BANK(WeepinbellPicFront)
