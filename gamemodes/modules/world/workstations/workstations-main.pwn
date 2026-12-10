#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_WORK,"¿Cómo hago las cosas?","~w~Haces cosas en ~y~estaciones~w~. Abre ~y~Creación~w~ en tu bolsa para ver cuáles puedes construir y qué necesitan.~n~~n~Las nuevas estaciones cuestan ~y~puntos de talento~w~. Ganas uno por cada media hora que juegas. Las estaciones funcionan con ~y~combustible~w~. Si se acaba, la estación se quema y sólo recuperas la mitad de sus materiales.");
	Help_Register(HELP_SECTION_WORK,"¿Cómo va el trabajo en una estación?","~w~Trabajar en una estación se hace a mano. Presione las teclas ~y~ que muestra ~w~, en orden y a tiempo. Si lo haces bien, obtendrás mejores productos y aumentará tu nivel ~y~comercio~w~.");
	Help_Register(HELP_SECTION_WORK,"¿Por qué no puedo ver chispas en las hierbas o los minerales?","~w~Las chispas marcan un lugar de reunión que todavía tiene algo que tomar. Los troncos, los parches de hierbas, los arbustos frutales, las vetas de mineral, los pozos de arcilla y las colmenas silvestres solo se muestran una vez que has aprendido el talento ~y~ojo~w~ de ese oficio, como el ojo del herbolario.~n~~n~Lo aprendes en tu bolso (~y~N~w~) > Elaboración > Talentos.");
	Help_Register(HELP_SECTION_WORK,"¿Dónde hago remedios, mantequilla y queso?","~w~Remedios, tintas y venenos se elaboran en la ~y~mesa del herbolario~w~. La mantequilla se bate en la ~y~mantequera~w~ y el queso se prensa en la ~y~prensa de queso~w~.~n~~n~Aprende cada uno en tu bolsa (~y~N~w~) > Elaboración > Talentos, luego constrúyelo en Estaciones.");
	Help_Register(HELP_SECTION_WORK,"¿Qué son el puesto del mercado y la mesa del heraldo?","~w~Ambas son estaciones que puedes construir una vez que las hayas aprendido en Merchant. La venta en el puesto aún no está lista. En la mesa del heraldo puedes firmar la tirada, que por ahora solo cuenta para tu nivel de comerciante.",false);
	Help_Register(HELP_SECTION_WORK,"¿Dónde encuentro hierbas?","~w~Las hierbas crecen de forma silvestre en los prados, a lo largo de los bordes de los bosques, debajo de los árboles, junto al agua y en las afueras de las aldeas. Lo que crece depende de la ~y~estación~w~: la manzanilla en un prado de verano desaparece en invierno, cuando solo queda el sauce junto al agua.~n~~n~Camina hasta una planta y presiona ~y~Y~w~ para recolectarla. Necesitas un ~y~cuchillo~w~.");
	Help_Register(HELP_SECTION_WORK,"¿Por qué elegí la hierba equivocada?","~w~Algunas plantas se parecen. La zanahoria silvestre y la cicuta se reemplazan por milenrama, la dedalera por consuelda, la mayweed por manzanilla y las solanáceas por arándanos. Hasta que alcances el ~y~nivel de herbolario 3~w~ verás el nombre de la planta que parece y solo sabrás lo que recogiste una vez que esté en tu bolso.~n~~n~Las plantas venenosas e inútiles no entran en los remedios.");
	Help_Register(HELP_SECTION_WORK,"¿Cuándo puedo encontrar hierba lunar y acónito?","~w~Solo en las ~y~noches de luna llena~w~. Moonwort crece en prados y bosques desde la primavera hasta el otoño. Wolfsbane solo crece junto a rocas y agua en la luna llena de la ~y~Wolf Moon~w~, en enero. Ambos se marchitan al amanecer.");
	Help_Register(HELP_SECTION_WORK,"¿Qué hierbas se utilizan en una cataplasma o tintura?","~w~Cualquier hierba curativa: milenrama, llantén menor, consuelda, corteza de sauce, manzanilla, hipérico, ortiga, valeriana, menta acuática, ajenjo, artemisa, betónica, agrimonia, flor de saúco y ajetes silvestres. Los manojos de ~y~hierbas comunes~w~ también cuentan.",false);
	Work_RegisterHerbItems();
	Character_RegisterBusyCheck("Work_BusyCheck");
	Command_Describe("station","Personal: herramientas de la estación y suministros de prueba.");
	Command_Describe("node","Personal: recopilación de herramientas de nodo.");
	Command_Describe("workpanel","Personal: mostrar el panel de trabajo para realizar pruebas.");
	Boot_RegisterLoader("Work_LoadStationsOnBoot");
	Boot_RegisterLoader("Work_LoadNodesOnBoot");
	Boot_RegisterLoader("Work_LoadWildOnBoot");
	Boot_RegisterLoader("Work_LoadMoonHerbsOnBoot");
	Boot_RegisterLoader("Work_LoadHerbDriftsOnBoot");
	AnimPreload_Register("BOMBER");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Work_KeyContext");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_SCENE,"Work_SceneKeyContext");
	Keys_RegisterContext(KEY_NO,KEYS_PRIO_SCENE,"Work_SceneKeyContext");
	Keys_RegisterContext(KEY_CTRL_BACK,KEYS_PRIO_SCENE,"Work_SceneKeyContext");
	Keys_RegisterContext(KEY_SPRINT,KEYS_PRIO_SCENE,"Work_SceneKeyContext");
	Keys_RegisterContext(KEY_SECONDARY_ATTACK,KEYS_PRIO_SCENE,"Work_SceneKeyContext");
	Keys_RegisterContext(KEY_WALK,KEYS_PRIO_SCENE,"Work_SceneKeyContext");
	Timer_Start(Work_PromptTick,WORK_PROMPT_MS);
	Timer_Start(Work_BurnTick,WORK_BURN_TICK_MS);
	Inventory_AddMenuButton("Crafting","Craft_OpenDeferred");
	Log_Info("workstations","%d tipo(s) de estación y nodo",Work_GetKindCount());
}

