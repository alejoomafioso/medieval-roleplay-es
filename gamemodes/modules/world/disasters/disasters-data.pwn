#define DISASTERS_TICK_MS (60000)
#define DISASTERS_WARN_MINUTES (15)
#define DISASTERS_CRIER_KIND "omen"
#define DISASTERS_STORM_WEATHER (8)
#define DISASTERS_FLOOD_WEATHER (16)
#define DISASTERS_LIGHTNING_PERCENT (2)
#define DISASTERS_SICK_PERMILLE (15)
#define DISASTERS_SICK_EVERY (10)
#define DISASTERS_SCARCITY_STEP (10)
#define DISASTERS_DROUGHT_DAYS (30)

enum _:E_DISASTER_KIND
{
	DISASTER_STORM,
	DISASTER_FLOOD,
	DISASTER_DROUGHT,
	DISASTER_PESTILENCE,
	DISASTER_KIND_COUNT,
}

enum E_DISASTER_DEF
{
	E_DISASTER_DEF_KEY[12],
	E_DISASTER_DEF_NAME[20],
	E_DISASTER_DEF_MIN_MINUTES,
	E_DISASTER_DEF_MAX_MINUTES,
	E_DISASTER_DEF_ODDS[4],
	E_DISASTER_DEF_SIGNS[144],
	E_DISASTER_DEF_BEGINS[144],
	E_DISASTER_DEF_ENDS[144],
}

new const g_DisasterDefs[DISASTER_KIND_COUNT][E_DISASTER_DEF] = {
	{"storm", "Una tormenta", 20, 40, {0, 40, 60, 50},
		"Las golondrinas vuelan bajo y el oeste se vuelve negro. Los viejos dicen que se avecina una tormenta: trae la ropa y guarda el fuego.",
		"La tormenta azota el condado. Mantener bajo techo; el rayo encuentra la paja.",
		"La tormenta ha pasado. Miren hacia sus tejados."},
	{"flood", "Una inundación", 45, 90, {0, 25, 0, 30},
		"El río corre marrón y alto y la lluvia no para. Los campos bajos se inundarán.",
		"El río está sobre sus orillas. Los caminos son de barro y el terreno bajo está bajo el agua.",
		"Las aguas bajan. Cuente lo que se perdió."},
	{"drought", "Una sequía", 0, 0, {0, 0, 150, 0},
		"No ha llovido desde la siembra. Los pozos se están agotando y el grano escasea: este mes el pan será caro.",
		"La sequía se mantiene. La comida y la bebida cuestan más en cada puesto, y una chispa enciende el techo de paja.",
		"Lluvia por fin. La sequía se ha roto."},
	{"pestilence", "Una pestilencia", 600, 900, {10, 10, 15, 10},
		"Una enfermedad ha llegado por el camino con los carreteros. Apartaos de la tos y manteneos limpios.",
		"La enfermedad está en los pueblos. Los que se agolpan lo atrapan.",
		"La enfermedad ha seguido su curso."}
};
