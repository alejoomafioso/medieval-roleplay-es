#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Por qué me siguen las moscas?","~w~Apestas. El sudor, el trabajo, la sangre y alguna que otra col podrida te ensucian con el tiempo. Cuando apestas, las moscas te persiguen, la gente lo ve por encima de tu cabeza, los aldeanos lo comentan, los comerciantes te cobran más y las familias no te aceptan en su mesa una vez que apestas.~n~~n~Lávate en una ~y~tina~w~ (el mercado, la iglesia del pueblo, la caseta de vigilancia) o en un río. El panel de personajes muestra lo limpio que estás.");
	Command_Describe("dirt","Personal: lee o configura tu propia suciedad (0-100).");
	SetTimer("Hygiene_Tick",HYGIENE_TICK_MS,true);
	SetTimer("Hygiene_FliesTick",HYGIENE_FLIES_MS,true);
}

hook Models_OnRegister()
{
	Models_AddObject(MODEL_HYGIENE_FLIES,"hygiene/flies.dff","light/light.txd",MAP_BASE_STATIC);
}

hook OnMigrationRun()
{
	Migration_Add("hygiene_hygiene","CREATE TABLE IF NOT EXISTS hygiene (character_id INT UNSIGNED NOT NULL PRIMARY KEY, dirt TINYINT UNSIGNED NOT NULL DEFAULT 0, updated_at INT NOT NULL DEFAULT 0) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
