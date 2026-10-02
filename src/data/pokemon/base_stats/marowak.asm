	db DEX_MAROWAK ; pokedex id

	db  60,  80, 110,  45,  50
	;   hp  atk  def  spd  spc

	db GROUND, GROUND ; type
	db 75 ; catch rate
	db 124 ; base exp

IF GEN_2_GRAPHICS
IF DEF(_RED)
	INCBIN "gfx/pokemon/gs_pokemon/marowak/front_gold.pic", 0, 1 ; sprite dimensions
ELIF DEF(_GREEN)
	INCBIN "gfx/pokemon/gs_pokemon/marowak/front_silver.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/crystal_pokemon/marowak/front.pic", 0, 1 ; sprite dimensions
ENDC
ELIF DEF(_BLUE)
	INCBIN "gfx/pokemon/front/marowak.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/front_rg/marowak.pic", 0, 1 ; sprite dimensions
ENDC

	dw MarowakPicFront, MarowakPicBack

	db BONE_CLUB, GROWL, LEER, FOCUS_ENERGY ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm MEGA_PUNCH,   MEGA_KICK,    TOXIC,        BODY_SLAM,    TAKE_DOWN,    \
	     DOUBLE_EDGE,  BUBBLEBEAM,   WATER_GUN,    ICE_BEAM,     BLIZZARD,     \
	     HYPER_BEAM,   SUBMISSION,   COUNTER,      SEISMIC_TOSS, RAGE,         \
	     EARTHQUAKE,   FISSURE,      DIG,          MIMIC,        DOUBLE_TEAM,  \
	     BIDE,         FIRE_BLAST,   SKULL_BASH,   REST,         SUBSTITUTE,   \
	     STRENGTH
	; end

	db BANK(MarowakPicFront)
