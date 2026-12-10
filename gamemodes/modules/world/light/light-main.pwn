#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo ilumino mi camino por la noche?","~w~Lleva una ~y~antorcha~w~ y colócala en tu bolso para encenderla. Se coloca en la mano izquierda y arde durante unos veinte minutos. Necesitas una llama: ~y~pedernal~w~ en tu bolso, un fuego cerca o la antorcha de otra persona.~n~~n~Haz clic en la antorcha encendida en tu bolso para apagarla o plantarla en el suelo. Una antorcha que apagas conserva lo que queda de ella.");
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo funciona una linterna?","~w~Una ~y~linterna~w~ cuelga de tu cinturón y deja tus manos libres. Enciende una ~y~vela~w~: una vela de sebo dura media hora, una vela de cera una hora.~n~~n~Haz clic en la linterna de tu bolso para encenderla. Haga clic en una vela para ponerla en la linterna o dejarla encendida.");
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo mantengo encendido un brasero o una fogata?","~w~Párese junto a él y presione ~y~Y~w~ para agregar combustible. Un brasero necesita ~y~carbón~w~ (dos horas) o ~y~leña~w~ (una hora). Una hoguera requiere leña, veinte minutos un tronco.~n~~n~Una fogata fría necesita una llama para encenderse.",false);
	Command_Describe("light","Personal: colocar braseros y hogueras, darles combustible, afinar el mango de la antorcha, comprobar la luna.");
	Light_InitFollows();
	Boot_RegisterLoader("Light_LoadOnBoot");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Light_PromptContext");
	AnimPreload_Register("BOMBER");
	SetTimer("Light_Tick",LIGHT_TICK_MS,true);
	SetTimer("Light_PromptTick",LIGHT_PROMPT_MS,true);
	SetTimer("Light_MoonTick",LIGHT_MOON_MS,true);
}

hook Models_OnRegister()
{
	Models_AddObject(MODEL_LIGHT_GLOW_S,"light/glow_s.dff","light/light.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_LIGHT_GLOW_M,"light/glow_m.dff","light/light.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_LIGHT_GLOW_L,"light/glow_l.dff","light/light.txd",MAP_BASE_STATIC);
}

hook OnMigrationRun()
{
	Migration_Add("light-1-sources", "CREATE TABLE IF NOT EXISTS light_sources (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind TINYINT NOT NULL, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, a FLOAT NOT NULL, world INT NOT NULL DEFAULT 0, interior INT NOT NULL DEFAULT 0, fuel INT NOT NULL DEFAULT 0, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
