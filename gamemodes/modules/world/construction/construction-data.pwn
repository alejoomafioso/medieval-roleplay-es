#define BUILD_CONDITION_MAX (100)
#define BUILD_DAMAGED_AT (60)
#define BUILD_POOR_AT (30)
#define BUILD_DECAY_PER_DAY (1)
#define BUILD_DECAY_EVERY_DAYS (2)
#define BUILD_STORM_DAMAGE (3)
#define BUILD_FIRE_DAMAGE (20)
#define BUILD_REPAIR_UNIT (25)
#define BUILD_PROJECTS_MAX (16)
#define BUILD_STAGES_MAX (4)
#define BUILD_STOCKPILE_SLOTS (16)
#define BUILD_SCENE_MS (8000)
#define BUILD_SCENE_TICK_MS (250)
#define BUILD_SCENE_STAMINA (8.0)
#define BUILD_SCENE_FATIGUE (1.0)
#define BUILD_PRACTICE (15)
#define BUILD_PROMPT_MS (500)
#define BUILD_SITE_REACH (4.5)
#define BUILD_SITE_DOOR_GAP (2.0)
#define BUILD_WORK_REACH (7.0)
#define BUILD_NOTICE_DAYS (5)
#define BUILD_PANEL_WIDTH (300.0)

enum _:E_BUILD_KINDS
{
	BUILD_KIND_REPAIR,
	BUILD_KIND_TILE_ROOF,
	BUILD_KIND_COUNT,
}

new const g_BuildKindNames[BUILD_KIND_COUNT][24] = {"Reparaciones", "Cuida el techo"};

enum _:E_BUILD_STAGES
{
	BUILD_STAGE_FRAME,
	BUILD_STAGE_THATCH,
	BUILD_STAGE_RETILE,
	BUILD_STAGE_STONE,
	BUILD_STAGE_STRIP,
	BUILD_STAGE_LATH,
	BUILD_STAGE_MORTAR,
	BUILD_STAGE_TILE,
	BUILD_STAGE_COUNT,
}

enum E_BUILD_STAGE_DEF
{
	E_BUILD_STAGE_DEF_NAME[40],
	E_BUILD_STAGE_DEF_ME[96],
	E_BUILD_STAGE_DEF_TRADE,
	E_BUILD_STAGE_DEF_TOOL,
	E_BUILD_STAGE_DEF_ITEM[2],
	E_BUILD_STAGE_DEF_AMOUNT[2],
	E_BUILD_STAGE_DEF_ANIM_LIB[12],
	E_BUILD_STAGE_DEF_ANIM[20],
}

new const g_BuildStageDefs[BUILD_STAGE_COUNT][E_BUILD_STAGE_DEF] = {
	{"Reparar el marco", "Martilla tablas nuevas en el marco.", TRADE_CARPENTER, ITEM_HAMMER, {ITEM_PLANK, ITEM_NAILS}, {2, 1}, "BASEBALL", "Bat_M"},
	{"Parchar la paja", "Mete paja fresca en el techo de paja.", TRADE_CARPENTER, -1, {ITEM_STRAW, -1}, {3, 0}, "BOMBER", "BOM_Plant_Loop"},
	{"Parchear el techo", "parches secciones desgastadas del techo.", TRADE_CARPENTER, ITEM_HAMMER, {ITEM_TILE, -1}, {2, 0}, "BOMBER", "BOM_Plant_Loop"},
	{"Apunta las paredes", "cincela mortero podrido y vuelve a colocar una piedra.", TRADE_MINING, ITEM_CHISEL, {ITEM_STONE_BLOCK, ITEM_WATER_UNCLEAN}, {1, 1}, "BOMBER", "BOM_Plant_Loop"},
	{"Limpiar el techo desgastado", "Limpia los techos desgastados y los deja listos para su reparación.", -1, -1, {-1, -1}, {0, 0}, "BD_FIRE", "wash_up"},
	{"Listón del techo", "Clava listones a lo largo de las vigas.", TRADE_CARPENTER, ITEM_HAMMER, {ITEM_PLANK, ITEM_NAILS}, {2, 1}, "BASEBALL", "Bat_M"},
	{"Mezclar el mortero", "Se mezcla una cubeta de mortero.", -1, -1, {ITEM_WATER_UNCLEAN, -1}, {1, 0}, "BD_FIRE", "wash_up"},
	{"Reparar la cubierta", "repara el revestimiento sobre los listones del techo.", TRADE_CARPENTER, ITEM_HAMMER, {ITEM_TILE, -1}, {4, 0}, "BOMBER", "BOM_Plant_Loop"}
};
