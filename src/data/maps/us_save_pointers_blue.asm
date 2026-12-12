; The ROM addresses in a save of Blue in English, French, German, Spanish and Italian.
; Generated from the original ROMs by pokeg1jpn/ai_misc/gen_us_save_pointers.py

USSaveLanguageTables:
; map pointers, connections, tilesets of each language (US_SAVE_* order)
	dw USMapPointers_EN, USMapConnections_EN, USTilesetPointers_EN
	dw USMapPointers_FR, USMapConnections_FR, USTilesetPointers_FR
	dw USMapPointers_DE, USMapConnections_DE, USTilesetPointers_DE
	dw USMapPointers_ES, USMapConnections_ES, USTilesetPointers_ES
	dw USMapPointers_IT, USMapConnections_IT, USTilesetPointers_IT
	ASSERT NUM_US_SAVE_LANGUAGES == 5

; pokeblue-o.gbc
USMapPointers_EN:
; blocks, text, script of each map (0: unused map)
	dw $42fd, $4f88, $4e5b ; $00 PalletTown
	dw $43ec, $50e4, $4ff1 ; $01 ViridianCity
	dw $45e6, $538b, $5237 ; $02 PewterCity
	dw $4830, $562d, $5480 ; $03 CeruleanCity
	dw $4085, $410e, $410b ; $04 LavenderTown
	dw $4a3f, $586f, $57a1 ; $05 VermilionCity
	dw $40df, $5966, $5956 ; $06 CeladonCity
	dw $4c86, $5a2e, $5a2b ; $07 FuchsiaCity
	dw $4069, $4a81, $4a19 ; $08 CinnabarIsland
	dw $494a, $4936, $4935 ; $09 IndigoPlateau
	dw $4a98, $4c03, $4c00 ; $0a SaffronCity
	dw     0,     0,     0 ; $0b unused
	dw $40fc, $4ab2, $4aaf ; $0c Route1
	dw $407e, $54e6, $54e3 ; $0d Route2
	dw $4255, $5511, $54f8 ; $0e Route3
	dw $43ec, $5671, $5658 ; $0f Route4
	dw $45d2, $56b5, $56b2 ; $10 Route5
	dw $4079, $50c9, $50b0 ; $11 Route6
	dw $4051, $4155, $4152 ; $12 Route7
	dw $41c6, $51cf, $51b6 ; $13 Route8
	dw $46fe, $56d5, $56bc ; $14 Route9
	dw $4356, $534f, $5336 ; $15 Route10
	dw $455f, $5465, $544c ; $16 Route11
	dw $4710, $5675, $55f3 ; $17 Route12
	dw $488b, $5837, $581e ; $18 Route13
	dw $4a12, $59ec, $59d3 ; $19 Route14
	dw $49cc, $57c7, $57ae ; $1a Route15
	dw $4b84, $59b9, $5933 ; $1b Route16
	dw $4ba8, $5b93, $5b7a ; $1c Route17
	dw $4c9c, $5ae0, $5ac7 ; $1d Route18
	dw $4ef1, $5d5d, $5d44 ; $1e Route19
	dw $417d, $4d22, $4ca9 ; $1f Route20
	dw $506d, $5f04, $5eeb ; $20 Route21
	dw $403d, $5175, $4eb2 ; $21 Route22
	dw $43b2, $52f7, $51da ; $22 Route23
	dw $46e7, $544b, $53ad ; $23 Route24
	dw $4810, $5628, $55cb ; $24 Route25
	dw $4209, $416b, $4168 ; $25 RedsHouse1F
	dw $4010, $40cf, $40b0 ; $26 RedsHouse2F
	dw $5bf6, $5b57, $5b3b ; $27 BluesHouse
	dw $41c0, $5082, $4b0e ; $28 OaksLab
	dw $40df, $4263, $425d ; $29 ViridianPokecenter
	dw $5530, $54e0, $546e ; $2a ViridianMart
	dw $41ee, $554f, $554c ; $2b ViridianSchoolHouse
	dw $41de, $558d, $558a ; $2c ViridianNicknameHouse
	dw $4c48, $49ed, $48a4 ; $2d ViridianGym
	dw $420e, $5eb8, $5eb0 ; $2e DiglettsCaveRoute2
	dw $4090, $558a, $5587 ; $2f ViridianForestNorthGate
	dw $41de, $5ef0, $5eed ; $30 Route2TradeHouse
	dw $4090, $55d7, $55d4 ; $31 Route2Gate
	dw $4090, $565f, $565c ; $32 ViridianForestSouthGate
	dw $4000, $5126, $510d ; $33 ViridianForest
	dw $4020, $412b, $40f7 ; $34 Museum1F
	dw $4048, $431a, $4317 ; $35 Museum2F
	dw $4558, $4435, $4387 ; $36 PewterGym
	dw $41de, $55f6, $55f3 ; $37 PewterNidoranHouse
	dw $4010, $4cb7, $4cae ; $38 PewterMart
	dw $41de, $564b, $5648 ; $39 PewterSpeechHouse
	dw $4064, $458d, $4587 ; $3a PewterPokecenter
	dw $5b97, $59e1, $59c8 ; $3b MtMoon1F
	dw $5a91, $5a46, $5a42 ; $3c MtMoonB1F
	dw $6041, $5e34, $5d0b ; $3d MtMoonB2F
	dw $41fe, $5689, $5685 ; $3e CeruleanTrashedHouse
	dw $41de, $56f9, $56f6 ; $3f CeruleanTradeHouse
	dw $468b, $464b, $4645 ; $40 CeruleanPokecenter
	dw $4866, $474a, $46b3 ; $41 CeruleanGym
	dw $588c, $573f, $573c ; $42 BikeShop
	dw $4000, $4898, $4895 ; $43 CeruleanMart
	dw $40ab, $52d5, $52cf ; $44 MtMoonPokecenter
	dw $41fe, $5689, $5685 ; $45 CeruleanTrashedHouse
	dw $6025, $5fa4, $5f33 ; $46 Route5Gate
	dw $4080, $56b0, $56a9 ; $47 UndergroundPathRoute5
	dw $522f, $6252, $624f ; $48 Daycare
	dw $60e8, $60b8, $603d ; $49 Route6Gate
	dw $4080, $56f7, $56ef ; $4a UndergroundPathRoute6
	dw $4080, $56f7, $56ef ; $4b UndergroundPathRoute6
	dw $61af, $617f, $6100 ; $4c Route7Gate
	dw $4080, $5734, $572c ; $4d UndergroundPathRoute7
	dw $4080, $576f, $5769 ; $4e UndergroundPathRoute7Copy
	dw $6271, $6241, $61c7 ; $4f Route8Gate
	dw $41b0, $6291, $6289 ; $50 UndergroundPathRoute8
	dw $40ab, $53c0, $53ba ; $51 RockTunnelPokecenter
	dw $4675, $44f5, $44dc ; $52 RockTunnel1F
	dw $6446, $62df, $62c6 ; $53 PowerPlant
	dw $40c7, $540f, $540c ; $54 Route11Gate1F
	dw $420e, $65c3, $65ba ; $55 DiglettsCaveRoute11
	dw $40db, $5457, $5454 ; $56 Route11Gate2F
	dw $5540, $5507, $5504 ; $57 Route12Gate1F
	dw $6905, $6834, $676a ; $58 BillsHouse
	dw $4064, $4995, $498f ; $59 VermilionPokecenter
	dw $5cd5, $5b84, $5b70 ; $5a PokemonFanClub
	dw $4000, $49e4, $49e1 ; $5b VermilionMart
	dw $4c38, $4ae8, $4a26 ; $5c VermilionGym
	dw $41de, $5b00, $5afc ; $5d VermilionPidgeyHouse
	dw $5cda, $5cbf, $5b52 ; $5e VermilionDock
	dw $52df, $5269, $5265 ; $5f SSAnne1F
	dw $556e, $54db, $539f ; $60 SSAnne2F
	dw $4956, $4935, $4932 ; $61 SSAnne3F
	dw $5666, $5631, $562e ; $62 SSAnneB1F
	dw $5761, $56c7, $56ae ; $63 SSAnneBow
	dw $5851, $57b7, $57b3 ; $64 SSAnneKitchen
	dw $595e, $58a7, $5895 ; $65 SSAnneCaptainsRoom
	dw $5adf, $598f, $5976 ; $66 SSAnne1FRooms
	dw $43c0, $5b6a, $5b4b ; $67 SSAnne2FRooms
	dw $43c0, $5d6e, $5d55 ; $68 SSAnneB1FRooms
	dw     0,     0,     0 ; $69 unused
	dw     0,     0,     0 ; $6a unused
	dw     0,     0,     0 ; $6b unused
	dw $5b04, $5a5f, $5a0a ; $6c VictoryRoad1F
	dw     0,     0,     0 ; $6d unused
	dw     0,     0,     0 ; $6e unused
	dw     0,     0,     0 ; $6f unused
	dw     0,     0,     0 ; $70 unused
	dw $63e9, $6395, $62ae ; $71 LancesRoom
	dw     0,     0,     0 ; $72 unused
	dw     0,     0,     0 ; $73 unused
	dw     0,     0,     0 ; $74 unused
	dw     0,     0,     0 ; $75 unused
	dw $658b, $656a, $649e ; $76 HallOfFame
	dw $4198, $5f29, $5f26 ; $77 UndergroundPathNorthSouth
	dw $6160, $60d7, $5f1e ; $78 ChampionsRoom
	dw $41f4, $5f4d, $5f4a ; $79 UndergroundPathWestEast
	dw $4fde, $4f89, $4f86 ; $7a CeladonMart1F
	dw $6148, $60f8, $60f5 ; $7b CeladonMart2F
	dw $4322, $4228, $4225 ; $7c CeladonMart3F
	dw $43a1, $4359, $4356 ; $7d CeladonMart4F
	dw $45cc, $455b, $43d5 ; $7e CeladonMartRoof
	dw $4684, $465c, $4600 ; $7f CeladonMartElevator
	dw $4716, $4697, $4694 ; $80 CeladonMansion1F
	dw $476c, $473e, $473a ; $81 CeladonMansion2F
	dw $4847, $4793, $4790 ; $82 CeladonMansion3F
	dw $4894, $486e, $486b ; $83 CeladonMansionRoof
	dw $41ee, $5d3d, $5d3a ; $84 CeladonMansionRoofHouse
	dw $40ab, $48be, $48b8 ; $85 CeladonPokecenter
	dw $4b84, $49a6, $490a ; $86 CeladonGym
	dw $5003, $4c8a, $4bbd ; $87 GameCorner
	dw $50bc, $506c, $5069 ; $88 CeladonMart5F
	dw $5131, $50f3, $50f0 ; $89 GameCornerPrizeRoom
	dw $51ee, $5155, $5151 ; $8a CeladonDiner
	dw $524d, $5212, $520e ; $8b CeladonChiefHouse
	dw $52a7, $526c, $5269 ; $8c CeladonHotel
	dw $4064, $48e0, $48da ; $8d LavenderPokecenter
	dw $448c, $442f, $442c ; $8e PokemonTower1F
	dw $4666, $45db, $44f2 ; $8f PokemonTower2F
	dw $4790, $46e5, $46cc ; $90 PokemonTower3F
	dw $48cc, $480f, $47f6 ; $91 PokemonTower4F
	dw $4a89, $499b, $4932 ; $92 PokemonTower5F
	dw $4c95, $4bb1, $4aef ; $93 PokemonTower6F
	dw $4f20, $4e3f, $4d05 ; $94 PokemonTower7F
	dw $41de, $58ac, $58a8 ; $95 MrFujisHouse
	dw $4000, $492f, $492c ; $96 LavenderMart
	dw $41de, $59b2, $59ae ; $97 LavenderCuboneHouse
	dw $5dc1, $5d8b, $5d88 ; $98 FuchsiaMart
	dw $4020, $501d, $5019 ; $99 FuchsiaBillsGrandpasHouse
	dw $4030, $506a, $5064 ; $9a FuchsiaPokecenter
	dw $51ae, $50b9, $50b6 ; $9b WardensHouse
	dw $5426, $52ba, $51ce ; $9c SafariZoneGate
	dw $56ab, $54d6, $543e ; $9d FuchsiaGym
	dw $5723, $56e8, $56e4 ; $9e FuchsiaMeetingRoom
	dw $63be, $6372, $6315 ; $9f SeafoamIslandsB1F
	dw $64fa, $64ae, $6451 ; $a0 SeafoamIslandsB2F
	dw $6706, $669a, $658d ; $a1 SeafoamIslandsB3F
	dw $68fa, $687c, $6799 ; $a2 SeafoamIslandsB4F
	dw $522f, $6073, $6070 ; $a3 VermilionOldRodHouse
	dw $523f, $617f, $617c ; $a4 FuchsiaGoodRodHouse
	dw $43fe, $432c, $42af ; $a5 PokemonMansion1F
	dw $5b27, $58a0, $574b ; $a6 CinnabarGym
	dw $5bf2, $5b91, $5b8d ; $a7 CinnabarLab
	dw $5c6c, $5c25, $5c22 ; $a8 CinnabarLabTradeRoom
	dw $5d16, $5c8b, $5c88 ; $a9 CinnabarLabMetronomeRoom
	dw $5e11, $5d35, $5d32 ; $aa CinnabarLabFossilRoom
	dw $4030, $5e33, $5e2d ; $ab CinnabarPokecenter
	dw $4010, $5e82, $5e7f ; $ac CinnabarMart
	dw $4010, $5e82, $5e7f ; $ad CinnabarMart
	dw $5ccf, $5c7f, $5c5b ; $ae IndigoPlateauLobby
	dw $4000, $5ec7, $5ec4 ; $af CopycatsHouse1F
	dw $4010, $4c74, $4c71 ; $b0 CopycatsHouse2F
	dw $4fe3, $4e03, $4d5d ; $b1 FightingDojo
	dw $53a3, $50ab, $500d ; $b2 SaffronGym
	dw $41de, $5de0, $5ddd ; $b3 SaffronPidgeyHouse
	dw $4000, $540c, $5409 ; $b4 SaffronMart
	dw $54a2, $5469, $544e ; $b5 SilphCo1F
	dw $4064, $553b, $5535 ; $b6 SaffronPokecenter
	dw $41de, $5e3f, $5e3c ; $b7 MrPsychicsHouse
	dw $40c7, $5605, $5602 ; $b8 Route15Gate1F
	dw $40db, $564d, $564a ; $b9 Route15Gate2F
	dw $57e3, $575a, $56be ; $ba Route16Gate1F
	dw $40db, $580e, $580b ; $bb Route16Gate2F
	dw $41de, $65fb, $65f8 ; $bc Route16FlyHouse
	dw $522f, $6482, $647f ; $bd Route12SuperRodHouse
	dw $40c7, $590d, $5876 ; $be Route18Gate1F
	dw $40db, $5978, $5975 ; $bf Route18Gate2F
	dw $489f, $484b, $47e9 ; $c0 SeafoamIslands1F
	dw $674a, $66df, $6683 ; $c1 Route22Gate
	dw $59af, $581b, $579d ; $c2 VictoryRoad2F
	dw $40db, $5563, $5560 ; $c3 Route12Gate2F
	dw $5c3f, $5c15, $5c12 ; $c4 VermilionTradeHouse
	dw $5f86, $5f71, $5f6e ; $c5 DiglettsCave
	dw $4b37, $4a24, $4980 ; $c6 VictoryRoad3F
	dw $4d49, $4c14, $4bca ; $c7 RocketHideoutB1F
	dw $5147, $50c7, $4e27 ; $c8 RocketHideoutB2F
	dw $537f, $52fa, $5225 ; $c9 RocketHideoutB3F
	dw $5650, $5501, $545d ; $ca RocketHideoutB4F
	dw $57a8, $576b, $5710 ; $cb RocketHideoutElevator
	dw     0,     0,     0 ; $cc unused
	dw     0,     0,     0 ; $cd unused
	dw     0,     0,     0 ; $ce unused
	dw $5ec8, $5d86, $5cf1 ; $cf SilphCo2F
	dw $60a6, $5fc4, $5f5b ; $d0 SilphCo3F
	dw $5ea4, $5da0, $5d0b ; $d1 SilphCo4F
	dw $6116, $5fbc, $5f37 ; $d2 SilphCo5F
	dw $636b, $61f6, $61a9 ; $d3 SilphCo6F
	dw $5f57, $5d3f, $5b61 ; $d4 SilphCo7F
	dw $666d, $657d, $6504 ; $d5 SilphCo8F
	dw $6110, $604d, $5fd8 ; $d6 PokemonMansion2F
	dw $6326, $628a, $61ee ; $d7 PokemonMansion3F
	dw $64dd, $6436, $63b9 ; $d8 PokemonMansionB1F
	dw $58dc, $586e, $586b ; $d9 SafariZoneEast
	dw $5a3e, $59ae, $59ab ; $da SafariZoneNorth
	dw $6248, $61b8, $61b5 ; $db SafariZoneWest
	dw $5c1e, $5bb5, $5bb2 ; $dc SafariZoneCenter
	dw $40fb, $5cf0, $5ced ; $dd SafariZoneCenterRestHouse
	dw $637f, $631a, $6317 ; $de SafariZoneSecretHouse
	dw $40fb, $5d2e, $5d2a ; $df SafariZoneWestRestHouse
	dw $40fb, $5d79, $5d75 ; $e0 SafariZoneEastRestHouse
	dw $40fb, $5dc4, $5dc0 ; $e1 SafariZoneNorthRestHouse
	dw $5e5d, $5e0e, $5e0b ; $e2 CeruleanCave2F
	dw $5f58, $5f09, $5ef0 ; $e3 CeruleanCaveB1F
	dw $4d77, $4d10, $4d0d ; $e4 CeruleanCave1F
	dw $41de, $5a54, $5a12 ; $e5 NameRatersHouse
	dw $404c, $4e14, $4e0a ; $e6 CeruleanBadgeHouse
	dw     0,     0,     0 ; $e7 unused
	dw $61a1, $6004, $5feb ; $e8 RockTunnelB1F
	dw $5989, $588b, $57bb ; $e9 SilphCo9F
	dw $625a, $6186, $6139 ; $ea SilphCo10F
	dw $63c8, $62b7, $60fa ; $eb SilphCo11F
	dw $585b, $5833, $57c0 ; $ec SilphCoElevator
	dw     0,     0,     0 ; $ed unused
	dw     0,     0,     0 ; $ee unused
	dw $7d5d, $7d4c, $7d10 ; $ef TradeCenter
	dw $7d91, $7d80, $7d7d ; $f0 Colosseum
	dw     0,     0,     0 ; $f1 unused
	dw     0,     0,     0 ; $f2 unused
	dw     0,     0,     0 ; $f3 unused
	dw     0,     0,     0 ; $f4 unused
	dw $62ad, $6252, $617c ; $f5 LoreleisRoom
	dw $6404, $63a9, $62d7 ; $f6 BrunosRoom
	dw $6561, $6506, $642e ; $f7 AgathasRoom
	ASSERT NUM_MAPS == 248

