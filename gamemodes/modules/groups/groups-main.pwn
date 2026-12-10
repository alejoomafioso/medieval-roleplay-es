#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo me uno a un gremio o una banda?","~w~Sus miembros te juran: un miembro al que se le permite invitar se para a tu lado y te pregunta, y tú aceptas. Podrás jurar a tres grupos como máximo, uno de cada tipo. Tus grupos están en ~y~Grupos~w~ en tu panel de personaje (~y~Correr + Caminar~w~).",true);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo encuentro un gremio?","~w~Tres de un oficio, cada uno en el nivel 4 o más, vayan juntos al mayordomo en la fortaleza ducal y soliciten una carta. Cuesta un florín, pagado al condado. Allí se funda una casa por parte de un señor, una banda contratada por cualquiera por diez groschen, una orden en la puerta de la iglesia de un prior y una banda de bandidos en un frío fogón en lo profundo del bosque.",true);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué puede hacer mi grupo?","~w~Cada grupo tiene una lista con rangos, un tesoro y un almacén. El equipo de facción otorga más a medida que el grupo lo gana: una sala donde los miembros se despiertan y guardan sus cosas, un tablero, deberes y librea, equipo emitido por rango, reglas del gremio, contratos de alquiler. La palabra del grupo solo está fuera de carácter: escriba ~y~/g~w~ y sus palabras.",false);
	Help_Register(HELP_SECTION_WORK,"¿Cómo puedo convertirme en un maestro de mi oficio?","~w~El nivel diez en un oficio de artesanía necesita una obra maestra: la receta más larga del oficio, abierta en el nivel nueve (un pastel de fiesta, una espada larga doblada, una cuba hermética, un libro iluminado...). Hazlo con cinco estrellas y preséntalo a los maestros de tu gremio; dos de ellos deben pasarlo. Sin ningún gremio de tu oficio en el condado, lo juzga el mayordomo de la fortaleza ducal.",true);
	Help_Register(HELP_SECTION_WORK,"¿Por qué unirse a un gremio?","~w~Los bienes del comercio del gremio en o por encima de su estándar se venden bajo la marca del gremio y obtienen más de los comerciantes. Trabajando junto a un maestro de tu gremio, aprendes tu oficio más rápido.",true);
	Command_Describe("g","Palabras fuera de lo común para cada miembro de su grupo en línea; elija qué grupo en su panel.");
	Command_Describe("group","Equipo de facción: enumera grupos, otorga funciones, revisa, agrega o elimina miembros, juzga obras maestras, cierra contratos, ajusta el tabardo.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Groups_PromptContext");
	SetTimer("Groups_Tick",GROUPS_TICK_MS,true);
	SetTimer("Groups_TrainTick",GROUPS_TRAIN_MS,true);
	Boot_RegisterLoader("Groups_LoadOnBoot");

	for (new hideout = 0;hideout < GROUPS_SEED_HIDEOUTS;hideout++)
	{
		Work_KeepSpotsClear(g_GroupsHideouts[hideout][0],g_GroupsHideouts[hideout][1],g_GroupsHideouts[hideout][2],GROUPS_HIDEOUT_CLEAR);
	}
}

