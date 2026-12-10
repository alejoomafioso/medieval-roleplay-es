#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo tomo el autocar?","~w~Durante el día, un autocar recorre la carretera entre Talmberg, el pueblo de la iglesia y la caseta de vigilancia, deteniéndose un rato en cada uno. Párese junto a él y pulse ~y~Y~w~ para comprar un asiento: 2 pfennig por parada, más el peaje del condado cuando el autobús pasa la barra de peaje; El cochero te lo paga allí. Estás sentado donde lo pediste. Un cochero contratado puede llevarle en su propio coche o carreta a Talmberg, al pueblo de la iglesia, a la caseta de vigilancia, a la carretera del monasterio o al castillo por 6 pfennig; Usted mismo paga el peaje en el camino. Sigue por la carretera y, una vez que has bajado, lleva el carro de vuelta al lugar donde estaba.",true);
	Keys_RegisterContext(KEY_YES,INFOBOX_TARGET_PRIORITY,"Coach_PromptContext");
    Infobox_RegisterTarget("Coach_TargetDistance","Coach_TargetRefresh","Coach_TargetClear",INFOBOX_TARGET_PRIORITY);
	SetTimer("Coach_Tick",COACH_TICK_MS,true);
	SetTimer("Coach_PromptTick",500,true);
	Boot_RegisterLoader("Coach_LoadOnBoot");
}

forward Coach_LoadOnBoot();

public Coach_LoadOnBoot()
{
	new started = Coach_Start();
	Log_Info("coach","autocar público %s en %d puntos, %d paradas",started ? ("running") : ("no iniciado"),ROADS_COACH_POINTS,ROADS_COACH_STOPS);
	Boot_LoaderDone();
	return 1;
}