USMapConnections_EN:
; map, then the blocks of the maps connected north, south, west, east (0: none)
	db $00
	dw $4192, $506d,     0,     0 ; PalletTown
	db $01
	dw $41c8, $40fc, $404e,     0 ; ViridianCity
	db $02
	dw     0, $407e,     0, $4255 ; PewterCity
	db $03
	dw $477d, $45d2, $4416, $46fe ; CeruleanCity
	db $04
	dw $44a0, $4710, $41e1,     0 ; LavenderTown
	db $05
	dw $410f,     0,     0, $455f ; VermilionCity
	db $06
	dw     0,     0, $4b95, $4051 ; CeladonCity
	db $07
	dw     0, $4ef1, $4cb2, $49cc ; FuchsiaCity
	db $08
	dw $5211,     0,     0, $417d ; CinnabarIsland
	db $09
	dw     0, $43b2,     0,     0 ; IndigoPlateau
	db $0a
	dw $4668, $4079, $4058, $41c6 ; SaffronCity
	db $0c
	dw $451a, $42fd,     0,     0 ; Route1
	db $0d
	dw $4714, $43ee,     0,     0 ; Route2
	db $0e
	dw $44fa,     0, $460b,     0 ; Route3
	db $0f
	dw     0, $426b,     0, $4844 ; Route4
	db $10
	dw $495e, $4a9a,     0,     0 ; Route5
	db $11
	dw $4bc6, $4a41,     0,     0 ; Route6
	db $12
	dw     0,     0, $410e, $4aac ; Route7
	db $13
	dw     0,     0, $4abd, $4085 ; Route8
	db $14
	dw     0,     0, $4855, $4356 ; Route9
	db $15
	dw     0, $4085, $4719,     0 ; Route10
	db $16
	dw     0,     0, $4a64, $4800 ; Route11
	db $17
	dw $40c1, $489c, $457a,     0 ; Route12
	db $18
	dw $490e,     0, $4a19,     0 ; Route13
	db $19
	dw     0,     0, $49e7, $488b ; Route14
	db $1a
	dw     0,     0, $4cab, $4aa8 ; Route15
	db $1b
	dw     0, $4ba8,     0, $40f8 ; Route16
	db $1c
	dw $4bfc, $4c9c,     0,     0 ; Route17
	db $1d
	dw $4e5a,     0,     0, $4c9a ; Route18
	db $1e
	dw $4db4,     0, $41ac,     0 ; Route19
	db $1f
	dw     0,     0, $4070, $4f87 ; Route20
	db $20
	dw $4339, $4069,     0,     0 ; Route21
	db $21
	dw $4664,     0,     0, $4400 ; Route22
	db $22
	dw $4986, $403d,     0,     0 ; Route23
	db $23
	dw     0, $4832,     0, $4810 ; Route24
	db $24
	dw     0,     0, $46ee,     0 ; Route25
	db -1 ; end

USTilesetPointers_EN:
; bank, then blocks, graphics, collision of each tileset
	db $19
	dw $45e0, $4000, $1735
	db $19
	dw $5270, $4de0, $1749
	db $1a
	dw $53af, $4daf, $1753
	db $1a
	dw $69ef, $63ef, $1765
	db $19
	dw $5270, $4de0, $1749
	db $1a
	dw $466f, $406f, $1759
	db $1a
	dw $53af, $4daf, $1753
	db $1a
	dw $466f, $406f, $1759
	db $19
	dw $5980, $53a0, $1775
	db $1a
	dw $5bef, $55ff, $177f
	db $1a
	dw $5bef, $55ff, $177f
	db $1b
	dw $7ef0, $7d60, $172f
	db $1a
	dw $5bef, $55ff, $177f
	db $1b
	dw $6930, $6390, $178a
	db $19
	dw $6bf0, $6610, $1795
	db $1b
	dw $45c0, $4000, $179a
	db $19
	dw $7350, $6d60, $17a2
	db $1b
	dw $50c0, $4ca0, $17ac
	db $1b
	dw $5ea0, $58c0, $17b8
	db $19
	dw $6190, $5bb0, $17c0
	db $1b
	dw $72d0, $6d10, $17ca
	db $1b
	dw $7b20, $7670, $17d1
	db $1a
	dw $77ef, $71ef, $17dd
	db $19
	dw $7b50, $76f0, $17f0
	ASSERT NUM_TILESETS == 24