hook OnMigrationRun()
{
	Migration_Add("groups-1-groups","CREATE TABLE IF NOT EXISTS `groups` (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind TINYINT NOT NULL, name VARCHAR(32) NOT NULL, county_id INT NULL, founder_character_id INT UNSIGNED NOT NULL DEFAULT 0, livery INT NOT NULL DEFAULT 0, treasury_container_id INT NOT NULL DEFAULT 0, store_container_id INT NOT NULL DEFAULT 0, chartered TINYINT NOT NULL DEFAULT 0, features INT NOT NULL DEFAULT 0, reviewed TINYINT NOT NULL DEFAULT 0, trade TINYINT NOT NULL DEFAULT -1, min_stars TINYINT NOT NULL DEFAULT 4, price_floor INT NOT NULL DEFAULT 80, price_ceiling INT NOT NULL DEFAULT 150, hall_x FLOAT NOT NULL DEFAULT 0, hall_y FLOAT NOT NULL DEFAULT 0, hall_z FLOAT NOT NULL DEFAULT 0, hall_a FLOAT NOT NULL DEFAULT 0, hall_world INT NOT NULL DEFAULT 0, hall_interior INT NOT NULL DEFAULT 0, hideout TINYINT NOT NULL DEFAULT -1, created_at INT NOT NULL, disbanded_at INT NULL, PRIMARY KEY (id), UNIQUE KEY name (name)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("groups-2-members","CREATE TABLE IF NOT EXISTS group_members (group_id INT UNSIGNED NOT NULL, character_id INT UNSIGNED NOT NULL, `rank` TINYINT NOT NULL DEFAULT 0, joined_at INT NOT NULL, spawn_hall TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (group_id, character_id), KEY character_id (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("groups-3-ranks","CREATE TABLE IF NOT EXISTS group_ranks (group_id INT UNSIGNED NOT NULL, `rank` TINYINT NOT NULL, name VARCHAR(20) NOT NULL, perms INT NOT NULL DEFAULT 0, PRIMARY KEY (group_id, `rank`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("groups-4-contracts","CREATE TABLE IF NOT EXISTS contracts (id INT UNSIGNED NOT NULL AUTO_INCREMENT, group_id INT UNSIGNED NOT NULL, client_character_id INT UNSIGNED NOT NULL, terms VARCHAR(128) NOT NULL, pay INT NOT NULL, upfront INT NOT NULL DEFAULT 0, state TINYINT NOT NULL DEFAULT 0, created_at INT NOT NULL, settled_at INT NOT NULL DEFAULT 0, PRIMARY KEY (id), KEY group_id (group_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("groups-5-notices","CREATE TABLE IF NOT EXISTS group_notices (id INT UNSIGNED NOT NULL AUTO_INCREMENT, group_id INT UNSIGNED NOT NULL, author_character_id INT UNSIGNED NOT NULL, text VARCHAR(144) NOT NULL, public TINYINT NOT NULL DEFAULT 0, posted_at INT NOT NULL, PRIMARY KEY (id), KEY group_id (group_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("groups-6-kits","CREATE TABLE IF NOT EXISTS group_kits (group_id INT UNSIGNED NOT NULL, `rank` TINYINT NOT NULL, line TINYINT NOT NULL, kind TINYINT NOT NULL, param INT NOT NULL, amount INT NOT NULL, PRIMARY KEY (group_id, `rank`, line)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("groups-7-issued","CREATE TABLE IF NOT EXISTS group_issued (id INT UNSIGNED NOT NULL AUTO_INCREMENT, character_id INT UNSIGNED NOT NULL, group_id INT UNSIGNED NOT NULL, kind TINYINT NOT NULL, param INT NOT NULL, amount INT NOT NULL, PRIMARY KEY (id), KEY character_id (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("groups-8-masterpieces","CREATE TABLE IF NOT EXISTS group_masterpieces (id INT UNSIGNED NOT NULL AUTO_INCREMENT, group_id INT UNSIGNED NOT NULL, character_id INT UNSIGNED NOT NULL, trade TINYINT NOT NULL, kind TINYINT NOT NULL, param INT NOT NULL, stars TINYINT NOT NULL, state TINYINT NOT NULL DEFAULT 0, votes_for TINYINT NOT NULL DEFAULT 0, votes_against TINYINT NOT NULL DEFAULT 0, voters VARCHAR(96) NOT NULL DEFAULT ',', returned TINYINT NOT NULL DEFAULT 0, created_at INT NOT NULL, PRIMARY KEY (id), KEY character_id (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("groups-9-log","CREATE TABLE IF NOT EXISTS group_log (id INT UNSIGNED NOT NULL AUTO_INCREMENT, group_id INT UNSIGNED NOT NULL, character_id INT UNSIGNED NOT NULL DEFAULT 0, what VARCHAR(144) NOT NULL, at INT NOT NULL, PRIMARY KEY (id), KEY group_id (group_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

forward Groups_LoadOnBoot();

public Groups_LoadOnBoot()
{
	new count = await Groups_Load(), kits = await Groups_LoadKits(), marks = Groups_InitMarks();

	for (new hideout = 0;hideout < GROUPS_SEED_HIDEOUTS;hideout++)
	{
		Groups_RefreshHideout(hideout);
	}

	Log_Info("groups","%d grupos, %d líneas de kits, %d productos marcados por comercio, %d escondites",count,kits,marks,GROUPS_SEED_HIDEOUTS);
	Boot_LoaderDone();
	return 1;
}
