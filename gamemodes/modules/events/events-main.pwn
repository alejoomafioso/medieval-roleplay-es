#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo ingreso a un torneo?","~w~Cuando el señor proclama uno, el heraldo se sitúa en las listas" EVENTS_LISTS_WHERE ". Inscríbete con él en la justa, el tiro con arco, el combate con espada, la lucha libre, el lanzamiento de troncos o el torneo de beber, y estate presente cuando te llamen por tu nombre. Trae un caballo para la justa.",true);
	new text[HELP_ANSWER_LEN];
	format(text,sizeof(text),"~w~Dos pelean a la vez en el ring al lado de las listas, con armas contundentes. Un golpe no hace daño a nadie pero suma puntos. Un golpe con arma, puñetazo o patada vale 3, un gancho 2, un empujón 1 y un golpe por detrás cuenta doble. Los golpes bloqueados no puntúan nada. El primero en lograr %d puntos derriba al otro. De lo contrario, el heraldo pide el tiempo después de %d segundos y gana el que tenga más puntos. Los puntos de nivel son un empate, que se resuelve lanzando una moneda. Presione ~y~N~w~ dos veces para ceder. Si permaneces fuera del ring durante %d segundos, pierdes la pelea.",EVENTS_FIGHT_POINTS,EVENTS_MELEE_MS / 1000,EVENTS_RING_GRACE_MS / 1000);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo funciona el combate con espadas?",text,false);
	format(text,sizeof(text),"~w~Dos luchan a la vez en el ring al lado de las listas, con las manos desnudas. Los golpes puntúan como en el combate con espada. Un puñetazo o patada vale 3 puntos, un gancho 2, un empujón 1 y un golpe por detrás cuenta doble. El primero en %d puntos arroja al otro. De lo contrario, el heraldo pide el tiempo después de %d segundos y gana el que tenga más puntos. Toma un arma en la lucha libre y quedarás fuera de ella. Presione ~y~N~w~ dos veces para ceder.",EVENTS_FIGHT_POINTS,EVENTS_WRESTLE_MS / 1000);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo funciona la lucha libre?",text,false);
	format(text,sizeof(text),"~w~Presiona ~y~N~w~ durante un combate en el ring, luego presiona ~y~N~w~ nuevamente dentro de %d segundos. Tu oponente gana la pelea.",EVENTS_YIELD_MS / 1000);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo cedo un combate?",text,false);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Puedo apostar en un concurso?","~w~Sí. El heraldo guarda la pizarra de la casa de apuestas hasta que comienza un concurso. Apoye a un concursante con una estaca; los que apoyaron al ganador comparten el fondo, menos una décima parte para el anfitrión.",false);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cuándo es la feria?","~w~Una vez por temporada, por un día, en la plaza de Talmberg. Los comerciantes de lejos venden especias, tintes y telas finas, y compran el excedente del condado por más de lo que dan los comerciantes.",true);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué festivales hay?","~w~La fiesta de la cosecha el primero del décimo mes, con un concurso por el mejor producto; incendios en las plazas de los pueblos en pleno verano y pleno invierno; y fiestas cuando el duque las decreta.",false);
	Command_Describe("event","Administrador: enumerar eventos, declarar un torneo, inscribirse, detener o finalizar uno, abrir o cerrar el mercado, abrir la feria, declarar la fiesta de la cosecha, encender las hogueras.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_SCENE,"Events_BarContext");
	Keys_RegisterContext(KEY_NO,KEYS_PRIO_SCENE,"Events_YieldContext");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Events_PracticeGateContext");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_SCENE,"Events_PracticeContext");
	Keys_RegisterContext(KEY_CTRL_BACK,KEYS_PRIO_SCENE,"Events_PracticeContext");
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo puedo practicar la justa?","~w~Lleva un caballo a la puerta oeste de las listas. Presiona ~y~Y~w~ para practicar en el quintain. Espera y galopa. Tu caballo se mantiene en su carril. Pulsa ~y~Y~w~ para bajar la lanza y ~y~H~w~ para apuntar al escudo o al yelmo. La lanza tarda 0,4 segundos en bajar, permanece estable durante 0,8 segundos y luego se hunde. Una mala carrera en una caminata permite que el saco de arena te derribe. Cruza la puerta del fondo o presiona ~y~F~w~ para salir de la práctica.",true);
    Keys_RegisterContext(KEY_YES,KEYS_PRIO_SCENE,"Events_JoustContext");
    Keys_RegisterContext(KEY_CTRL_BACK,KEYS_PRIO_SCENE,"Events_JoustContext");
    Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Events_HeraldContext");
    Mount_SetDismountCheck("Events_JoustDismount");
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo justo?","~w~Regístrate con el heraldo y trae un caballo. Espera y galopa hacia tu puerta. Presione ~y~Y~w~ para bajar la lanza a unos 15 m de distancia; ~y~H~w~ cambia el objetivo del escudo o del timón. Tu caballo se mantiene en su carril. Un golpe con el escudo suma 1 punto, un timón al galope constante, 2. Si pierdes el asiento, pierdes el combate. La mayor cantidad de puntos después de tres cursos gana, con hasta dos cursos adicionales en caso de empate. Presione ~y~F~w~ dos veces en 3 segundos para perder.",true);
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo puedo ser el heraldo?","~w~El anfitrión del torneo designa a un jugador cercano a través del menú de Hans Herold. Párate en la plataforma del heraldo y presiona ~y~Y~w~ para ver el panel del kit. Llamar al siguiente par, pedir tiempo, aceptar un rendimiento solicitado o detener una pelea. Deje el stand o permanezca inactivo durante 2 minutos y Hans se hará cargo.",false);
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Puedo competir contra un caballero de entrenamiento?","~w~Si solo un jugador participa en la justa, el heraldo ofrece un combate contra un caballero de entrenamiento. Acepte el panel en 60 segundos y lleve su caballo a la puerta. Los recorridos utilizan las mismas reglas de lanza y asiento. No hay premio y se devuelven las apuestas del torneo.",false);
    SetTimer("Events_HeraldTick",1000,true);
	SetTimer("Events_PracticeTick",100,true);
	SetTimer("Events_Tick",EVENTS_TICK_MS,true);
    AnimPreload_Register("ON_LOOKERS");
    SetTimer("Events_SpectatorsTick",1000,true);
	SetTimer("Events_MinuteTick",EVENTS_MINUTE_MS,true);
	Boot_RegisterLoader("Events_LoadOnBoot");
}

