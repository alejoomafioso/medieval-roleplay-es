#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_WORK,"¿Cómo pesco?","~w~Necesitas una ~y~caña de pescar~w~ y un ~y~cebo~w~ en tu bolso: gusanos, larvas, gusanos, pan, un corte de carne o un pescado pequeño. Con una caña se ven ondas en los lugares de pesca. Enfréntate a uno desde la orilla y presiona ~y~Y~w~.~n~~n~Ceba el anzuelo, lanza, espera a que muerda, golpea cuando el flotador se sumerge, enróllalo y aterriza. Lo que pica depende del agua, la estación, la hora, la luna y el cebo.~n~~n~~r~El pescado crudo se echa a perder en una hora.~w~ Cocínalo, salalo o ahúmalo.");
	Fishing_RegisterItems();
	Work_SetKindRule(FISHING_NODE_KIND,ITEM_FISHING_ROD,FISHING_CAST_MAX);
	Work_SetKindFx(FISHING_NODE_KIND,g_FishingRippleModels,sizeof(g_FishingRippleModels),FISHING_RIPPLE_LIFT);
	Command_Describe("fishspot","Personal: coloque un lugar de pesca en el agua frente a usted.");
	Boot_RegisterLoader("Fishing_SeedOnBoot","Work_LoadNodesOnBoot");
	Log_Info("fishing","mapear agua: %d células en %d cuerpos",sizeof(g_FishingWaterCells),FISHING_WATER_BODIES);
}

hook OnMigrationRun()
{
	Migration_Add("fishing-1-records", "CREATE TABLE IF NOT EXISTS fishing_records (item INT NOT NULL, character_id INT UNSIGNED NOT NULL, grams INT NOT NULL, caught_at DATETIME NOT NULL, PRIMARY KEY (item)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

forward Fishing_SeedOnBoot();

public Fishing_SeedOnBoot()
{
	yield 1;

	new sown = await Fishing_SeedSpots();

	if (sown > 0)
	{
		Log_Info("fishing","%d lugar(es) de pesca sembrados",sown);
	}

	Boot_LoaderDone();
}