; Pokemon - Version Bleue (France) (SGB Enhanced).gb
USMapPointers_FR:
; blocks, text, script of each map (0: unused map)
	dw $42fd, $4f88, $4e5b ; $00 PalletTown
	dw $43ec, $50e4, $4ff1 ; $01 ViridianCity
	dw $45e6, $538b, $5237 ; $02 PewterCity
	dw $4830, $5632, $5485 ; $03 CeruleanCity
	dw $4085, $410e, $410b ; $04 LavenderTown
	dw $4a3f, $5874, $57a6 ; $05 VermilionCity
	dw $40df, $596b, $595b ; $06 CeladonCity
	dw $4c86, $5a33, $5a30 ; $07 FuchsiaCity
	dw $4069, $4a81, $4a19 ; $08 CinnabarIsland
	dw $494a, $4936, $4935 ; $09 IndigoPlateau
	dw $4a98, $4c03, $4c00 ; $0a SaffronCity
	dw     0,     0,     0 ; $0b unused
	dw $40fc, $4ab2, $4aaf ; $0c Route1
	dw $407e, $54e6, $54e3 ; $0d Route2
	dw $4255, $5511, $54f8 ; $0e Route3
	dw $43ec, $5671, $5658 ; $0f Route4
	dw $45d2, $56b5, $56b2 ; $10 Route5
	dw $4079, $50c9, $50b0 ; $11 Route6
	dw $4051, $4155, $4152 ; $12 Route7
	dw $41c6, $51cf, $51b6 ; $13 Route8
	dw $46fe, $56d5, $56bc ; $14 Route9
	dw $4356, $534f, $5336 ; $15 Route10
	dw $455f, $5465, $544c ; $16 Route11
	dw $4710, $5675, $55f3 ; $17 Route12
	dw $488b, $5837, $581e ; $18 Route13
	dw $4a12, $59ec, $59d3 ; $19 Route14
	dw $49cc, $57c7, $57ae ; $1a Route15
	dw $4b84, $59b9, $5933 ; $1b Route16
	dw $4ba8, $5b93, $5b7a ; $1c Route17
	dw $4c9c, $5ae0, $5ac7 ; $1d Route18
	dw $4ef1, $5d5d, $5d44 ; $1e Route19
	dw $417d, $4d22, $4ca9 ; $1f Route20
	dw $506d, $5f04, $5eeb ; $20 Route21
	dw $403d, $5175, $4eb2 ; $21 Route22
	dw $43b2, $52fa, $51da ; $22 Route23
	dw $46e7, $544e, $53b0 ; $23 Route24
	dw $4810, $562b, $55ce ; $24 Route25
	dw $4209, $416b, $4168 ; $25 RedsHouse1F
	dw $4010, $40cf, $40b0 ; $26 RedsHouse2F
	dw $5bfb, $5b5c, $5b40 ; $27 BluesHouse
	dw $41c0, $5082, $4b0e ; $28 OaksLab
	dw $40df, $4263, $425d ; $29 ViridianPokecenter
	dw $5530, $54e0, $546e ; $2a ViridianMart
	dw $41ee, $554f, $554c ; $2b ViridianSchoolHouse
	dw $41de, $558d, $558a ; $2c ViridianNicknameHouse
	dw $4c8f, $4a34, $48f0 ; $2d ViridianGym
	dw $420e, $5ebb, $5eb3 ; $2e DiglettsCaveRoute2
	dw $4090, $557e, $557b ; $2f ViridianForestNorthGate
	dw $41de, $5ef3, $5ef0 ; $30 Route2TradeHouse
	dw $4090, $55cb, $55c8 ; $31 Route2Gate
	dw $4090, $5653, $5650 ; $32 ViridianForestSouthGate
	dw $4000, $5126, $510d ; $33 ViridianForest
	dw $4020, $412b, $40f7 ; $34 Museum1F
	dw $4048, $431a, $4317 ; $35 Museum2F
	dw $4555, $4432, $4387 ; $36 PewterGym
	dw $41de, $55f6, $55f3 ; $37 PewterNidoranHouse
	dw $4010, $4cfe, $4cf5 ; $38 PewterMart
	dw $41de, $564b, $5648 ; $39 PewterSpeechHouse
	dw $4064, $458a, $4584 ; $3a PewterPokecenter
	dw $5b96, $59e0, $59c7 ; $3b MtMoon1F
	dw $5a94, $5a49, $5a45 ; $3c MtMoonB1F
	dw $6040, $5e33, $5d0a ; $3d MtMoonB2F
	dw $41fe, $5689, $5685 ; $3e CeruleanTrashedHouse
	dw $41de, $56f9, $56f6 ; $3f CeruleanTradeHouse
	dw $4688, $4648, $4642 ; $40 CeruleanPokecenter
	dw $485d, $4741, $46b0 ; $41 CeruleanGym
	dw $588f, $573f, $573c ; $42 BikeShop
	dw $4000, $488f, $488c ; $43 CeruleanMart
	dw $40ab, $52d4, $52ce ; $44 MtMoonPokecenter
	dw $41fe, $5689, $5685 ; $45 CeruleanTrashedHouse
	dw $6028, $5fa7, $5f36 ; $46 Route5Gate
	dw $4080, $56a4, $569d ; $47 UndergroundPathRoute5
	dw $522f, $6252, $624f ; $48 Daycare
	dw $60eb, $60bb, $6040 ; $49 Route6Gate
	dw $4080, $56eb, $56e3 ; $4a UndergroundPathRoute6
	dw $4080, $56eb, $56e3 ; $4b UndergroundPathRoute6
	dw $61b2, $6182, $6103 ; $4c Route7Gate
	dw $4080, $5728, $5720 ; $4d UndergroundPathRoute7
	dw $4080, $5763, $575d ; $4e UndergroundPathRoute7Copy
	dw $6274, $6244, $61ca ; $4f Route8Gate
	dw $41b0, $6294, $628c ; $50 UndergroundPathRoute8
	dw $40ab, $53bf, $53b9 ; $51 RockTunnelPokecenter
	dw $4675, $44f5, $44dc ; $52 RockTunnel1F
	dw $6449, $62e2, $62c9 ; $53 PowerPlant
	dw $40c7, $540e, $540b ; $54 Route11Gate1F
	dw $420e, $65c6, $65bd ; $55 DiglettsCaveRoute11
	dw $40db, $5456, $5453 ; $56 Route11Gate2F
	dw $553f, $5506, $5503 ; $57 Route12Gate1F
	dw $6908, $6837, $676d ; $58 BillsHouse
	dw $4064, $498c, $4986 ; $59 VermilionPokecenter
	dw $5cd5, $5b84, $5b70 ; $5a PokemonFanClub
	dw $4000, $49db, $49d8 ; $5b VermilionMart
	dw $4c30, $4ae0, $4a1d ; $5c VermilionGym
	dw $41de, $5b03, $5aff ; $5d VermilionPidgeyHouse
	dw $5cdd, $5cc2, $5b55 ; $5e VermilionDock
	dw $52df, $5269, $5265 ; $5f SSAnne1F
	dw $556e, $54db, $539f ; $60 SSAnne2F
	dw $4956, $4935, $4932 ; $61 SSAnne3F
	dw $5666, $5631, $562e ; $62 SSAnneB1F
	dw $5761, $56c7, $56ae ; $63 SSAnneBow
	dw $5851, $57b7, $57b3 ; $64 SSAnneKitchen
	dw $595e, $58a7, $5895 ; $65 SSAnneCaptainsRoom
	dw $5adf, $598f, $5976 ; $66 SSAnne1FRooms
	dw $43c0, $5b6a, $5b4b ; $67 SSAnne2FRooms
	dw $43c0, $5d6e, $5d55 ; $68 SSAnneB1FRooms
	dw     0,     0,     0 ; $69 unused
	dw     0,     0,     0 ; $6a unused
	dw     0,     0,     0 ; $6b unused
	dw $5af8, $5a53, $59fe ; $6c VictoryRoad1F
	dw     0,     0,     0 ; $6d unused
	dw     0,     0,     0 ; $6e unused
	dw     0,     0,     0 ; $6f unused
	dw     0,     0,     0 ; $70 unused
	dw $63e9, $6395, $62ae ; $71 LancesRoom
	dw     0,     0,     0 ; $72 unused
	dw     0,     0,     0 ; $73 unused
	dw     0,     0,     0 ; $74 unused
	dw     0,     0,     0 ; $75 unused
	dw $658b, $656a, $649e ; $76 HallOfFame
	dw $4198, $5f29, $5f26 ; $77 UndergroundPathNorthSouth
	dw $61a1, $6118, $5f5f ; $78 ChampionsRoom
	dw $41f4, $5f4d, $5f4a ; $79 UndergroundPathWestEast
	dw $4fde, $4f89, $4f86 ; $7a CeladonMart1F
	dw $6148, $60f8, $60f5 ; $7b CeladonMart2F
	dw $4322, $4228, $4225 ; $7c CeladonMart3F
	dw $43a1, $4359, $4356 ; $7d CeladonMart4F
	dw $45cc, $455b, $43d5 ; $7e CeladonMartRoof
	dw $4684, $465c, $4600 ; $7f CeladonMartElevator
	dw $4716, $4697, $4694 ; $80 CeladonMansion1F
	dw $476c, $473e, $473a ; $81 CeladonMansion2F
	dw $4847, $4793, $4790 ; $82 CeladonMansion3F
	dw $4894, $486e, $486b ; $83 CeladonMansionRoof
	dw $41ee, $5d40, $5d3d ; $84 CeladonMansionRoofHouse
	dw $40ab, $48be, $48b8 ; $85 CeladonPokecenter
	dw $4b82, $49a4, $490a ; $86 CeladonGym
	dw $5002, $4c88, $4bbb ; $87 GameCorner
	dw $50bb, $506b, $5068 ; $88 CeladonMart5F
	dw $5130, $50f2, $50ef ; $89 GameCornerPrizeRoom
	dw $51ed, $5154, $5150 ; $8a CeladonDiner
	dw $524c, $5211, $520d ; $8b CeladonChiefHouse
	dw $52a6, $526b, $5268 ; $8c CeladonHotel
	dw $4064, $48d7, $48d1 ; $8d LavenderPokecenter
	dw $448c, $442f, $442c ; $8e PokemonTower1F
	dw $4666, $45db, $44f2 ; $8f PokemonTower2F
	dw $4790, $46e5, $46cc ; $90 PokemonTower3F
	dw $48cc, $480f, $47f6 ; $91 PokemonTower4F
	dw $4a89, $499b, $4932 ; $92 PokemonTower5F
	dw $4c95, $4bb1, $4aef ; $93 PokemonTower6F
	dw $4f20, $4e3f, $4d05 ; $94 PokemonTower7F
	dw $41de, $58af, $58ab ; $95 MrFujisHouse
	dw $4000, $4926, $4923 ; $96 LavenderMart
	dw $41de, $59b5, $59b1 ; $97 LavenderCuboneHouse
	dw $5dc4, $5d8e, $5d8b ; $98 FuchsiaMart
	dw $4020, $5065, $5061 ; $99 FuchsiaBillsGrandpasHouse
	dw $4030, $50b2, $50ac ; $9a FuchsiaPokecenter
	dw $51f6, $5101, $50fe ; $9b WardensHouse
	dw $546e, $5302, $5216 ; $9c SafariZoneGate
	dw $56ef, $551a, $5486 ; $9d FuchsiaGym
	dw $5767, $572c, $5728 ; $9e FuchsiaMeetingRoom
	dw $63be, $6372, $6315 ; $9f SeafoamIslandsB1F
	dw $64fa, $64ae, $6451 ; $a0 SeafoamIslandsB2F
	dw $6706, $669a, $658d ; $a1 SeafoamIslandsB3F
	dw $68fa, $687c, $6799 ; $a2 SeafoamIslandsB4F
	dw $522f, $6073, $6070 ; $a3 VermilionOldRodHouse
	dw $523f, $617f, $617c ; $a4 FuchsiaGoodRodHouse
	dw $43fe, $432c, $42af ; $a5 PokemonMansion1F
	dw $5b68, $58e1, $578f ; $a6 CinnabarGym
	dw $5c33, $5bd2, $5bce ; $a7 CinnabarLab
	dw $5cad, $5c66, $5c63 ; $a8 CinnabarLabTradeRoom
	dw $5d57, $5ccc, $5cc9 ; $a9 CinnabarLabMetronomeRoom
	dw $5e52, $5d76, $5d73 ; $aa CinnabarLabFossilRoom
	dw $4030, $5e74, $5e6e ; $ab CinnabarPokecenter
	dw $4010, $5ec3, $5ec0 ; $ac CinnabarMart
	dw $4010, $5ec3, $5ec0 ; $ad CinnabarMart
	dw $5cd4, $5c84, $5c60 ; $ae IndigoPlateauLobby
	dw $4000, $5f08, $5f05 ; $af CopycatsHouse1F
	dw $4010, $4c6c, $4c69 ; $b0 CopycatsHouse2F
	dw $4fdb, $4dfb, $4d55 ; $b1 FightingDojo
	dw $5397, $509f, $5005 ; $b2 SaffronGym
	dw $41de, $5de3, $5de0 ; $b3 SaffronPidgeyHouse
	dw $4000, $5400, $53fd ; $b4 SaffronMart
	dw $5496, $545d, $5442 ; $b5 SilphCo1F
	dw $4064, $552f, $5529 ; $b6 SaffronPokecenter
	dw $41de, $5e42, $5e3f ; $b7 MrPsychicsHouse
	dw $40c7, $5604, $5601 ; $b8 Route15Gate1F
	dw $40db, $564c, $5649 ; $b9 Route15Gate2F
	dw $57e2, $5759, $56bd ; $ba Route16Gate1F
	dw $40db, $580d, $580a ; $bb Route16Gate2F
	dw $41de, $65fe, $65fb ; $bc Route16FlyHouse
	dw $522f, $6482, $647f ; $bd Route12SuperRodHouse
	dw $40c7, $590c, $5875 ; $be Route18Gate1F
	dw $40db, $5977, $5974 ; $bf Route18Gate2F
	dw $489f, $484b, $47e9 ; $c0 SeafoamIslands1F
	dw $674d, $66e2, $6686 ; $c1 Route22Gate
	dw $59b2, $581e, $57a0 ; $c2 VictoryRoad2F
	dw $40db, $5562, $555f ; $c3 Route12Gate2F
	dw $5c44, $5c1a, $5c17 ; $c4 VermilionTradeHouse
	dw $5f86, $5f71, $5f6e ; $c5 DiglettsCave
	dw $4b37, $4a24, $4980 ; $c6 VictoryRoad3F
	dw $4d49, $4c14, $4bca ; $c7 RocketHideoutB1F
	dw $5147, $50c7, $4e27 ; $c8 RocketHideoutB2F
	dw $537f, $52fa, $5225 ; $c9 RocketHideoutB3F
	dw $5650, $5501, $545d ; $ca RocketHideoutB4F
	dw $57a8, $576b, $5710 ; $cb RocketHideoutElevator
	dw     0,     0,     0 ; $cc unused
	dw     0,     0,     0 ; $cd unused
	dw     0,     0,     0 ; $ce unused
	dw $5ec8, $5d86, $5cf1 ; $cf SilphCo2F
	dw $60a6, $5fc4, $5f5b ; $d0 SilphCo3F
	dw $5ea9, $5da5, $5d10 ; $d1 SilphCo4F
	dw $611b, $5fc1, $5f3c ; $d2 SilphCo5F
	dw $6370, $61fb, $61ae ; $d3 SilphCo6F
	dw $5f5a, $5d42, $5b64 ; $d4 SilphCo7F
	dw $666d, $657d, $6504 ; $d5 SilphCo8F
	dw $6113, $6050, $5fdb ; $d6 PokemonMansion2F
	dw $6329, $628d, $61f1 ; $d7 PokemonMansion3F
	dw $64e0, $6439, $63bc ; $d8 PokemonMansionB1F
	dw $58dc, $586e, $586b ; $d9 SafariZoneEast
	dw $5a3e, $59ae, $59ab ; $da SafariZoneNorth
	dw $6247, $61b7, $61b4 ; $db SafariZoneWest
	dw $5c1e, $5bb5, $5bb2 ; $dc SafariZoneCenter
	dw $40fb, $5cf0, $5ced ; $dd SafariZoneCenterRestHouse
	dw $637e, $6319, $6316 ; $de SafariZoneSecretHouse
	dw $40fb, $5d2e, $5d2a ; $df SafariZoneWestRestHouse
	dw $40fb, $5d79, $5d75 ; $e0 SafariZoneEastRestHouse
	dw $40fb, $5dc4, $5dc0 ; $e1 SafariZoneNorthRestHouse
	dw $5e5d, $5e0e, $5e0b ; $e2 CeruleanCave2F
	dw $5f58, $5f09, $5ef0 ; $e3 CeruleanCaveB1F
	dw $4dbe, $4d57, $4d54 ; $e4 CeruleanCave1F
	dw $41de, $5a57, $5a15 ; $e5 NameRatersHouse
	dw $404c, $4e5b, $4e51 ; $e6 CeruleanBadgeHouse
	dw     0,     0,     0 ; $e7 unused
	dw $61a1, $6004, $5feb ; $e8 RockTunnelB1F
	dw $597d, $587f, $57af ; $e9 SilphCo9F
	dw $625a, $6186, $6139 ; $ea SilphCo10F
	dw $63c8, $62b7, $60fa ; $eb SilphCo11F
	dw $585b, $5833, $57c0 ; $ec SilphCoElevator
	dw     0,     0,     0 ; $ed unused
	dw     0,     0,     0 ; $ee unused
	dw $7d5d, $7d4c, $7d10 ; $ef TradeCenter
	dw $7d91, $7d80, $7d7d ; $f0 Colosseum
	dw     0,     0,     0 ; $f1 unused
	dw     0,     0,     0 ; $f2 unused
	dw     0,     0,     0 ; $f3 unused
	dw     0,     0,     0 ; $f4 unused
	dw $62ee, $6293, $61bd ; $f5 LoreleisRoom
	dw $6445, $63ea, $6318 ; $f6 BrunosRoom
	dw $65a2, $6547, $646f ; $f7 AgathasRoom
	ASSERT NUM_MAPS == 248

