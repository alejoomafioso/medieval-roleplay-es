#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_FAITH,"¿Qué pasa con los muertos?","~w~Un personaje que muere para siempre es enterrado en el ~y~cementerio más cercano~w~ con una trama libre. La tumba muestra su nombre, sus fechas y qué se los llevó. Cuando los cementerios están llenos, se colocan en un nicho en la ~y~cripta~w~.~n~~n~Las campanas doblan y el pregonero nombra el día. Aproximadamente una hora y media después, el sacerdote celebra el ~y~funeral~w~ junto a la tumba. Cualquiera puede venir.");
	Help_Register(HELP_SECTION_FAITH,"¿Cómo visito una tumba?","~w~Párate en la tumba o el nicho y presiona ~y~Y~w~. Puedes encender una ~y~vela~w~ (necesitas una vela y una llama), colocar un ramillete de flores una vez al día o rezar una oración por ellas.",false);
	Command_Describe("grave","Personal: marque las parcelas del cementerio, entierre, instale, coloque el marcador, celebre un funeral ahora.");
	Command_Describe("crypt","Personal: coloque la puerta de la cripta, entre, hágala crecer, selle los nichos de prueba.");
	Boot_RegisterLoader("Graves_LoadOnBoot");
	Boot_RegisterLoader("Crypt_LoadOnBoot");
	Boot_RegisterLoader("Funeral_LoadOnBoot");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Graves_PromptContext");
	SetTimer("Graves_Tick",GRAVES_TICK_MS,true);
	SetTimer("Graves_PromptTick",GRAVES_PROMPT_MS,true);
}

hook OnMigrationRun()
{
	Migration_Add("graves-1-plots", "CREATE TABLE IF NOT EXISTS graves (id INT UNSIGNED NOT NULL AUTO_INCREMENT, yard_key VARCHAR(24) NOT NULL, plot SMALLINT NOT NULL, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, a FLOAT NOT NULL, world INT NOT NULL DEFAULT 0, interior INT NOT NULL DEFAULT 0, character_id INT UNSIGNED NULL, marker TINYINT NOT NULL DEFAULT 0, dug_at INT NOT NULL DEFAULT 0, settled TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (id), KEY idx_character (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("graves-2-crypts", "CREATE TABLE IF NOT EXISTS crypts (id INT UNSIGNED NOT NULL AUTO_INCREMENT, crypt_key VARCHAR(24) NOT NULL, door_x FLOAT NOT NULL, door_y FLOAT NOT NULL, door_z FLOAT NOT NULL, door_a FLOAT NOT NULL, door_world INT NOT NULL DEFAULT 0, door_interior INT NOT NULL DEFAULT 0, chambers TINYINT NOT NULL DEFAULT 1, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
    Migration_Add("graves-5-parish-door", "UPDATE crypts SET door_x = 1035.088, door_y = -3144.940, door_z = 40.967 WHERE crypt_key = 'parish' AND door_world = 0 AND door_interior = 0 AND ABS(door_x - 1033.778) < 0.02 AND ABS(door_y + 3145.858) < 0.02");
	Migration_Add("graves-3-niches", "CREATE TABLE IF NOT EXISTS crypt_niches (id INT UNSIGNED NOT NULL AUTO_INCREMENT, crypt_id INT UNSIGNED NOT NULL, niche SMALLINT NOT NULL, character_id INT UNSIGNED NOT NULL DEFAULT 0, PRIMARY KEY (id), UNIQUE KEY uq_niche (crypt_id, niche), KEY idx_character (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("graves-4-funerals", "CREATE TABLE IF NOT EXISTS funerals (id INT UNSIGNED NOT NULL AUTO_INCREMENT, character_id INT UNSIGNED NOT NULL, grave_id INT UNSIGNED NULL, niche_id INT UNSIGNED NULL, scheduled_at INT NOT NULL, held TINYINT NOT NULL DEFAULT 0, attendees SMALLINT NOT NULL DEFAULT 0, PRIMARY KEY (id), KEY idx_pending (held, scheduled_at)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