hook Models_OnRegister()
{
	Models_AddObject(MODEL_UI_GLYPHS,"ui/sprite_model.dff","ui/ui_glyphs.txd");

	for (new i = 0;i < WORK_PART_COUNT;i++)
	{
		if (g_WorkPartDefs[i][E_WORK_PART_DEF_MODEL] != 0)
		{
			Models_AddObject(g_WorkPartDefs[i][E_WORK_PART_DEF_MODEL],g_WorkPartDefs[i][E_WORK_PART_DEF_DFF],strfind(g_WorkPartDefs[i][E_WORK_PART_DEF_DFF],WORK_NEXT_FOLDER) == 0 ? WORK_NEXT_TXD : WORK_PART_TXD,MAP_BASE_STATIC);
		}
	}

	for (new i = 0;i < WORK_NODE_STAGE_COUNT;i++)
	{
		if (g_WorkNodeStageDefs[i][E_WORK_NODE_STAGE_DEF_MODEL] != 0)
		{
			Models_AddObject(g_WorkNodeStageDefs[i][E_WORK_NODE_STAGE_DEF_MODEL],g_WorkNodeStageDefs[i][E_WORK_NODE_STAGE_DEF_DFF],WORK_PART_TXD,g_WorkNodeStageDefs[i][E_WORK_NODE_STAGE_DEF_BASE]);
		}
	}
}