USMapConnections_FR:
; map, then the blocks of the maps connected north, south, west, east (0: none)
	db $00
	dw $4192, $506d,     0,     0 ; PalletTown
	db $01
	dw $41c8, $40fc, $404e,     0 ; ViridianCity
	db $02
	dw     0, $407e,     0, $4255 ; PewterCity
	db $03
	dw $477d, $45d2, $4416, $46fe ; CeruleanCity
	db $04
	dw $44a0, $4710, $41e1,     0 ; LavenderTown
	db $05
	dw $410f,     0,     0, $455f ; VermilionCity
	db $06
	dw     0,     0, $4b95, $4051 ; CeladonCity
	db $07
	dw     0, $4ef1, $4cb2, $49cc ; FuchsiaCity
	db $08
	dw $5211,     0,     0, $417d ; CinnabarIsland
	db $09
	dw     0, $43b2,     0,     0 ; IndigoPlateau
	db $0a
	dw $4668, $4079, $4058, $41c6 ; SaffronCity
	db $0c
	dw $451a, $42fd,     0,     0 ; Route1
	db $0d
	dw $4714, $43ee,     0,     0 ; Route2
	db $0e
	dw $44fa,     0, $460b,     0 ; Route3
	db $0f
	dw     0, $426b,     0, $4844 ; Route4
	db $10
	dw $495e, $4a9a,     0,     0 ; Route5
	db $11
	dw $4bc6, $4a41,     0,     0 ; Route6
	db $12
	dw     0,     0, $410e, $4aac ; Route7
	db $13
	dw     0,     0, $4abd, $4085 ; Route8
	db $14
	dw     0,     0, $4855, $4356 ; Route9
	db $15
	dw     0, $4085, $4719,     0 ; Route10
	db $16
	dw     0,     0, $4a64, $4800 ; Route11
	db $17
	dw $40c1, $489c, $457a,     0 ; Route12
	db $18
	dw $490e,     0, $4a19,     0 ; Route13
	db $19
	dw     0,     0, $49e7, $488b ; Route14
	db $1a
	dw     0,     0, $4cab, $4aa8 ; Route15
	db $1b
	dw     0, $4ba8,     0, $40f8 ; Route16
	db $1c
	dw $4bfc, $4c9c,     0,     0 ; Route17
	db $1d
	dw $4e5a,     0,     0, $4c9a ; Route18
	db $1e
	dw $4db4,     0, $41ac,     0 ; Route19
	db $1f
	dw     0,     0, $4070, $4f87 ; Route20
	db $20
	dw $4339, $4069,     0,     0 ; Route21
	db $21
	dw $4664,     0,     0, $4400 ; Route22
	db $22
	dw $4986, $403d,     0,     0 ; Route23
	db $23
	dw     0, $4832,     0, $4810 ; Route24
	db $24
	dw     0,     0, $46ee,     0 ; Route25
	db -1 ; end

USTilesetPointers_FR:
; bank, then blocks, graphics, collision of each tileset
	db $19
	dw $45e0, $4000, $1732
	db $19
	dw $5270, $4de0, $1746
	db $1a
	dw $53bf, $4dbf, $1750
	db $1a
	dw $69ff, $63ff, $1762
	db $19
	dw $5270, $4de0, $1746
	db $1a
	dw $467f, $407f, $1756
	db $1a
	dw $53bf, $4dbf, $1750
	db $1a
	dw $467f, $407f, $1756
	db $19
	dw $5980, $53a0, $1772
	db $1a
	dw $5bff, $560f, $177c
	db $1a
	dw $5bff, $560f, $177c
	db $1b
	dw $7ef0, $7d60, $172c
	db $1a
	dw $5bff, $560f, $177c
	db $1b
	dw $6930, $6390, $1787
	db $19
	dw $6bf0, $6610, $1792
	db $1b
	dw $45c0, $4000, $1797
	db $19
	dw $7350, $6d60, $179f
	db $1b
	dw $50c0, $4ca0, $17a9
	db $1b
	dw $5ea0, $58c0, $17b5
	db $19
	dw $6190, $5bb0, $17bd
	db $1b
	dw $72d0, $6d10, $17c7
	db $1b
	dw $7b20, $7670, $17ce
	db $1a
	dw $77ff, $71ff, $17da
	db $19
	dw $7b50, $76f0, $17ed
	ASSERT NUM_TILESETS == 24

; Pokemon - Blaue Edition (Germany) (SGB Enhanced).gb
USMapPointers_DE:
; blocks, text, script of each map (0: unused map)
	dw $42fd, $4f88, $4e5b ; $00 PalletTown
	dw $43ec, $50e4, $4ff1 ; $01 ViridianCity
	dw $45e6, $538b, $5237 ; $02 PewterCity
	dw $4830, $5632, $5485 ; $03 CeruleanCity
	dw $4085, $410e, $410b ; $04 LavenderTown
	dw $4a3f, $5874, $57a6 ; $05 VermilionCity
	dw $40df, $596b, $595b ; $06 CeladonCity
	dw $4c86, $5a33, $5a30 ; $07 FuchsiaCity
	dw $4069, $4a81, $4a19 ; $08 CinnabarIsland
	dw $494a, $4936, $4935 ; $09 IndigoPlateau
	dw $4a98, $4c03, $4c00 ; $0a SaffronCity
	dw     0,     0,     0 ; $0b unused
	dw $40fc, $4ab2, $4aaf ; $0c Route1
	dw $407e, $54e6, $54e3 ; $0d Route2
	dw $4255, $5511, $54f8 ; $0e Route3
	dw $43ec, $5671, $5658 ; $0f Route4
	dw $45d2, $56b5, $56b2 ; $10 Route5
	dw $4079, $50c9, $50b0 ; $11 Route6
	dw $4051, $4155, $4152 ; $12 Route7
	dw $41c6, $51cf, $51b6 ; $13 Route8
	dw $46fe, $56d5, $56bc ; $14 Route9
	dw $4356, $534f, $5336 ; $15 Route10
	dw $455f, $5465, $544c ; $16 Route11
	dw $4710, $5675, $55f3 ; $17 Route12
	dw $488b, $5837, $581e ; $18 Route13
	dw $4a12, $59ec, $59d3 ; $19 Route14
	dw $49cc, $57c7, $57ae ; $1a Route15
	dw $4b84, $59b9, $5933 ; $1b Route16
	dw $4ba8, $5b93, $5b7a ; $1c Route17
	dw $4c9c, $5ae0, $5ac7 ; $1d Route18
	dw $4ef1, $5d5d, $5d44 ; $1e Route19
	dw $417d, $4d22, $4ca9 ; $1f Route20
	dw $506d, $5f04, $5eeb ; $20 Route21
	dw $403d, $5175, $4eb2 ; $21 Route22
	dw $43b2, $52f0, $51da ; $22 Route23
	dw $46e7, $5444, $53a6 ; $23 Route24
	dw $4810, $5621, $55c4 ; $24 Route25
	dw $4209, $416b, $4168 ; $25 RedsHouse1F
	dw $4010, $40cf, $40b0 ; $26 RedsHouse2F
	dw $5bfb, $5b5c, $5b40 ; $27 BluesHouse
	dw $41c0, $5082, $4b0e ; $28 OaksLab
	dw $40df, $4263, $425d ; $29 ViridianPokecenter
	dw $5530, $54e0, $546e ; $2a ViridianMart
	dw $41ee, $554f, $554c ; $2b ViridianSchoolHouse
	dw $41de, $558d, $558a ; $2c ViridianNicknameHouse
	dw $4c9e, $4a43, $48fa ; $2d ViridianGym
	dw $420e, $5eb8, $5eb0 ; $2e DiglettsCaveRoute2
	dw $4090, $558a, $5587 ; $2f ViridianForestNorthGate
	dw $41de, $5ef0, $5eed ; $30 Route2TradeHouse
	dw $4090, $55d7, $55d4 ; $31 Route2Gate
	dw $4090, $565f, $565c ; $32 ViridianForestSouthGate
	dw $4000, $5126, $510d ; $33 ViridianForest
	dw $4020, $412b, $40f7 ; $34 Museum1F
	dw $4048, $431a, $4317 ; $35 Museum2F
	dw $455a, $4437, $4387 ; $36 PewterGym
	dw $41de, $55f6, $55f3 ; $37 PewterNidoranHouse
	dw $4010, $4d0d, $4d04 ; $38 PewterMart
	dw $41de, $564b, $5648 ; $39 PewterSpeechHouse
	dw $4064, $458f, $4589 ; $3a PewterPokecenter
	dw $5b9a, $59e4, $59cb ; $3b MtMoon1F
	dw $5a8a, $5a3f, $5a3b ; $3c MtMoonB1F
	dw $6044, $5e37, $5d0e ; $3d MtMoonB2F
	dw $41fe, $5689, $5685 ; $3e CeruleanTrashedHouse
	dw $41de, $56f9, $56f6 ; $3f CeruleanTradeHouse
	dw $468d, $464d, $4647 ; $40 CeruleanPokecenter
	dw $4866, $474a, $46b5 ; $41 CeruleanGym
	dw $588c, $573f, $573c ; $42 BikeShop
	dw $4000, $4898, $4895 ; $43 CeruleanMart
	dw $40ab, $52d8, $52d2 ; $44 MtMoonPokecenter
	dw $41fe, $5689, $5685 ; $45 CeruleanTrashedHouse
	dw $6025, $5fa4, $5f33 ; $46 Route5Gate
	dw $4080, $56b0, $56a9 ; $47 UndergroundPathRoute5
	dw $522f, $6252, $624f ; $48 Daycare
	dw $60e8, $60b8, $603d ; $49 Route6Gate
	dw $4080, $56f7, $56ef ; $4a UndergroundPathRoute6
	dw $4080, $56f7, $56ef ; $4b UndergroundPathRoute6
	dw $61af, $617f, $6100 ; $4c Route7Gate
	dw $4080, $5734, $572c ; $4d UndergroundPathRoute7
	dw $4080, $576f, $5769 ; $4e UndergroundPathRoute7Copy
	dw $6271, $6241, $61c7 ; $4f Route8Gate
	dw $41b0, $6291, $6289 ; $50 UndergroundPathRoute8
	dw $40ab, $53c3, $53bd ; $51 RockTunnelPokecenter
	dw $4675, $44f5, $44dc ; $52 RockTunnel1F
	dw $6446, $62df, $62c6 ; $53 PowerPlant
	dw $40c7, $5412, $540f ; $54 Route11Gate1F
	dw $420e, $65c3, $65ba ; $55 DiglettsCaveRoute11
	dw $40db, $545a, $5457 ; $56 Route11Gate2F
	dw $5543, $550a, $5507 ; $57 Route12Gate1F
	dw $6905, $6834, $676a ; $58 BillsHouse
	dw $4064, $4995, $498f ; $59 VermilionPokecenter
	dw $5cd5, $5b84, $5b70 ; $5a PokemonFanClub
	dw $4000, $49e4, $49e1 ; $5b VermilionMart
	dw $4c36, $4ae6, $4a26 ; $5c VermilionGym
	dw $41de, $5b00, $5afc ; $5d VermilionPidgeyHouse
	dw $5cda, $5cbf, $5b52 ; $5e VermilionDock
	dw $52df, $5269, $5265 ; $5f SSAnne1F
	dw $556e, $54db, $539f ; $60 SSAnne2F
	dw $4956, $4935, $4932 ; $61 SSAnne3F
	dw $5666, $5631, $562e ; $62 SSAnneB1F
	dw $5761, $56c7, $56ae ; $63 SSAnneBow
	dw $5851, $57b7, $57b3 ; $64 SSAnneKitchen
	dw $595e, $58a7, $5895 ; $65 SSAnneCaptainsRoom
	dw $5adf, $598f, $5976 ; $66 SSAnne1FRooms
	dw $43c0, $5b6a, $5b4b ; $67 SSAnne2FRooms
	dw $43c0, $5d6e, $5d55 ; $68 SSAnneB1FRooms
	dw     0,     0,     0 ; $69 unused
	dw     0,     0,     0 ; $6a unused
	dw     0,     0,     0 ; $6b unused
	dw $5b04, $5a5f, $5a0a ; $6c VictoryRoad1F
	dw     0,     0,     0 ; $6d unused
	dw     0,     0,     0 ; $6e unused
	dw     0,     0,     0 ; $6f unused
	dw     0,     0,     0 ; $70 unused
	dw $63e9, $6395, $62ae ; $71 LancesRoom
	dw     0,     0,     0 ; $72 unused
	dw     0,     0,     0 ; $73 unused
	dw     0,     0,     0 ; $74 unused
	dw     0,     0,     0 ; $75 unused
	dw $658b, $656a, $649e ; $76 HallOfFame
	dw $4198, $5f29, $5f26 ; $77 UndergroundPathNorthSouth
	dw $61b3, $612a, $5f71 ; $78 ChampionsRoom
	dw $41f4, $5f4d, $5f4a ; $79 UndergroundPathWestEast
	dw $4fde, $4f89, $4f86 ; $7a CeladonMart1F
	dw $6148, $60f8, $60f5 ; $7b CeladonMart2F
	dw $4322, $4228, $4225 ; $7c CeladonMart3F
	dw $43a1, $4359, $4356 ; $7d CeladonMart4F
	dw $45cc, $455b, $43d5 ; $7e CeladonMartRoof
	dw $4684, $465c, $4600 ; $7f CeladonMartElevator
	dw $4716, $4697, $4694 ; $80 CeladonMansion1F
	dw $476c, $473e, $473a ; $81 CeladonMansion2F
	dw $4847, $4793, $4790 ; $82 CeladonMansion3F
	dw $4894, $486e, $486b ; $83 CeladonMansionRoof
	dw $41ee, $5d3d, $5d3a ; $84 CeladonMansionRoofHouse
	dw $40ab, $48be, $48b8 ; $85 CeladonPokecenter
	dw $4b86, $49a8, $490a ; $86 CeladonGym
	dw $5006, $4c8c, $4bbf ; $87 GameCorner
	dw $50bf, $506f, $506c ; $88 CeladonMart5F
	dw $5134, $50f6, $50f3 ; $89 GameCornerPrizeRoom
	dw $51f1, $5158, $5154 ; $8a CeladonDiner
	dw $5250, $5215, $5211 ; $8b CeladonChiefHouse
	dw $52aa, $526f, $526c ; $8c CeladonHotel
	dw $4064, $48e0, $48da ; $8d LavenderPokecenter
	dw $448c, $442f, $442c ; $8e PokemonTower1F
	dw $4666, $45db, $44f2 ; $8f PokemonTower2F
	dw $4790, $46e5, $46cc ; $90 PokemonTower3F
	dw $48cc, $480f, $47f6 ; $91 PokemonTower4F
	dw $4a89, $499b, $4932 ; $92 PokemonTower5F
	dw $4c95, $4bb1, $4aef ; $93 PokemonTower6F
	dw $4f20, $4e3f, $4d05 ; $94 PokemonTower7F
	dw $41de, $58ac, $58a8 ; $95 MrFujisHouse
	dw $4000, $492f, $492c ; $96 LavenderMart
	dw $41de, $59b2, $59ae ; $97 LavenderCuboneHouse
	dw $5dc1, $5d8b, $5d88 ; $98 FuchsiaMart
	dw $4020, $5072, $506e ; $99 FuchsiaBillsGrandpasHouse
	dw $4030, $50bf, $50b9 ; $9a FuchsiaPokecenter
	dw $5203, $510e, $510b ; $9b WardensHouse
	dw $547b, $530f, $5223 ; $9c SafariZoneGate
	dw $5702, $552d, $5493 ; $9d FuchsiaGym
	dw $577a, $573f, $573b ; $9e FuchsiaMeetingRoom
	dw $63be, $6372, $6315 ; $9f SeafoamIslandsB1F
	dw $64fa, $64ae, $6451 ; $a0 SeafoamIslandsB2F
	dw $6706, $669a, $658d ; $a1 SeafoamIslandsB3F
	dw $68fa, $687c, $6799 ; $a2 SeafoamIslandsB4F
	dw $522f, $6073, $6070 ; $a3 VermilionOldRodHouse
	dw $523f, $617f, $617c ; $a4 FuchsiaGoodRodHouse
	dw $43fe, $432c, $42af ; $a5 PokemonMansion1F
	dw $5b7a, $58f3, $57a2 ; $a6 CinnabarGym
	dw $5c45, $5be4, $5be0 ; $a7 CinnabarLab
	dw $5cbf, $5c78, $5c75 ; $a8 CinnabarLabTradeRoom
	dw $5d69, $5cde, $5cdb ; $a9 CinnabarLabMetronomeRoom
	dw $5e64, $5d88, $5d85 ; $aa CinnabarLabFossilRoom
	dw $4030, $5e86, $5e80 ; $ab CinnabarPokecenter
	dw $4010, $5ed5, $5ed2 ; $ac CinnabarMart
	dw $4010, $5ed5, $5ed2 ; $ad CinnabarMart
	dw $5cd4, $5c84, $5c60 ; $ae IndigoPlateauLobby
	dw $4000, $5f1a, $5f17 ; $af CopycatsHouse1F
	dw $4010, $4c72, $4c6f ; $b0 CopycatsHouse2F
	dw $4fe1, $4e01, $4d5b ; $b1 FightingDojo
	dw $53a3, $50ab, $500b ; $b2 SaffronGym
	dw $41de, $5de0, $5ddd ; $b3 SaffronPidgeyHouse
	dw $4000, $540c, $5409 ; $b4 SaffronMart
	dw $54a2, $5469, $544e ; $b5 SilphCo1F
	dw $4064, $553b, $5535 ; $b6 SaffronPokecenter
	dw $41de, $5e3f, $5e3c ; $b7 MrPsychicsHouse
	dw $40c7, $5608, $5605 ; $b8 Route15Gate1F
	dw $40db, $5650, $564d ; $b9 Route15Gate2F
	dw $57e6, $575d, $56c1 ; $ba Route16Gate1F
	dw $40db, $5811, $580e ; $bb Route16Gate2F
	dw $41de, $65fb, $65f8 ; $bc Route16FlyHouse
	dw $522f, $6482, $647f ; $bd Route12SuperRodHouse
	dw $40c7, $5910, $5879 ; $be Route18Gate1F
	dw $40db, $597b, $5978 ; $bf Route18Gate2F
	dw $489f, $484b, $47e9 ; $c0 SeafoamIslands1F
	dw $674a, $66df, $6683 ; $c1 Route22Gate
	dw $59a8, $5814, $5796 ; $c2 VictoryRoad2F
	dw $40db, $5566, $5563 ; $c3 Route12Gate2F
	dw $5c44, $5c1a, $5c17 ; $c4 VermilionTradeHouse
	dw $5f86, $5f71, $5f6e ; $c5 DiglettsCave
	dw $4b37, $4a24, $4980 ; $c6 VictoryRoad3F
	dw $4d49, $4c14, $4bca ; $c7 RocketHideoutB1F
	dw $5147, $50c7, $4e27 ; $c8 RocketHideoutB2F
	dw $537f, $52fa, $5225 ; $c9 RocketHideoutB3F
	dw $5650, $5501, $545d ; $ca RocketHideoutB4F
	dw $57a8, $576b, $5710 ; $cb RocketHideoutElevator
	dw     0,     0,     0 ; $cc unused
	dw     0,     0,     0 ; $cd unused
	dw     0,     0,     0 ; $ce unused
	dw $5ec8, $5d86, $5cf1 ; $cf SilphCo2F
	dw $60a6, $5fc4, $5f5b ; $d0 SilphCo3F
	dw $5ea9, $5da5, $5d10 ; $d1 SilphCo4F
	dw $611b, $5fc1, $5f3c ; $d2 SilphCo5F
	dw $6370, $61fb, $61ae ; $d3 SilphCo6F
	dw $5f50, $5d38, $5b5a ; $d4 SilphCo7F
	dw $666d, $657d, $6504 ; $d5 SilphCo8F
	dw $6109, $6046, $5fd1 ; $d6 PokemonMansion2F
	dw $631f, $6283, $61e7 ; $d7 PokemonMansion3F
	dw $64d6, $642f, $63b2 ; $d8 PokemonMansionB1F
	dw $58dc, $586e, $586b ; $d9 SafariZoneEast
	dw $5a3e, $59ae, $59ab ; $da SafariZoneNorth
	dw $624b, $61bb, $61b8 ; $db SafariZoneWest
	dw $5c1e, $5bb5, $5bb2 ; $dc SafariZoneCenter
	dw $40fb, $5cf0, $5ced ; $dd SafariZoneCenterRestHouse
	dw $6382, $631d, $631a ; $de SafariZoneSecretHouse
	dw $40fb, $5d2e, $5d2a ; $df SafariZoneWestRestHouse
	dw $40fb, $5d79, $5d75 ; $e0 SafariZoneEastRestHouse
	dw $40fb, $5dc4, $5dc0 ; $e1 SafariZoneNorthRestHouse
	dw $5e5d, $5e0e, $5e0b ; $e2 CeruleanCave2F
	dw $5f58, $5f09, $5ef0 ; $e3 CeruleanCaveB1F
	dw $4dcd, $4d66, $4d63 ; $e4 CeruleanCave1F
	dw $41de, $5a54, $5a12 ; $e5 NameRatersHouse
	dw $404c, $4e6a, $4e60 ; $e6 CeruleanBadgeHouse
	dw     0,     0,     0 ; $e7 unused
	dw $61a1, $6004, $5feb ; $e8 RockTunnelB1F
	dw $5989, $588b, $57bb ; $e9 SilphCo9F
	dw $625a, $6186, $6139 ; $ea SilphCo10F
	dw $63c8, $62b7, $60fa ; $eb SilphCo11F
	dw $585b, $5833, $57c0 ; $ec SilphCoElevator
	dw     0,     0,     0 ; $ed unused
	dw     0,     0,     0 ; $ee unused
	dw $7d5d, $7d4c, $7d10 ; $ef TradeCenter
	dw $7d91, $7d80, $7d7d ; $f0 Colosseum
	dw     0,     0,     0 ; $f1 unused
	dw     0,     0,     0 ; $f2 unused
	dw     0,     0,     0 ; $f3 unused
	dw     0,     0,     0 ; $f4 unused
	dw $6300, $62a5, $61cf ; $f5 LoreleisRoom
	dw $6457, $63fc, $632a ; $f6 BrunosRoom
	dw $65b4, $6559, $6481 ; $f7 AgathasRoom
	ASSERT NUM_MAPS == 248

