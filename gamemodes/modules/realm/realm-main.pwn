#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Quién gobierna aquí?","~w~El duque gobierna el ducado y el conde gobierna el condado dentro de los límites del duque: impuestos, alquileres, multas, peajes, la ley de la luz y el resto. Sin conteos, o con uno por semana, el mayordomo del duque controla el condado. El mayordomo del castillo muestra los decretos y la política del condado; Cada cambio se publica en los tablones de anuncios.",true);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo se recaudan los impuestos?","~w~Los alquileres, los peajes y los impuestos se acumulan como cuotas en cada pueblo. Un guardia jurado las recoge en el punto de recogida del pueblo y lleva la moneda al mayordomo del castillo. Se pueden robar monedas en el camino.",false);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo paso la barra de peaje?","~w~El condado mantiene una barra de peaje en el camino hueco, el camino forestal hundido al sur de Talmberg, pasando por el monasterio. Párate junto a la barra y presiona ~y~Y~w~ para pagar al peaje: la barra sube y tienes un minuto para pasar. Pasar por encima o alrededor de la barra sin pagar es evadir el peaje. El portero lo ve y avisa a los guardias. Los guardias y los gobernantes del condado pasan gratis y los pasajeros en autocar pagan el peaje con su billete.",true);
	Command_Describe("realm","Gerente: ocupar el cargo de duque, conde o regente, establecer una política, agregar cuotas, ver el condado.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Realm_PromptContext");
	SetTimer("Realm_Tick",500,true);

	for (new toll = 0;toll < REALM_SEED_TOLLS;toll++)
	{
		Work_KeepSpotsClear(g_RealmTollDefs[toll][4],g_RealmTollDefs[toll][5],g_RealmTollDefs[toll][6],REALM_TOLL_CLEAR_SPOTS);
	}

	SetTimer("Realm_WatchTick",REALM_WATCH_MS,true);
	Boot_RegisterLoader("Realm_LoadSeatOnBoot");
}

forward Realm_LoadSeatOnBoot();

public Realm_LoadSeatOnBoot()
{
	new steward = Realm_PlaceSteward(), tolls = Realm_PlaceTolls();
	Log_Info("realm","azafata %d, %d puntos de recogida, %d puertas de peaje",steward,REALM_SEED_POINTS,tolls);
	Boot_LoaderDone();
	return 1;
}
