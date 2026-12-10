#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué pasa si cometo un delito?","~w~Si alguien te ve derribar a una persona, robarle o matarla, sabrá que lo hiciste. De día te ven de lejos; en la oscuridad solo cerca, a menos que haya una luz cerca.~n~~n~Un crimen que alguien vio te coloca en la ~y~lista de buscados~w~ con una recompensa. Los guardias y cualquier otra persona podrán ataros y entregaros. Pague su multa en el ~y~registro penitenciario~w~ junto a la caseta de vigilancia para limpiar su nombre.");
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo trabajan los guardias?","~w~Los guardias del condado son nombrados por el conde. Cuando están de servicio, toman las armas del condado en el ~y~registro penitenciario~w~ y pueden atar y arrestar a cualquiera que esté caído o atado. Eligen la cárcel, la picota, el cepo o una multa.~n~~n~Cualquiera que tenga una ~y~cuerda~w~ puede atar a alguien que esté caído y entregarlo en la caja para recibir la recompensa.",false);
	Command_Describe("law","Personal: guardias, delitos, lista de buscados, sentencias, picota y cárcel.");
	Character_RegisterBusyCheck("Law_BusyCheck");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Law_PromptContext");
	SetTimer("Law_Tick",LAW_TICK_MS,true);
	SetTimer("Law_PromptTick",LAW_PROMPT_MS,true);
	Law_PlaceRegister();
}

hook OnMigrationRun()
{
	Migration_Add("law-1-crimes", "CREATE TABLE IF NOT EXISTS crimes (id INT UNSIGNED NOT NULL AUTO_INCREMENT, county_id INT NOT NULL DEFAULT 1, kind TINYINT NOT NULL, offender_character_id INT UNSIGNED NOT NULL, victim_character_id INT UNSIGNED NULL, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, at INT NOT NULL, witnessed TINYINT NOT NULL DEFAULT 0, reported TINYINT NOT NULL DEFAULT 0, description VARCHAR(96) NOT NULL DEFAULT '', PRIMARY KEY (id), KEY idx_offender (offender_character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("law-2-wanted", "CREATE TABLE IF NOT EXISTS wanted (character_id INT UNSIGNED NOT NULL, county_id INT NOT NULL DEFAULT 1, bounty INT NOT NULL DEFAULT 0, crime TINYINT NOT NULL DEFAULT 0, description VARCHAR(96) NOT NULL DEFAULT '', since INT NOT NULL, expires_at INT NOT NULL, PRIMARY KEY (character_id, county_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("law-3-sentences", "CREATE TABLE IF NOT EXISTS sentences (id INT UNSIGNED NOT NULL AUTO_INCREMENT, character_id INT UNSIGNED NOT NULL, kind TINYINT NOT NULL, county_id INT NOT NULL DEFAULT 1, minutes INT NOT NULL DEFAULT 0, served INT NOT NULL DEFAULT 0, fine INT NOT NULL DEFAULT 0, sentenced_by INT UNSIGNED NOT NULL DEFAULT 0, at INT NOT NULL, ticked_at INT NOT NULL DEFAULT 0, done TINYINT NOT NULL DEFAULT 0, outcome VARCHAR(24) NOT NULL DEFAULT '', PRIMARY KEY (id), KEY idx_active (character_id, done)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("law-4-marks", "CREATE TABLE IF NOT EXISTS law_marks (character_id INT UNSIGNED NOT NULL, flogged SMALLINT NOT NULL DEFAULT 0, branded TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("law-5-banishments", "CREATE TABLE IF NOT EXISTS banishments (character_id INT UNSIGNED NOT NULL, county_id INT NOT NULL DEFAULT 1, until INT NULL, PRIMARY KEY (character_id, county_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("law-6-guards", "CREATE TABLE IF NOT EXISTS law_guards (character_id INT UNSIGNED NOT NULL, county_id INT NOT NULL DEFAULT 1, rank TINYINT NOT NULL DEFAULT 1, appointed_by INT UNSIGNED NOT NULL DEFAULT 0, since INT NOT NULL, issued TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("law-7-bounties", "CREATE TABLE IF NOT EXISTS bounties_paid (id INT UNSIGNED NOT NULL AUTO_INCREMENT, character_id INT UNSIGNED NOT NULL, target_character_id INT UNSIGNED NOT NULL, amount INT NOT NULL, at INT NOT NULL, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