USMapConnections_DE:
; map, then the blocks of the maps connected north, south, west, east (0: none)
	db $00
	dw $4192, $506d,     0,     0 ; PalletTown
	db $01
	dw $41c8, $40fc, $404e,     0 ; ViridianCity
	db $02
	dw     0, $407e,     0, $4255 ; PewterCity
	db $03
	dw $477d, $45d2, $4416, $46fe ; CeruleanCity
	db $04
	dw $44a0, $4710, $41e1,     0 ; LavenderTown
	db $05
	dw $410f,     0,     0, $455f ; VermilionCity
	db $06
	dw     0,     0, $4b95, $4051 ; CeladonCity
	db $07
	dw     0, $4ef1, $4cb2, $49cc ; FuchsiaCity
	db $08
	dw $5211,     0,     0, $417d ; CinnabarIsland
	db $09
	dw     0, $43b2,     0,     0 ; IndigoPlateau
	db $0a
	dw $4668, $4079, $4058, $41c6 ; SaffronCity
	db $0c
	dw $451a, $42fd,     0,     0 ; Route1
	db $0d
	dw $4714, $43ee,     0,     0 ; Route2
	db $0e
	dw $44fa,     0, $460b,     0 ; Route3
	db $0f
	dw     0, $426b,     0, $4844 ; Route4
	db $10
	dw $495e, $4a9a,     0,     0 ; Route5
	db $11
	dw $4bc6, $4a41,     0,     0 ; Route6
	db $12
	dw     0,     0, $410e, $4aac ; Route7
	db $13
	dw     0,     0, $4abd, $4085 ; Route8
	db $14
	dw     0,     0, $4855, $4356 ; Route9
	db $15
	dw     0, $4085, $4719,     0 ; Route10
	db $16
	dw     0,     0, $4a64, $4800 ; Route11
	db $17
	dw $40c1, $489c, $457a,     0 ; Route12
	db $18
	dw $490e,     0, $4a19,     0 ; Route13
	db $19
	dw     0,     0, $49e7, $488b ; Route14
	db $1a
	dw     0,     0, $4cab, $4aa8 ; Route15
	db $1b
	dw     0, $4ba8,     0, $40f8 ; Route16
	db $1c
	dw $4bfc, $4c9c,     0,     0 ; Route17
	db $1d
	dw $4e5a,     0,     0, $4c9a ; Route18
	db $1e
	dw $4db4,     0, $41ac,     0 ; Route19
	db $1f
	dw     0,     0, $4070, $4f87 ; Route20
	db $20
	dw $4339, $4069,     0,     0 ; Route21
	db $21
	dw $4664,     0,     0, $4400 ; Route22
	db $22
	dw $4986, $403d,     0,     0 ; Route23
	db $23
	dw     0, $4832,     0, $4810 ; Route24
	db $24
	dw     0,     0, $46ee,     0 ; Route25
	db -1 ; end

USTilesetPointers_DE:
; bank, then blocks, graphics, collision of each tileset
	db $19
	dw $45e0, $4000, $1735
	db $19
	dw $5270, $4de0, $1749
	db $1a
	dw $53bf, $4dbf, $1753
	db $1a
	dw $69ff, $63ff, $1765
	db $19
	dw $5270, $4de0, $1749
	db $1a
	dw $467f, $407f, $1759
	db $1a
	dw $53bf, $4dbf, $1753
	db $1a
	dw $467f, $407f, $1759
	db $19
	dw $5980, $53a0, $1775
	db $1a
	dw $5bff, $560f, $177f
	db $1a
	dw $5bff, $560f, $177f
	db $1b
	dw $7ef0, $7d60, $172f
	db $1a
	dw $5bff, $560f, $177f
	db $1b
	dw $6930, $6390, $178a
	db $19
	dw $6bf0, $6610, $1795
	db $1b
	dw $45c0, $4000, $179a
	db $19
	dw $7350, $6d60, $17a2
	db $1b
	dw $50c0, $4ca0, $17ac
	db $1b
	dw $5ea0, $58c0, $17b8
	db $19
	dw $6190, $5bb0, $17c0
	db $1b
	dw $72d0, $6d10, $17ca
	db $1b
	dw $7b20, $7670, $17d1
	db $1a
	dw $77ff, $71ff, $17dd
	db $19
	dw $7b50, $76f0, $17f0
	ASSERT NUM_TILESETS == 24

