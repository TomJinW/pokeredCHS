	db DEX_DEWGONG ; pokedex id

	db  90,  70,  80,  70,  95
	;   hp  atk  def  spd  spc

	db WATER, ICE ; type
	db 75 ; catch rate
	db 176 ; base exp

IF GEN_2_GRAPHICS
IF DEF(_RED)
	INCBIN "gfx/pokemon/gs_pokemon/dewgong/front_gold.pic", 0, 1 ; sprite dimensions
ELIF DEF(_GREEN)
	INCBIN "gfx/pokemon/gs_pokemon/dewgong/front_silver.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/crystal_pokemon/dewgong/front.pic", 0, 1 ; sprite dimensions
ENDC
ELIF DEF(_BLUE)
	INCBIN "gfx/pokemon/front/dewgong.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/front_rg/dewgong.pic", 0, 1 ; sprite dimensions
ENDC

	dw DewgongPicFront, DewgongPicBack

	db HEADBUTT, GROWL, AURORA_BEAM, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC,        HORN_DRILL,   BODY_SLAM,    TAKE_DOWN,    DOUBLE_EDGE,  \
	     BUBBLEBEAM,   WATER_GUN,    ICE_BEAM,     BLIZZARD,     HYPER_BEAM,   \
	     PAY_DAY,      RAGE,         MIMIC,        DOUBLE_TEAM,  BIDE,         \
	     SKULL_BASH,   REST,         SUBSTITUTE,   SURF,         STRENGTH
	; end

	db BANK(DewgongPicFront)
