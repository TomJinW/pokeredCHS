	db DEX_ARBOK ; pokedex id

	db  60,  85,  69,  80,  65
	;   hp  atk  def  spd  spc

	db POISON, POISON ; type
	db 90 ; catch rate
	db 147 ; base exp

IF GEN_2_GRAPHICS
IF DEF(_RED)
	INCBIN "gfx/pokemon/gs_pokemon/arbok/front_gold.pic", 0, 1 ; sprite dimensions
ELIF DEF(_GREEN)
	INCBIN "gfx/pokemon/gs_pokemon/arbok/front_silver.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/crystal_pokemon/arbok/front.pic", 0, 1 ; sprite dimensions
ENDC
ELIF DEF(_BLUE)
	INCBIN "gfx/pokemon/front/arbok.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/front_rg/arbok.pic", 0, 1 ; sprite dimensions
ENDC

	dw ArbokPicFront, ArbokPicBack

	db WRAP, LEER, POISON_STING, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC,        BODY_SLAM,    TAKE_DOWN,    DOUBLE_EDGE,  HYPER_BEAM,   \
	     RAGE,         MEGA_DRAIN,   EARTHQUAKE,   FISSURE,      DIG,          \
	     MIMIC,        DOUBLE_TEAM,  BIDE,         SKULL_BASH,   REST,         \
	     ROCK_SLIDE,   SUBSTITUTE,   STRENGTH
	; end

	db BANK(ArbokPicFront)