; Pokemon - Edicion Azul (Spain) (SGB Enhanced).gb
USMapPointers_ES:
; blocks, text, script of each map (0: unused map)
	dw $42fd, $4f88, $4e5b ; $00 PalletTown
	dw $43ec, $50e4, $4ff1 ; $01 ViridianCity
	dw $45e6, $538b, $5237 ; $02 PewterCity
	dw $4830, $5632, $5485 ; $03 CeruleanCity
	dw $4085, $410e, $410b ; $04 LavenderTown
	dw $4a3f, $5874, $57a6 ; $05 VermilionCity
	dw $40df, $596b, $595b ; $06 CeladonCity
	dw $4c86, $5a33, $5a30 ; $07 FuchsiaCity
	dw $4069, $4a81, $4a19 ; $08 CinnabarIsland
	dw $494a, $4936, $4935 ; $09 IndigoPlateau
	dw $4a98, $4c03, $4c00 ; $0a SaffronCity
	dw     0,     0,     0 ; $0b unused
	dw $40fc, $4ab2, $4aaf ; $0c Route1
	dw $407e, $54e6, $54e3 ; $0d Route2
	dw $4255, $5511, $54f8 ; $0e Route3
	dw $43ec, $5671, $5658 ; $0f Route4
	dw $45d2, $56b5, $56b2 ; $10 Route5
	dw $4079, $50c9, $50b0 ; $11 Route6
	dw $4051, $4155, $4152 ; $12 Route7
	dw $41c6, $51cf, $51b6 ; $13 Route8
	dw $46fe, $56d5, $56bc ; $14 Route9
	dw $4356, $534f, $5336 ; $15 Route10
	dw $455f, $5465, $544c ; $16 Route11
	dw $4710, $5675, $55f3 ; $17 Route12
	dw $488b, $5837, $581e ; $18 Route13
	dw $4a12, $59ec, $59d3 ; $19 Route14
	dw $49cc, $57c7, $57ae ; $1a Route15
	dw $4b84, $59b9, $5933 ; $1b Route16
	dw $4ba8, $5b93, $5b7a ; $1c Route17
	dw $4c9c, $5ae0, $5ac7 ; $1d Route18
	dw $4ef1, $5d5d, $5d44 ; $1e Route19
	dw $417d, $4d22, $4ca9 ; $1f Route20
	dw $506d, $5f04, $5eeb ; $20 Route21
	dw $403d, $5175, $4eb2 ; $21 Route22
	dw $43b2, $52f3, $51da ; $22 Route23
	dw $46e7, $5447, $53a9 ; $23 Route24
	dw $4810, $5624, $55c7 ; $24 Route25
	dw $4209, $416b, $4168 ; $25 RedsHouse1F
	dw $4010, $40cf, $40b0 ; $26 RedsHouse2F
	dw $5bfb, $5b5c, $5b40 ; $27 BluesHouse
	dw $41c0, $5082, $4b0e ; $28 OaksLab
	dw $40df, $4263, $425d ; $29 ViridianPokecenter
	dw $5530, $54e0, $546e ; $2a ViridianMart
	dw $41ee, $554f, $554c ; $2b ViridianSchoolHouse
	dw $41de, $558d, $558a ; $2c ViridianNicknameHouse
	dw $4cd3, $4a78, $4930 ; $2d ViridianGym
	dw $420e, $5eb9, $5eb1 ; $2e DiglettsCaveRoute2
	dw $4090, $5590, $558d ; $2f ViridianForestNorthGate
	dw $41de, $5ef1, $5eee ; $30 Route2TradeHouse
	dw $4090, $55dd, $55da ; $31 Route2Gate
	dw $4090, $5665, $5662 ; $32 ViridianForestSouthGate
	dw $4000, $5126, $510d ; $33 ViridianForest
	dw $4020, $412b, $40f7 ; $34 Museum1F
	dw $4048, $431a, $4317 ; $35 Museum2F
	dw $455c, $4439, $4387 ; $36 PewterGym
	dw $41de, $55f6, $55f3 ; $37 PewterNidoranHouse
	dw $4010, $4d42, $4d39 ; $38 PewterMart
	dw $41de, $564b, $5648 ; $39 PewterSpeechHouse
	dw $4064, $4591, $458b ; $3a PewterPokecenter
	dw $5b9a, $59e4, $59cb ; $3b MtMoon1F
	dw $5a8d, $5a42, $5a3e ; $3c MtMoonB1F
	dw $6044, $5e37, $5d0e ; $3d MtMoonB2F
	dw $41fe, $5689, $5685 ; $3e CeruleanTrashedHouse
	dw $41de, $56f9, $56f6 ; $3f CeruleanTradeHouse
	dw $468f, $464f, $4649 ; $40 CeruleanPokecenter
	dw $486b, $474f, $46b7 ; $41 CeruleanGym
	dw $588d, $573f, $573c ; $42 BikeShop
	dw $4000, $489d, $489a ; $43 CeruleanMart
	dw $40ab, $52d8, $52d2 ; $44 MtMoonPokecenter
	dw $41fe, $5689, $5685 ; $45 CeruleanTrashedHouse
	dw $6026, $5fa5, $5f34 ; $46 Route5Gate
	dw $4080, $56b6, $56af ; $47 UndergroundPathRoute5
	dw $522f, $6252, $624f ; $48 Daycare
	dw $60e9, $60b9, $603e ; $49 Route6Gate
	dw $4080, $56fd, $56f5 ; $4a UndergroundPathRoute6
	dw $4080, $56fd, $56f5 ; $4b UndergroundPathRoute6
	dw $61b0, $6180, $6101 ; $4c Route7Gate
	dw $4080, $573a, $5732 ; $4d UndergroundPathRoute7
	dw $4080, $5775, $576f ; $4e UndergroundPathRoute7Copy
	dw $6272, $6242, $61c8 ; $4f Route8Gate
	dw $41b0, $6292, $628a ; $50 UndergroundPathRoute8
	dw $40ab, $53c3, $53bd ; $51 RockTunnelPokecenter
	dw $4675, $44f5, $44dc ; $52 RockTunnel1F
	dw $6447, $62e0, $62c7 ; $53 PowerPlant
	dw $40c7, $5412, $540f ; $54 Route11Gate1F
	dw $420e, $65c4, $65bb ; $55 DiglettsCaveRoute11
	dw $40db, $545a, $5457 ; $56 Route11Gate2F
	dw $5543, $550a, $5507 ; $57 Route12Gate1F
	dw $6906, $6835, $676b ; $58 BillsHouse
	dw $4064, $499a, $4994 ; $59 VermilionPokecenter
	dw $5cd5, $5b84, $5b70 ; $5a PokemonFanClub
	dw $4000, $49e9, $49e6 ; $5b VermilionMart
	dw $4c3c, $4aec, $4a2b ; $5c VermilionGym
	dw $41de, $5b01, $5afd ; $5d VermilionPidgeyHouse
	dw $5cdb, $5cc0, $5b53 ; $5e VermilionDock
	dw $52df, $5269, $5265 ; $5f SSAnne1F
	dw $556e, $54db, $539f ; $60 SSAnne2F
	dw $4956, $4935, $4932 ; $61 SSAnne3F
	dw $5666, $5631, $562e ; $62 SSAnneB1F
	dw $5761, $56c7, $56ae ; $63 SSAnneBow
	dw $5851, $57b7, $57b3 ; $64 SSAnneKitchen
	dw $595e, $58a7, $5895 ; $65 SSAnneCaptainsRoom
	dw $5adf, $598f, $5976 ; $66 SSAnne1FRooms
	dw $43c0, $5b6a, $5b4b ; $67 SSAnne2FRooms
	dw $43c0, $5d6e, $5d55 ; $68 SSAnneB1FRooms
	dw     0,     0,     0 ; $69 unused
	dw     0,     0,     0 ; $6a unused
	dw     0,     0,     0 ; $6b unused
	dw $5b0a, $5a65, $5a10 ; $6c VictoryRoad1F
	dw     0,     0,     0 ; $6d unused
	dw     0,     0,     0 ; $6e unused
	dw     0,     0,     0 ; $6f unused
	dw     0,     0,     0 ; $70 unused
	dw $63e9, $6395, $62ae ; $71 LancesRoom
	dw     0,     0,     0 ; $72 unused
	dw     0,     0,     0 ; $73 unused
	dw     0,     0,     0 ; $74 unused
	dw     0,     0,     0 ; $75 unused
	dw $658b, $656a, $649e ; $76 HallOfFame
	dw $4198, $5f29, $5f26 ; $77 UndergroundPathNorthSouth
	dw $61e7, $615e, $5fa5 ; $78 ChampionsRoom
	dw $41f4, $5f4d, $5f4a ; $79 UndergroundPathWestEast
	dw $4fde, $4f89, $4f86 ; $7a CeladonMart1F
	dw $6148, $60f8, $60f5 ; $7b CeladonMart2F
	dw $4322, $4228, $4225 ; $7c CeladonMart3F
	dw $43a1, $4359, $4356 ; $7d CeladonMart4F
	dw $45cc, $455b, $43d5 ; $7e CeladonMartRoof
	dw $4684, $465c, $4600 ; $7f CeladonMartElevator
	dw $4716, $4697, $4694 ; $80 CeladonMansion1F
	dw $476c, $473e, $473a ; $81 CeladonMansion2F
	dw $4847, $4793, $4790 ; $82 CeladonMansion3F
	dw $4894, $486e, $486b ; $83 CeladonMansionRoof
	dw $41ee, $5d3e, $5d3b ; $84 CeladonMansionRoofHouse
	dw $40ab, $48be, $48b8 ; $85 CeladonPokecenter
	dw $4b86, $49a8, $490a ; $86 CeladonGym
	dw $5006, $4c8c, $4bbf ; $87 GameCorner
	dw $50bf, $506f, $506c ; $88 CeladonMart5F
	dw $5134, $50f6, $50f3 ; $89 GameCornerPrizeRoom
	dw $51f1, $5158, $5154 ; $8a CeladonDiner
	dw $5250, $5215, $5211 ; $8b CeladonChiefHouse
	dw $52aa, $526f, $526c ; $8c CeladonHotel
	dw $4064, $48e5, $48df ; $8d LavenderPokecenter
	dw $448c, $442f, $442c ; $8e PokemonTower1F
	dw $4666, $45db, $44f2 ; $8f PokemonTower2F
	dw $4790, $46e5, $46cc ; $90 PokemonTower3F
	dw $48cc, $480f, $47f6 ; $91 PokemonTower4F
	dw $4a89, $499b, $4932 ; $92 PokemonTower5F
	dw $4c95, $4bb1, $4aef ; $93 PokemonTower6F
	dw $4f20, $4e3f, $4d05 ; $94 PokemonTower7F
	dw $41de, $58ad, $58a9 ; $95 MrFujisHouse
	dw $4000, $4934, $4931 ; $96 LavenderMart
	dw $41de, $59b3, $59af ; $97 LavenderCuboneHouse
	dw $5dc2, $5d8c, $5d89 ; $98 FuchsiaMart
	dw $4020, $50a7, $50a3 ; $99 FuchsiaBillsGrandpasHouse
	dw $4030, $50f4, $50ee ; $9a FuchsiaPokecenter
	dw $5238, $5143, $5140 ; $9b WardensHouse
	dw $54b0, $5344, $5258 ; $9c SafariZoneGate
	dw $5736, $5561, $54c8 ; $9d FuchsiaGym
	dw $57ae, $5773, $576f ; $9e FuchsiaMeetingRoom
	dw $63be, $6372, $6315 ; $9f SeafoamIslandsB1F
	dw $64fa, $64ae, $6451 ; $a0 SeafoamIslandsB2F
	dw $6706, $669a, $658d ; $a1 SeafoamIslandsB3F
	dw $68fa, $687c, $6799 ; $a2 SeafoamIslandsB4F
	dw $522f, $6073, $6070 ; $a3 VermilionOldRodHouse
	dw $523f, $617f, $617c ; $a4 FuchsiaGoodRodHouse
	dw $43fe, $432c, $42af ; $a5 PokemonMansion1F
	dw $5bae, $5927, $57d6 ; $a6 CinnabarGym
	dw $5c79, $5c18, $5c14 ; $a7 CinnabarLab
	dw $5cf3, $5cac, $5ca9 ; $a8 CinnabarLabTradeRoom
	dw $5d9d, $5d12, $5d0f ; $a9 CinnabarLabMetronomeRoom
	dw $5e98, $5dbc, $5db9 ; $aa CinnabarLabFossilRoom
	dw $4030, $5eba, $5eb4 ; $ab CinnabarPokecenter
	dw $4010, $5f09, $5f06 ; $ac CinnabarMart
	dw $4010, $5f09, $5f06 ; $ad CinnabarMart
	dw $5cd4, $5c84, $5c60 ; $ae IndigoPlateauLobby
	dw $4000, $5f4e, $5f4b ; $af CopycatsHouse1F
	dw $4010, $4c78, $4c75 ; $b0 CopycatsHouse2F
	dw $4fe7, $4e07, $4d61 ; $b1 FightingDojo
	dw $53a9, $50b1, $5011 ; $b2 SaffronGym
	dw $41de, $5de1, $5dde ; $b3 SaffronPidgeyHouse
	dw $4000, $5412, $540f ; $b4 SaffronMart
	dw $54a8, $546f, $5454 ; $b5 SilphCo1F
	dw $4064, $5541, $553b ; $b6 SaffronPokecenter
	dw $41de, $5e40, $5e3d ; $b7 MrPsychicsHouse
	dw $40c7, $5608, $5605 ; $b8 Route15Gate1F
	dw $40db, $5650, $564d ; $b9 Route15Gate2F
	dw $57e6, $575d, $56c1 ; $ba Route16Gate1F
	dw $40db, $5811, $580e ; $bb Route16Gate2F
	dw $41de, $65fc, $65f9 ; $bc Route16FlyHouse
	dw $522f, $6482, $647f ; $bd Route12SuperRodHouse
	dw $40c7, $5910, $5879 ; $be Route18Gate1F
	dw $40db, $597b, $5978 ; $bf Route18Gate2F
	dw $489f, $484b, $47e9 ; $c0 SeafoamIslands1F
	dw $674b, $66e0, $6684 ; $c1 Route22Gate
	dw $59ab, $5817, $5799 ; $c2 VictoryRoad2F
	dw $40db, $5566, $5563 ; $c3 Route12Gate2F
	dw $5c44, $5c1a, $5c17 ; $c4 VermilionTradeHouse
	dw $5f86, $5f71, $5f6e ; $c5 DiglettsCave
	dw $4b37, $4a24, $4980 ; $c6 VictoryRoad3F
	dw $4d49, $4c14, $4bca ; $c7 RocketHideoutB1F
	dw $5147, $50c7, $4e27 ; $c8 RocketHideoutB2F
	dw $537f, $52fa, $5225 ; $c9 RocketHideoutB3F
	dw $5650, $5501, $545d ; $ca RocketHideoutB4F
	dw $57a8, $576b, $5710 ; $cb RocketHideoutElevator
	dw     0,     0,     0 ; $cc unused
	dw     0,     0,     0 ; $cd unused
	dw     0,     0,     0 ; $ce unused
	dw $5ec8, $5d86, $5cf1 ; $cf SilphCo2F
	dw $60a6, $5fc4, $5f5b ; $d0 SilphCo3F
	dw $5ea9, $5da5, $5d10 ; $d1 SilphCo4F
	dw $611b, $5fc1, $5f3c ; $d2 SilphCo5F
	dw $6370, $61fb, $61ae ; $d3 SilphCo6F
	dw $5f53, $5d3b, $5b5d ; $d4 SilphCo7F
	dw $666d, $657d, $6504 ; $d5 SilphCo8F
	dw $610c, $6049, $5fd4 ; $d6 PokemonMansion2F
	dw $6322, $6286, $61ea ; $d7 PokemonMansion3F
	dw $64d9, $6432, $63b5 ; $d8 PokemonMansionB1F
	dw $58dc, $586e, $586b ; $d9 SafariZoneEast
	dw $5a3e, $59ae, $59ab ; $da SafariZoneNorth
	dw $624b, $61bb, $61b8 ; $db SafariZoneWest
	dw $5c1e, $5bb5, $5bb2 ; $dc SafariZoneCenter
	dw $40fb, $5cf0, $5ced ; $dd SafariZoneCenterRestHouse
	dw $6382, $631d, $631a ; $de SafariZoneSecretHouse
	dw $40fb, $5d2e, $5d2a ; $df SafariZoneWestRestHouse
	dw $40fb, $5d79, $5d75 ; $e0 SafariZoneEastRestHouse
	dw $40fb, $5dc4, $5dc0 ; $e1 SafariZoneNorthRestHouse
	dw $5e5d, $5e0e, $5e0b ; $e2 CeruleanCave2F
	dw $5f58, $5f09, $5ef0 ; $e3 CeruleanCaveB1F
	dw $4e02, $4d9b, $4d98 ; $e4 CeruleanCave1F
	dw $41de, $5a55, $5a13 ; $e5 NameRatersHouse
	dw $404c, $4e9f, $4e95 ; $e6 CeruleanBadgeHouse
	dw     0,     0,     0 ; $e7 unused
	dw $61a1, $6004, $5feb ; $e8 RockTunnelB1F
	dw $598f, $5891, $57c1 ; $e9 SilphCo9F
	dw $625a, $6186, $6139 ; $ea SilphCo10F
	dw $63c8, $62b7, $60fa ; $eb SilphCo11F
	dw $585b, $5833, $57c0 ; $ec SilphCoElevator
	dw     0,     0,     0 ; $ed unused
	dw     0,     0,     0 ; $ee unused
	dw $7d5d, $7d4c, $7d10 ; $ef TradeCenter
	dw $7d91, $7d80, $7d7d ; $f0 Colosseum
	dw     0,     0,     0 ; $f1 unused
	dw     0,     0,     0 ; $f2 unused
	dw     0,     0,     0 ; $f3 unused
	dw     0,     0,     0 ; $f4 unused
	dw $6334, $62d9, $6203 ; $f5 LoreleisRoom
	dw $648b, $6430, $635e ; $f6 BrunosRoom
	dw $65e8, $658d, $64b5 ; $f7 AgathasRoom
	ASSERT NUM_MAPS == 248