hook OnMigrationRun()
{
	Migration_Add("workstations-1-stations", "CREATE TABLE IF NOT EXISTS stations (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind VARCHAR(16) NOT NULL, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, a FLOAT NOT NULL, stand_x FLOAT NOT NULL, stand_y FLOAT NOT NULL, stand_z FLOAT NOT NULL, stand_a FLOAT NOT NULL, world INT NOT NULL DEFAULT 0, interior INT NOT NULL DEFAULT 0, workplace_id INT UNSIGNED NULL, shot_dist FLOAT NOT NULL DEFAULT 1, shot_lift FLOAT NOT NULL DEFAULT 0, shot_aim FLOAT NOT NULL DEFAULT 0, shot_side FLOAT NOT NULL DEFAULT 0, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("workstations-2-work-nodes", "CREATE TABLE IF NOT EXISTS work_nodes (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind VARCHAR(16) NOT NULL, species SMALLINT NOT NULL DEFAULT 0, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, a FLOAT NOT NULL, world INT NOT NULL DEFAULT 0, interior INT NOT NULL DEFAULT 0, stock SMALLINT NOT NULL, max_stock SMALLINT NOT NULL, regrow_left SMALLINT NOT NULL DEFAULT 0, holder_character_id INT UNSIGNED NULL, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("workstations-3-job-levels", "CREATE TABLE IF NOT EXISTS job_levels (character_id INT UNSIGNED NOT NULL, trade TINYINT NOT NULL, level TINYINT NOT NULL DEFAULT 1, practice INT NOT NULL DEFAULT 0, PRIMARY KEY (character_id, trade)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("workstations-10-job-mastered", "ALTER TABLE job_levels ADD COLUMN IF NOT EXISTS mastered TINYINT NOT NULL DEFAULT 0");
	Migration_Add("workstations-5-station-owners", "ALTER TABLE stations ADD COLUMN IF NOT EXISTS owner_character_id INT UNSIGNED NULL, ADD COLUMN IF NOT EXISTS placed_at INT NOT NULL DEFAULT 0, ADD COLUMN IF NOT EXISTS grace_until INT NOT NULL DEFAULT 0, ADD COLUMN IF NOT EXISTS fuel_item INT NOT NULL DEFAULT -1, ADD COLUMN IF NOT EXISTS fuel_units SMALLINT NOT NULL DEFAULT 0, ADD COLUMN IF NOT EXISTS fuel_seconds INT NOT NULL DEFAULT 0");
	Migration_Add("workstations-8-kind-views", "CREATE TABLE IF NOT EXISTS station_kind_views (kind VARCHAR(16) NOT NULL, stand_right FLOAT NOT NULL, stand_ahead FLOAT NOT NULL, stand_lift FLOAT NOT NULL, stand_turn FLOAT NOT NULL, shot_dist FLOAT NOT NULL, shot_lift FLOAT NOT NULL, shot_aim FLOAT NOT NULL, shot_side FLOAT NOT NULL, PRIMARY KEY (kind)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("workstations-7-node-spots", "ALTER TABLE work_nodes ADD COLUMN IF NOT EXISTS spot SMALLINT NOT NULL DEFAULT -1");
	Migration_Add("workstations-6-station-invites", "CREATE TABLE IF NOT EXISTS station_invites (station_id INT UNSIGNED NOT NULL, character_id INT UNSIGNED NOT NULL, PRIMARY KEY (station_id, character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("workstations-4-work-reservations", "CREATE TABLE IF NOT EXISTS work_reservations (id INT UNSIGNED NOT NULL AUTO_INCREMENT, character_id INT UNSIGNED NOT NULL, kind TINYINT NOT NULL, param INT NOT NULL, amount INT NOT NULL, stars TINYINT NOT NULL, PRIMARY KEY (id), KEY idx_character (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("workstations-9-reservations-fresh", "ALTER TABLE work_reservations ADD COLUMN IF NOT EXISTS fresh_at INT UNSIGNED NOT NULL DEFAULT 0");
	Migration_Add("workstations-11-account-settings", "CREATE TABLE IF NOT EXISTS account_settings (account_id INT UNSIGNED NOT NULL, setting VARCHAR(32) NOT NULL, value INT NOT NULL, PRIMARY KEY (account_id, setting)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
