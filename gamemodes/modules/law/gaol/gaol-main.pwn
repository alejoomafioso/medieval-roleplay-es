#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo es la cárcel?","~w~La cárcel se encuentra debajo de la caseta de vigilancia. Un prisionero tiene hambre, sed y frío como cualquier otra persona, por eso sus amigos y familiares le llevan comida. Los visitantes pueden caminar hasta las celdas. Las celdas permanecen cerradas: un guardia de turno abre una con ~y~Y~w~ en su puerta, y se vuelve a cerrar cuando él se aleja.~n~~n~El tiempo cuenta en su totalidad mientras juegas y en la mitad mientras estás fuera. Un prisionero desesperado puede trabajar en la ~y~rejilla~w~ de la celda, poco a poco, pero un guardia cercano lo oirá.",false);
	Boot_RegisterLoader("Gaol_LoadOnBoot");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Gaol_PromptContext");
	SetTimer("Gaol_PromptTick",LAW_PROMPT_MS,true);
	SetTimer("Gaol_Tick",2000,true);
}

hook Models_OnRegister()
{
	Models_AddObject(MODEL_GAOL_WALL_DOOR,"gaol/gaol_wall_door.dff","gaol/gaol.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_GAOL_WALL_DOOR_SHUT,"gaol/gaol_wall_door_shut.dff","gaol/gaol.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_GAOL_WALL_WINDOW,"gaol/gaol_wall_window.dff","gaol/gaol.txd",MAP_BASE_STATIC);
}

hook OnMigrationRun()
{
	Migration_Add("law-9-cells", "CREATE TABLE IF NOT EXISTS law_cells (cell TINYINT NOT NULL, progress TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (cell)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