USMapConnections_ES:
; map, then the blocks of the maps connected north, south, west, east (0: none)
	db $00
	dw $4192, $506d,     0,     0 ; PalletTown
	db $01
	dw $41c8, $40fc, $404e,     0 ; ViridianCity
	db $02
	dw     0, $407e,     0, $4255 ; PewterCity
	db $03
	dw $477d, $45d2, $4416, $46fe ; CeruleanCity
	db $04
	dw $44a0, $4710, $41e1,     0 ; LavenderTown
	db $05
	dw $410f,     0,     0, $455f ; VermilionCity
	db $06
	dw     0,     0, $4b95, $4051 ; CeladonCity
	db $07
	dw     0, $4ef1, $4cb2, $49cc ; FuchsiaCity
	db $08
	dw $5211,     0,     0, $417d ; CinnabarIsland
	db $09
	dw     0, $43b2,     0,     0 ; IndigoPlateau
	db $0a
	dw $4668, $4079, $4058, $41c6 ; SaffronCity
	db $0c
	dw $451a, $42fd,     0,     0 ; Route1
	db $0d
	dw $4714, $43ee,     0,     0 ; Route2
	db $0e
	dw $44fa,     0, $460b,     0 ; Route3
	db $0f
	dw     0, $426b,     0, $4844 ; Route4
	db $10
	dw $495e, $4a9a,     0,     0 ; Route5
	db $11
	dw $4bc6, $4a41,     0,     0 ; Route6
	db $12
	dw     0,     0, $410e, $4aac ; Route7
	db $13
	dw     0,     0, $4abd, $4085 ; Route8
	db $14
	dw     0,     0, $4855, $4356 ; Route9
	db $15
	dw     0, $4085, $4719,     0 ; Route10
	db $16
	dw     0,     0, $4a64, $4800 ; Route11
	db $17
	dw $40c1, $489c, $457a,     0 ; Route12
	db $18
	dw $490e,     0, $4a19,     0 ; Route13
	db $19
	dw     0,     0, $49e7, $488b ; Route14
	db $1a
	dw     0,     0, $4cab, $4aa8 ; Route15
	db $1b
	dw     0, $4ba8,     0, $40f8 ; Route16
	db $1c
	dw $4bfc, $4c9c,     0,     0 ; Route17
	db $1d
	dw $4e5a,     0,     0, $4c9a ; Route18
	db $1e
	dw $4db4,     0, $41ac,     0 ; Route19
	db $1f
	dw     0,     0, $4070, $4f87 ; Route20
	db $20
	dw $4339, $4069,     0,     0 ; Route21
	db $21
	dw $4664,     0,     0, $4400 ; Route22
	db $22
	dw $4986, $403d,     0,     0 ; Route23
	db $23
	dw     0, $4832,     0, $4810 ; Route24
	db $24
	dw     0,     0, $46ee,     0 ; Route25
	db -1 ; end

USTilesetPointers_ES:
; bank, then blocks, graphics, collision of each tileset
	db $19
	dw $45e0, $4000, $1735
	db $19
	dw $5270, $4de0, $1749
	db $1a
	dw $53af, $4daf, $1753
	db $1a
	dw $69ef, $63ef, $1765
	db $19
	dw $5270, $4de0, $1749
	db $1a
	dw $466f, $406f, $1759
	db $1a
	dw $53af, $4daf, $1753
	db $1a
	dw $466f, $406f, $1759
	db $19
	dw $5980, $53a0, $1775
	db $1a
	dw $5bef, $55ff, $177f
	db $1a
	dw $5bef, $55ff, $177f
	db $1b
	dw $7ef0, $7d60, $172f
	db $1a
	dw $5bef, $55ff, $177f
	db $1b
	dw $6930, $6390, $178a
	db $19
	dw $6bf0, $6610, $1795
	db $1b
	dw $45c0, $4000, $179a
	db $19
	dw $7350, $6d60, $17a2
	db $1b
	dw $50c0, $4ca0, $17ac
	db $1b
	dw $5ea0, $58c0, $17b8
	db $19
	dw $6190, $5bb0, $17c0
	db $1b
	dw $72d0, $6d10, $17ca
	db $1b
	dw $7b20, $7670, $17d1
	db $1a
	dw $77ef, $71ef, $17dd
	db $19
	dw $7b50, $76f0, $17f0
	ASSERT NUM_TILESETS == 24

