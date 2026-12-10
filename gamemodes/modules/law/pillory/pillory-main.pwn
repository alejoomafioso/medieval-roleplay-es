#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué puedo hacer en la picota?","~w~Acércate a alguien en la ~y~picota~w~ o el ~y~cepo~w~ y presiona ~y~Y~w~. Puedes tirarles un repollo podrido, burlarte o darles agua. Liberarlos es un delito a menos que seas un guardia de servicio.~n~~n~El tiempo en la picota solo pasa mientras el prisionero juega.",false);
	Boot_RegisterLoader("Pillory_LoadOnBoot");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Pillory_PromptContext");
	AnimPreload_Register("GRENADE");
	SetTimer("Pillory_PromptTick",LAW_PROMPT_MS,true);
	SetTimer("Pillory_Tick",5000,true);
}

hook OnMigrationRun()
{
	Migration_Add("law-8-devices", "CREATE TABLE IF NOT EXISTS law_devices (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind TINYINT NOT NULL, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, a FLOAT NOT NULL, world INT NOT NULL DEFAULT 0, interior INT NOT NULL DEFAULT 0, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