hook Models_OnRegister()
{
	Models_AddObject(MODEL_TOURNEY_TILT,"tourney/tourney_tilt.dff","tourney/tourney.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_TOURNEY_TILT_END,"tourney/tourney_tilt_end.dff","tourney/tourney.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_TOURNEY_LISTS,"tourney/tourney_lists.dff","tourney/tourney.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_TOURNEY_LISTS_GATE,"tourney/tourney_lists_gate.dff","tourney/tourney.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_TOURNEY_LISTS_POST,"tourney/tourney_lists_post.dff","tourney/tourney.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_TOURNEY_BUTT,"tourney/tourney_butt.dff","tourney/tourney.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_TOURNEY_HERALD,"tourney/tourney_herald.dff","tourney/tourney.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_TOURNEY_SPLINTERS,"tourney/tourney_splinters.dff","tourney/tourney.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_TOURNEY_QUINTAIN,"tourney/tourney_quintain.dff","tourney/tourney.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_TOURNEY_QUINTAIN_ARM,"tourney/tourney_quintain_arm.dff","tourney/tourney.txd",MAP_BASE_STATIC);
}

hook OnMigrationRun()
{
	Migration_Add("events-1-events","CREATE TABLE IF NOT EXISTS events (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind TINYINT NOT NULL, host_character_id INT UNSIGNED NOT NULL DEFAULT 0, county_id INT NULL, place_key VARCHAR(32) NOT NULL DEFAULT '', starts_at INT NOT NULL, ends_at INT NOT NULL, purse INT NOT NULL DEFAULT 0, entry_fee INT NOT NULL DEFAULT 0, contests INT NOT NULL DEFAULT 0, fees INT NOT NULL DEFAULT 0, state TINYINT NOT NULL DEFAULT 0, decree_id INT NULL, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("events-2-entries","CREATE TABLE IF NOT EXISTS event_entries (event_id INT UNSIGNED NOT NULL, contest TINYINT NOT NULL, character_id INT UNSIGNED NOT NULL, score INT NOT NULL DEFAULT 0, placed TINYINT NOT NULL DEFAULT 0, item_param INT NOT NULL DEFAULT -1, item_stars TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (event_id, contest, character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("events-3-bets","CREATE TABLE IF NOT EXISTS event_bets (id INT UNSIGNED NOT NULL AUTO_INCREMENT, event_id INT UNSIGNED NOT NULL, contest TINYINT NOT NULL, bettor_character_id INT UNSIGNED NOT NULL, on_character_id INT UNSIGNED NOT NULL, stake INT NOT NULL, paid TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (id), KEY event_id (event_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("events-4-results","CREATE TABLE IF NOT EXISTS event_results (id INT UNSIGNED NOT NULL AUTO_INCREMENT, event_id INT UNSIGNED NOT NULL, contest TINYINT NOT NULL, first_character_id INT UNSIGNED NOT NULL DEFAULT 0, second_character_id INT UNSIGNED NOT NULL DEFAULT 0, third_character_id INT UNSIGNED NOT NULL DEFAULT 0, at INT NOT NULL, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

forward Events_LoadOnBoot();

public Events_LoadOnBoot()
{
	new loaded = await Events_Load();
	await mysql_aquery_s(g_Mysql,str_format("SELECT place_key FROM events WHERE kind = %d ORDER BY id DESC LIMIT 1",EVENT_FAIR));

	if (cache_num_rows() > 0)
	{
		new key[32];
		cache_get_value_name(0,"place_key",key);

		if (!strcmp(key,"fair-",false,5))
		{
			Events_SetFairSeason(strval(key[5]));
		}
	}

	new pieces = Events_PlaceLists(), ringPieces = Events_PlaceRing();
	Log_Info("events","%d eventos abiertos, última temporada de feria %d, listas %s (%d piezas), anillo %d piezas",loaded,Events_GetFairSeason(),g_EventsLists[0] != 0.0 ? ("placed") : ("missing"),pieces,ringPieces);
	Events_PlaceQuintain();
    Events_RefreshFair();
    Events_RefreshSpectators();
	Boot_LoaderDone();
	return 1;
}

hook OnGameModeExit()
{
    Events_ClearSpectators();
}