; Pokemon - Versione Blu (Italy) (SGB Enhanced).gb
USMapPointers_IT:
; blocks, text, script of each map (0: unused map)
	dw $42fd, $4f88, $4e5b ; $00 PalletTown
	dw $43ec, $50e4, $4ff1 ; $01 ViridianCity
	dw $45e6, $538b, $5237 ; $02 PewterCity
	dw $4830, $5632, $5485 ; $03 CeruleanCity
	dw $4085, $410e, $410b ; $04 LavenderTown
	dw $4a3f, $5874, $57a6 ; $05 VermilionCity
	dw $40df, $596b, $595b ; $06 CeladonCity
	dw $4c86, $5a33, $5a30 ; $07 FuchsiaCity
	dw $4069, $4a81, $4a19 ; $08 CinnabarIsland
	dw $494a, $4936, $4935 ; $09 IndigoPlateau
	dw $4a98, $4c03, $4c00 ; $0a SaffronCity
	dw     0,     0,     0 ; $0b unused
	dw $40fc, $4ab2, $4aaf ; $0c Route1
	dw $407e, $54e6, $54e3 ; $0d Route2
	dw $4255, $5511, $54f8 ; $0e Route3
	dw $43ec, $5671, $5658 ; $0f Route4
	dw $45d2, $56b5, $56b2 ; $10 Route5
	dw $4079, $50c9, $50b0 ; $11 Route6
	dw $4051, $4155, $4152 ; $12 Route7
	dw $41c6, $51cf, $51b6 ; $13 Route8
	dw $46fe, $56d5, $56bc ; $14 Route9
	dw $4356, $534f, $5336 ; $15 Route10
	dw $455f, $5465, $544c ; $16 Route11
	dw $4710, $5675, $55f3 ; $17 Route12
	dw $488b, $5837, $581e ; $18 Route13
	dw $4a12, $59ec, $59d3 ; $19 Route14
	dw $49cc, $57c7, $57ae ; $1a Route15
	dw $4b84, $59b9, $5933 ; $1b Route16
	dw $4ba8, $5b93, $5b7a ; $1c Route17
	dw $4c9c, $5ae0, $5ac7 ; $1d Route18
	dw $4ef1, $5d5d, $5d44 ; $1e Route19
	dw $417d, $4d22, $4ca9 ; $1f Route20
	dw $506d, $5f04, $5eeb ; $20 Route21
	dw $403d, $5175, $4eb2 ; $21 Route22
	dw $43b2, $52f6, $51da ; $22 Route23
	dw $46e7, $544a, $53ac ; $23 Route24
	dw $4810, $5627, $55ca ; $24 Route25
	dw $4209, $416b, $4168 ; $25 RedsHouse1F
	dw $4010, $40cf, $40b0 ; $26 RedsHouse2F
	dw $5bfb, $5b5c, $5b40 ; $27 BluesHouse
	dw $41c0, $5082, $4b0e ; $28 OaksLab
	dw $40df, $4263, $425d ; $29 ViridianPokecenter
	dw $5530, $54e0, $546e ; $2a ViridianMart
	dw $41ee, $554f, $554c ; $2b ViridianSchoolHouse
	dw $41de, $558d, $558a ; $2c ViridianNicknameHouse
	dw $4cbf, $4a64, $491c ; $2d ViridianGym
	dw $420e, $5eb9, $5eb1 ; $2e DiglettsCaveRoute2
	dw $4090, $5586, $5583 ; $2f ViridianForestNorthGate
	dw $41de, $5ef1, $5eee ; $30 Route2TradeHouse
	dw $4090, $55d3, $55d0 ; $31 Route2Gate
	dw $4090, $565b, $5658 ; $32 ViridianForestSouthGate
	dw $4000, $5126, $510d ; $33 ViridianForest
	dw $4020, $412b, $40f7 ; $34 Museum1F
	dw $4048, $431a, $4317 ; $35 Museum2F
	dw $4558, $4435, $4387 ; $36 PewterGym
	dw $41de, $55f6, $55f3 ; $37 PewterNidoranHouse
	dw $4010, $4d2e, $4d25 ; $38 PewterMart
	dw $41de, $564b, $5648 ; $39 PewterSpeechHouse
	dw $4064, $458d, $4587 ; $3a PewterPokecenter
	dw $5b99, $59e3, $59ca ; $3b MtMoon1F
	dw $5a90, $5a45, $5a41 ; $3c MtMoonB1F
	dw $6043, $5e36, $5d0d ; $3d MtMoonB2F
	dw $41fe, $5689, $5685 ; $3e CeruleanTrashedHouse
	dw $41de, $56f9, $56f6 ; $3f CeruleanTradeHouse
	dw $468b, $464b, $4645 ; $40 CeruleanPokecenter
	dw $4864, $4748, $46b3 ; $41 CeruleanGym
	dw $588d, $573f, $573c ; $42 BikeShop
	dw $4000, $4896, $4893 ; $43 CeruleanMart
	dw $40ab, $52d7, $52d1 ; $44 MtMoonPokecenter
	dw $41fe, $5689, $5685 ; $45 CeruleanTrashedHouse
	dw $6026, $5fa5, $5f34 ; $46 Route5Gate
	dw $4080, $56ac, $56a5 ; $47 UndergroundPathRoute5
	dw $522f, $6252, $624f ; $48 Daycare
	dw $60e9, $60b9, $603e ; $49 Route6Gate
	dw $4080, $56f3, $56eb ; $4a UndergroundPathRoute6
	dw $4080, $56f3, $56eb ; $4b UndergroundPathRoute6
	dw $61b0, $6180, $6101 ; $4c Route7Gate
	dw $4080, $5730, $5728 ; $4d UndergroundPathRoute7
	dw $4080, $576b, $5765 ; $4e UndergroundPathRoute7Copy
	dw $6272, $6242, $61c8 ; $4f Route8Gate
	dw $41b0, $6292, $628a ; $50 UndergroundPathRoute8
	dw $40ab, $53c2, $53bc ; $51 RockTunnelPokecenter
	dw $4675, $44f5, $44dc ; $52 RockTunnel1F
	dw $6447, $62e0, $62c7 ; $53 PowerPlant
	dw $40c7, $5411, $540e ; $54 Route11Gate1F
	dw $420e, $65c4, $65bb ; $55 DiglettsCaveRoute11
	dw $40db, $5459, $5456 ; $56 Route11Gate2F
	dw $5542, $5509, $5506 ; $57 Route12Gate1F
	dw $6906, $6835, $676b ; $58 BillsHouse
	dw $4064, $4993, $498d ; $59 VermilionPokecenter
	dw $5cd5, $5b84, $5b70 ; $5a PokemonFanClub
	dw $4000, $49e2, $49df ; $5b VermilionMart
	dw $4c33, $4ae3, $4a24 ; $5c VermilionGym
	dw $41de, $5b01, $5afd ; $5d VermilionPidgeyHouse
	dw $5cdb, $5cc0, $5b53 ; $5e VermilionDock
	dw $52df, $5269, $5265 ; $5f SSAnne1F
	dw $556e, $54db, $539f ; $60 SSAnne2F
	dw $4956, $4935, $4932 ; $61 SSAnne3F
	dw $5666, $5631, $562e ; $62 SSAnneB1F
	dw $5761, $56c7, $56ae ; $63 SSAnneBow
	dw $5851, $57b7, $57b3 ; $64 SSAnneKitchen
	dw $595e, $58a7, $5895 ; $65 SSAnneCaptainsRoom
	dw $5adf, $598f, $5976 ; $66 SSAnne1FRooms
	dw $43c0, $5b6a, $5b4b ; $67 SSAnne2FRooms
	dw $43c0, $5d6e, $5d55 ; $68 SSAnneB1FRooms
	dw     0,     0,     0 ; $69 unused
	dw     0,     0,     0 ; $6a unused
	dw     0,     0,     0 ; $6b unused
	dw $5b00, $5a5b, $5a06 ; $6c VictoryRoad1F
	dw     0,     0,     0 ; $6d unused
	dw     0,     0,     0 ; $6e unused
	dw     0,     0,     0 ; $6f unused
	dw     0,     0,     0 ; $70 unused
	dw $63e9, $6395, $62ae ; $71 LancesRoom
	dw     0,     0,     0 ; $72 unused
	dw     0,     0,     0 ; $73 unused
	dw     0,     0,     0 ; $74 unused
	dw     0,     0,     0 ; $75 unused
	dw $658b, $656a, $649e ; $76 HallOfFame
	dw $4198, $5f29, $5f26 ; $77 UndergroundPathNorthSouth
	dw $61d4, $614b, $5f92 ; $78 ChampionsRoom
	dw $41f4, $5f4d, $5f4a ; $79 UndergroundPathWestEast
	dw $4fde, $4f89, $4f86 ; $7a CeladonMart1F
	dw $6148, $60f8, $60f5 ; $7b CeladonMart2F
	dw $4322, $4228, $4225 ; $7c CeladonMart3F
	dw $43a1, $4359, $4356 ; $7d CeladonMart4F
	dw $45cc, $455b, $43d5 ; $7e CeladonMartRoof
	dw $4684, $465c, $4600 ; $7f CeladonMartElevator
	dw $4716, $4697, $4694 ; $80 CeladonMansion1F
	dw $476c, $473e, $473a ; $81 CeladonMansion2F
	dw $4847, $4793, $4790 ; $82 CeladonMansion3F
	dw $4894, $486e, $486b ; $83 CeladonMansionRoof
	dw $41ee, $5d3e, $5d3b ; $84 CeladonMansionRoofHouse
	dw $40ab, $48be, $48b8 ; $85 CeladonPokecenter
	dw $4b83, $49a5, $490a ; $86 CeladonGym
	dw $5005, $4c89, $4bbc ; $87 GameCorner
	dw $50be, $506e, $506b ; $88 CeladonMart5F
	dw $5133, $50f5, $50f2 ; $89 GameCornerPrizeRoom
	dw $51f0, $5157, $5153 ; $8a CeladonDiner
	dw $524f, $5214, $5210 ; $8b CeladonChiefHouse
	dw $52a9, $526e, $526b ; $8c CeladonHotel
	dw $4064, $48de, $48d8 ; $8d LavenderPokecenter
	dw $448c, $442f, $442c ; $8e PokemonTower1F
	dw $4666, $45db, $44f2 ; $8f PokemonTower2F
	dw $4790, $46e5, $46cc ; $90 PokemonTower3F
	dw $48cc, $480f, $47f6 ; $91 PokemonTower4F
	dw $4a89, $499b, $4932 ; $92 PokemonTower5F
	dw $4c95, $4bb1, $4aef ; $93 PokemonTower6F
	dw $4f20, $4e3f, $4d05 ; $94 PokemonTower7F
	dw $41de, $58ad, $58a9 ; $95 MrFujisHouse
	dw $4000, $492d, $492a ; $96 LavenderMart
	dw $41de, $59b3, $59af ; $97 LavenderCuboneHouse
	dw $5dc2, $5d8c, $5d89 ; $98 FuchsiaMart
	dw $4020, $5094, $5090 ; $99 FuchsiaBillsGrandpasHouse
	dw $4030, $50e1, $50db ; $9a FuchsiaPokecenter
	dw $5225, $5130, $512d ; $9b WardensHouse
	dw $549d, $5331, $5245 ; $9c SafariZoneGate
	dw $5720, $554b, $54b5 ; $9d FuchsiaGym
	dw $5798, $575d, $5759 ; $9e FuchsiaMeetingRoom
	dw $63be, $6372, $6315 ; $9f SeafoamIslandsB1F
	dw $64fa, $64ae, $6451 ; $a0 SeafoamIslandsB2F
	dw $6706, $669a, $658d ; $a1 SeafoamIslandsB3F
	dw $68fa, $687c, $6799 ; $a2 SeafoamIslandsB4F
	dw $522f, $6073, $6070 ; $a3 VermilionOldRodHouse
	dw $523f, $617f, $617c ; $a4 FuchsiaGoodRodHouse
	dw $43fe, $432c, $42af ; $a5 PokemonMansion1F
	dw $5b9b, $5914, $57c0 ; $a6 CinnabarGym
	dw $5c66, $5c05, $5c01 ; $a7 CinnabarLab
	dw $5ce0, $5c99, $5c96 ; $a8 CinnabarLabTradeRoom
	dw $5d8a, $5cff, $5cfc ; $a9 CinnabarLabMetronomeRoom
	dw $5e85, $5da9, $5da6 ; $aa CinnabarLabFossilRoom
	dw $4030, $5ea7, $5ea1 ; $ab CinnabarPokecenter
	dw $4010, $5ef6, $5ef3 ; $ac CinnabarMart
	dw $4010, $5ef6, $5ef3 ; $ad CinnabarMart
	dw $5cd4, $5c84, $5c60 ; $ae IndigoPlateauLobby
	dw $4000, $5f3b, $5f38 ; $af CopycatsHouse1F
	dw $4010, $4c6f, $4c6c ; $b0 CopycatsHouse2F
	dw $4fde, $4dfe, $4d58 ; $b1 FightingDojo
	dw $539f, $50a7, $5008 ; $b2 SaffronGym
	dw $41de, $5de1, $5dde ; $b3 SaffronPidgeyHouse
	dw $4000, $5408, $5405 ; $b4 SaffronMart
	dw $549e, $5465, $544a ; $b5 SilphCo1F
	dw $4064, $5537, $5531 ; $b6 SaffronPokecenter
	dw $41de, $5e40, $5e3d ; $b7 MrPsychicsHouse
	dw $40c7, $5607, $5604 ; $b8 Route15Gate1F
	dw $40db, $564f, $564c ; $b9 Route15Gate2F
	dw $57e5, $575c, $56c0 ; $ba Route16Gate1F
	dw $40db, $5810, $580d ; $bb Route16Gate2F
	dw $41de, $65fc, $65f9 ; $bc Route16FlyHouse
	dw $522f, $6482, $647f ; $bd Route12SuperRodHouse
	dw $40c7, $590f, $5878 ; $be Route18Gate1F
	dw $40db, $597a, $5977 ; $bf Route18Gate2F
	dw $489f, $484b, $47e9 ; $c0 SeafoamIslands1F
	dw $674b, $66e0, $6684 ; $c1 Route22Gate
	dw $59ae, $581a, $579c ; $c2 VictoryRoad2F
	dw $40db, $5565, $5562 ; $c3 Route12Gate2F
	dw $5c44, $5c1a, $5c17 ; $c4 VermilionTradeHouse
	dw $5f86, $5f71, $5f6e ; $c5 DiglettsCave
	dw $4b37, $4a24, $4980 ; $c6 VictoryRoad3F
	dw $4d49, $4c14, $4bca ; $c7 RocketHideoutB1F
	dw $5147, $50c7, $4e27 ; $c8 RocketHideoutB2F
	dw $537f, $52fa, $5225 ; $c9 RocketHideoutB3F
	dw $5650, $5501, $545d ; $ca RocketHideoutB4F
	dw $57a8, $576b, $5710 ; $cb RocketHideoutElevator
	dw     0,     0,     0 ; $cc unused
	dw     0,     0,     0 ; $cd unused
	dw     0,     0,     0 ; $ce unused
	dw $5ec8, $5d86, $5cf1 ; $cf SilphCo2F
	dw $60a6, $5fc4, $5f5b ; $d0 SilphCo3F
	dw $5ea9, $5da5, $5d10 ; $d1 SilphCo4F
	dw $611b, $5fc1, $5f3c ; $d2 SilphCo5F
	dw $6370, $61fb, $61ae ; $d3 SilphCo6F
	dw $5f56, $5d3e, $5b60 ; $d4 SilphCo7F
	dw $666d, $657d, $6504 ; $d5 SilphCo8F
	dw $610f, $604c, $5fd7 ; $d6 PokemonMansion2F
	dw $6325, $6289, $61ed ; $d7 PokemonMansion3F
	dw $64dc, $6435, $63b8 ; $d8 PokemonMansionB1F
	dw $58dc, $586e, $586b ; $d9 SafariZoneEast
	dw $5a3e, $59ae, $59ab ; $da SafariZoneNorth
	dw $624a, $61ba, $61b7 ; $db SafariZoneWest
	dw $5c1e, $5bb5, $5bb2 ; $dc SafariZoneCenter
	dw $40fb, $5cf0, $5ced ; $dd SafariZoneCenterRestHouse
	dw $6381, $631c, $6319 ; $de SafariZoneSecretHouse
	dw $40fb, $5d2e, $5d2a ; $df SafariZoneWestRestHouse
	dw $40fb, $5d79, $5d75 ; $e0 SafariZoneEastRestHouse
	dw $40fb, $5dc4, $5dc0 ; $e1 SafariZoneNorthRestHouse
	dw $5e5d, $5e0e, $5e0b ; $e2 CeruleanCave2F
	dw $5f58, $5f09, $5ef0 ; $e3 CeruleanCaveB1F
	dw $4dee, $4d87, $4d84 ; $e4 CeruleanCave1F
	dw $41de, $5a55, $5a13 ; $e5 NameRatersHouse
	dw $404c, $4e8b, $4e81 ; $e6 CeruleanBadgeHouse
	dw     0,     0,     0 ; $e7 unused
	dw $61a1, $6004, $5feb ; $e8 RockTunnelB1F
	dw $5985, $5887, $57b7 ; $e9 SilphCo9F
	dw $625a, $6186, $6139 ; $ea SilphCo10F
	dw $63c8, $62b7, $60fa ; $eb SilphCo11F
	dw $585b, $5833, $57c0 ; $ec SilphCoElevator
	dw     0,     0,     0 ; $ed unused
	dw     0,     0,     0 ; $ee unused
	dw $7d5d, $7d4c, $7d10 ; $ef TradeCenter
	dw $7d91, $7d80, $7d7d ; $f0 Colosseum
	dw     0,     0,     0 ; $f1 unused
	dw     0,     0,     0 ; $f2 unused
	dw     0,     0,     0 ; $f3 unused
	dw     0,     0,     0 ; $f4 unused
	dw $6321, $62c6, $61f0 ; $f5 LoreleisRoom
	dw $6478, $641d, $634b ; $f6 BrunosRoom
	dw $65d5, $657a, $64a2 ; $f7 AgathasRoom
	ASSERT NUM_MAPS == 248

USMapConnections_IT:
; map, then the blocks of the maps connected north, south, west, east (0: none)
	db $00
	dw $4192, $506d,     0,     0 ; PalletTown
	db $01
	dw $41c8, $40fc, $404e,     0 ; ViridianCity
	db $02
	dw     0, $407e,     0, $4255 ; PewterCity
	db $03
	dw $477d, $45d2, $4416, $46fe ; CeruleanCity
	db $04
	dw $44a0, $4710, $41e1,     0 ; LavenderTown
	db $05
	dw $410f,     0,     0, $455f ; VermilionCity
	db $06
	dw     0,     0, $4b95, $4051 ; CeladonCity
	db $07
	dw     0, $4ef1, $4cb2, $49cc ; FuchsiaCity
	db $08
	dw $5211,     0,     0, $417d ; CinnabarIsland
	db $09
	dw     0, $43b2,     0,     0 ; IndigoPlateau
	db $0a
	dw $4668, $4079, $4058, $41c6 ; SaffronCity
	db $0c
	dw $451a, $42fd,     0,     0 ; Route1
	db $0d
	dw $4714, $43ee,     0,     0 ; Route2
	db $0e
	dw $44fa,     0, $460b,     0 ; Route3
	db $0f
	dw     0, $426b,     0, $4844 ; Route4
	db $10
	dw $495e, $4a9a,     0,     0 ; Route5
	db $11
	dw $4bc6, $4a41,     0,     0 ; Route6
	db $12
	dw     0,     0, $410e, $4aac ; Route7
	db $13
	dw     0,     0, $4abd, $4085 ; Route8
	db $14
	dw     0,     0, $4855, $4356 ; Route9
	db $15
	dw     0, $4085, $4719,     0 ; Route10
	db $16
	dw     0,     0, $4a64, $4800 ; Route11
	db $17
	dw $40c1, $489c, $457a,     0 ; Route12
	db $18
	dw $490e,     0, $4a19,     0 ; Route13
	db $19
	dw     0,     0, $49e7, $488b ; Route14
	db $1a
	dw     0,     0, $4cab, $4aa8 ; Route15
	db $1b
	dw     0, $4ba8,     0, $40f8 ; Route16
	db $1c
	dw $4bfc, $4c9c,     0,     0 ; Route17
	db $1d
	dw $4e5a,     0,     0, $4c9a ; Route18
	db $1e
	dw $4db4,     0, $41ac,     0 ; Route19
	db $1f
	dw     0,     0, $4070, $4f87 ; Route20
	db $20
	dw $4339, $4069,     0,     0 ; Route21
	db $21
	dw $4664,     0,     0, $4400 ; Route22
	db $22
	dw $4986, $403d,     0,     0 ; Route23
	db $23
	dw     0, $4832,     0, $4810 ; Route24
	db $24
	dw     0,     0, $46ee,     0 ; Route25
	db -1 ; end

USTilesetPointers_IT:
; bank, then blocks, graphics, collision of each tileset
	db $19
	dw $45e0, $4000, $1735
	db $19
	dw $5270, $4de0, $1749
	db $1a
	dw $53b7, $4db7, $1753
	db $1a
	dw $69f7, $63f7, $1765
	db $19
	dw $5270, $4de0, $1749
	db $1a
	dw $4677, $4077, $1759
	db $1a
	dw $53b7, $4db7, $1753
	db $1a
	dw $4677, $4077, $1759
	db $19
	dw $5980, $53a0, $1775
	db $1a
	dw $5bf7, $5607, $177f
	db $1a
	dw $5bf7, $5607, $177f
	db $1b
	dw $7ef0, $7d60, $172f
	db $1a
	dw $5bf7, $5607, $177f
	db $1b
	dw $6930, $6390, $178a
	db $19
	dw $6bf0, $6610, $1795
	db $1b
	dw $45c0, $4000, $179a
	db $19
	dw $7350, $6d60, $17a2
	db $1b
	dw $50c0, $4ca0, $17ac
	db $1b
	dw $5ea0, $58c0, $17b8
	db $19
	dw $6190, $5bb0, $17c0
	db $1b
	dw $72d0, $6d10, $17ca
	db $1b
	dw $7b20, $7670, $17d1
	db $1a
	dw $77f7, $71f7, $17dd
	db $19
	dw $7b50, $76f0, $17f0
	ASSERT NUM_TILESETS == 24
