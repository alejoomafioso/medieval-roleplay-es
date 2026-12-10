#include <pp-hooks>

hook OnGameModeInit()
{
    Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo leo una piedra de paso?","~w~Cada tablero ~y~piedra~w~ señala a lo largo de un camino y nombra el lugar al que conduce. Lea cada lado del tablero para conocer el destino y la distancia.",false);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Por qué mi caballo va más rápido aquí?","~w~En el camino, un caballo mantiene un mejor paso que en campos y bosques. Un carro detrás frena, una carga pesada más, y fuera de la carretera, bajo la lluvia o la nieve, las ruedas se hunden en el barro. ~y~Las piedras de paso~w~ en el cruce señalan el camino.",true);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Qué pasa si los bandidos me detienen?","~w~En los caminos solitarios por la noche, especialmente en invierno, los bandidos pueden bloquear tu camino y pedirte parte de tu bolso. Presione ~y~Y~w~ para pagar o rechazar, o viajar. Si te niegas, pelean: te golpean y te cortan la bolsa, pero no te matan. Los ~y~guardianes de caminos~w~ mantienen la carretera principal; los bandidos no atacarán cerca de ellos.",true);
	Command_Describe("roads","Personal: ¿está usted en una carretera, está embarrada, su ritmo de marcha? /roads mud 1/0/-1 fuerza el barro; /roads bandidos 1/-1 fuerzas emboscadas.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Bandits_KeyContext");
	SetTimer("Roads_Tick",ROADS_TICK_MS,true);
	SetTimer("Bandits_Tick",BANDITS_TICK_MS,true);
	Boot_RegisterLoader("Roads_LoadOnBoot");
}

forward Roads_LoadOnBoot();

public Roads_LoadOnBoot()
{
	new stones = Roads_PlaceWaystones(), cart = await Roads_EnsureCountyCart(), patrols = Roads_PlacePatrols();
	Log_Info("roads","%d hitos, %d guardias de carreteras, %d tramos de emboscada, carro de prisioneros del condado %d",stones,patrols,ROADS_SEED_AMBUSHES,cart);
	Boot_LoaderDone();
	return 1;
}
