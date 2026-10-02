	db DEX_VICTREEBEL ; pokedex id

	db  80, 105,  65,  70, 100
	;   hp  atk  def  spd  spc

	db GRASS, POISON ; type
	db 45 ; catch rate
	db 191 ; base exp

IF GEN_2_GRAPHICS
IF DEF(_RED)
	INCBIN "gfx/pokemon/gs_pokemon/victreebel/front_gold.pic", 0, 1 ; sprite dimensions
ELIF DEF(_GREEN)
	INCBIN "gfx/pokemon/gs_pokemon/victreebel/front_silver.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/crystal_pokemon/victreebel/front.pic", 0, 1 ; sprite dimensions
ENDC
ELIF DEF(_BLUE)
	INCBIN "gfx/pokemon/front/victreebel.pic", 0, 1 ; sprite dimensions
ELSE
	INCBIN "gfx/pokemon/front_rg/victreebel.pic", 0, 1 ; sprite dimensions
ENDC

	dw VictreebelPicFront, VictreebelPicBack

	db SLEEP_POWDER, STUN_SPORE, ACID, RAZOR_LEAF ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm SWORDS_DANCE, TOXIC,        BODY_SLAM,    TAKE_DOWN,    DOUBLE_EDGE,  \
	     HYPER_BEAM,   RAGE,         MEGA_DRAIN,   SOLARBEAM,    MIMIC,        \
	     DOUBLE_TEAM,  REFLECT,      BIDE,         REST,         SUBSTITUTE,   \
	     CUT
	; end

	db BANK(VictreebelPicFront)
