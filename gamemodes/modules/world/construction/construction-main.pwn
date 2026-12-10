#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_WORK,"¿Cómo reparo una casa?","~w~Los edificios se deterioran un poco cada día y las tormentas y los incendios los derriban. Párate junto a las paredes de uno que necesita reparación y presiona ~y~Y~w~ para exponer el trabajo: está publicado en los tableros. Lleva los materiales a su reserva y luego turnaos para trabajar allí. Utilice un martillo para madera y parches de techo, o un cincel para piedra. Cualquiera puede limpiar tejados desgastados o mezclar mortero.",true);
	Help_Register(HELP_SECTION_WORK,"¿Por qué cuidar el techo?","~w~Elija Cuidar el techo en el sitio de construcción para reparar sus vigas y revestimiento. El edificio luce igual cuando terminas. El cuidado del techo previene incendios provocados por rayos y antorchas caídas, y reduce a la mitad la posibilidad de que el fuego se propague desde los edificios cercanos. Quien tenga una habitación en la casa, un sacerdote o el señor del condado puede encargar este trabajo.",false);
	Command_Describe("build","Personal: enumerar las obras de construcción, establecer el estado o el techo de un edificio, iniciar, avanzar, terminar o detener las obras, capear todo.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Build_PromptContext");
	SetTimer("Build_PromptTick",BUILD_PROMPT_MS,true);
	Boot_RegisterLoader("Build_LoadOnBoot");
}

hook OnMigrationRun()
{
	Migration_Add("construction-1-condition","ALTER TABLE buildings ADD COLUMN IF NOT EXISTS `condition` TINYINT NOT NULL DEFAULT 100, ADD COLUMN IF NOT EXISTS roof TINYINT NOT NULL DEFAULT 0");
	Migration_Add("construction-2-projects","CREATE TABLE IF NOT EXISTS build_projects (id INT UNSIGNED NOT NULL AUTO_INCREMENT, building_key VARCHAR(16) NOT NULL, kind TINYINT NOT NULL, commissioned_by INT UNSIGNED NOT NULL DEFAULT 0, stockpile_container_id INT NOT NULL DEFAULT 0, stage TINYINT NOT NULL DEFAULT 0, state TINYINT NOT NULL DEFAULT 0, created_at INT NOT NULL, done_at INT NOT NULL DEFAULT 0, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("construction-3-stages","CREATE TABLE IF NOT EXISTS project_stages (project_id INT UNSIGNED NOT NULL, idx TINYINT NOT NULL, stage TINYINT NOT NULL, need INT NOT NULL, done INT NOT NULL DEFAULT 0, PRIMARY KEY (project_id, idx)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("construction-4-labour","CREATE TABLE IF NOT EXISTS project_labour (project_id INT UNSIGNED NOT NULL, character_id INT UNSIGNED NOT NULL, scenes INT NOT NULL DEFAULT 0, PRIMARY KEY (project_id, character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("construction-5-roof-notices","UPDATE notices SET title = 'Work wanted: Tend the roof' WHERE BINARY title = 'Work wanted: A tiled roof' AND text LIKE 'Building work at %. Bring % to the stockpile there and lend a hand.'");
}

forward Build_LoadOnBoot();

public Build_LoadOnBoot()
{
	new projects = await Build_Load();
	Log_Info("construction","%d obras en curso",projects);
	Boot_LoaderDone();
	return 1;
}
