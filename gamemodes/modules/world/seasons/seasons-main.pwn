#include <pp-hooks>

hook OnGameModeInit()
{
	Command_Describe("season","Personal: cambie el aspecto de la temporada al otoño, invierno o ninguno, o vuelva al calendario.");
    Help_Register(HELP_SECTION_SURVIVAL,"¿Cuándo se congelan los ríos?","~w~En un duro invierno, los ríos, lagos y charcas de pantanos se congelan. Puedes caminar sobre el hielo, pero no puedes pescar ni lavarte allí hasta que se derrita.",false);
	Boot_RegisterLoader("Seasons_LoadOnBoot");
	SetTimer("Seasons_Tick",SEASONS_TICK_MS,true);
}

hook OnMigrationRun()
{
	Migration_Add("seasons-1-world-seasons", "CREATE TABLE IF NOT EXISTS world_seasons (id TINYINT UNSIGNED NOT NULL, snow_minutes INT NOT NULL DEFAULT 0, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

hook Models_OnRegister()
{
	for (new i = 0;i < SEASONS_OVERLAY_COUNT;i++)
	{
		for (new step = 0;step < SEASONS_STEPS;step++)
		{
			if (g_SeasonsOverlays[i][E_SEASONS_OVERLAY_MODELS][step] != 0)
			{
				Models_AddObject(g_SeasonsOverlays[i][E_SEASONS_OVERLAY_MODELS][step],g_SeasonsOverlays[i][E_SEASONS_OVERLAY_FILE],g_SeasonsStepTxds[g_SeasonsOverlays[i][E_SEASONS_OVERLAY_TXDS][step]],MAP_BASE_BLEND);
                Map_RegisterLodVariant(g_SeasonsOverlays[i][E_SEASONS_OVERLAY_MODELS][step], g_SeasonsStepTxds[g_SeasonsOverlays[i][E_SEASONS_OVERLAY_TXDS][step]]);
			}
		}

		if (g_SeasonsOverlays[i][E_SEASONS_OVERLAY_DEEP_MODEL] != 0)
		{
			Models_AddObject(g_SeasonsOverlays[i][E_SEASONS_OVERLAY_DEEP_MODEL],g_SeasonsOverlays[i][E_SEASONS_OVERLAY_DEEP_FILE],g_SeasonsStepTxds[SEASONS_STEPS - 1],MAP_BASE_BLEND);
                Map_RegisterLodVariant(g_SeasonsOverlays[i][E_SEASONS_OVERLAY_DEEP_MODEL], g_SeasonsStepTxds[SEASONS_STEPS - 1]);
		}
	}
}
