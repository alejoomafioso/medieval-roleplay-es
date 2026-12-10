#include <pp-hooks>

hook OnMigrationRun()
{
	Migration_Add("combat-1-hand-columns", "ALTER TABLE characters ADD COLUMN IF NOT EXISTS hand_weapon SMALLINT NOT NULL DEFAULT -1, ADD COLUMN IF NOT EXISTS hand_shield SMALLINT NOT NULL DEFAULT -1");
}

hook OnGameModeInit()
{
    new answer[HELP_ANSWER_LEN];
    format(answer,sizeof(answer),"~w~Guarda tu arma o tus puños con ~y~Y~w~, párate a %d metros de un jugador caído y presiona ~y~F~w~ para ayudarlo a levantarse. Recuperan algo de salud. Puedes ayudar a alguien que está caído, pero no puedes revivir a un personaje muerto.",floatround(COMBAT_REVIVE_RANGE));
    Help_Register(HELP_SECTION_COMBAT,"¿Cómo ayudo a un jugador caído?",answer,true);
    Help_Register(HELP_SECTION_COMBAT,"¿Cómo bloqueo y esquivo?","~w~En combate, mantén presionado ~y~haz clic derecho~w~ para bloquear. Para esquivar, suelta los botones del mouse y mantén presionado ~y~Sprint (Espacio)~w~ con ~y~hacia atrás~w~ o hacia un lado. Una tirada lateral necesita resistencia y no está disponible con un escudo a menos que estés usando un gran hacha. Deja que tu resistencia se recupere entre ataques.",false);
	Help_Register(HELP_SECTION_COMBAT,"¿Cómo peleo con un arma?","~w~Presiona ~y~Y~w~ para sacar tu arma y nuevamente para guardarla.~n~~n~La dirección que mantengas presionada decide el movimiento. Mantén presionado ~y~adelante~w~, ~y~atrás~w~, ~y~izquierda~w~ o ~y~derecha~w~ y ~y~clic izquierdo~w~ para girar en esa dirección. ~y~Clic derecho~w~ bloques.");
	Help_Register(HELP_SECTION_COMBAT,"¿Cómo peleo con mis puños?","~w~Tus ~y~puños~w~ siempre están contigo. Sin nada en tus manos, presiona ~y~Y~w~ para levantarlos. ~y~Clic izquierdo~w~ para empujar, mantén presionado ~y~hacia adelante~w~ y haz clic izquierdo para golpear, mantén presionado ~y~izquierda o derecha~w~ para enganchar y mantén presionado ~y~atrás~w~ para dar una patada. ~y~Clic derecho~w~ bloques. Mantén ~y~Sprint (Espacio)~w~ con la espalda o un costado para esquivar.~n~~n~Una ~y~patada~w~ derriba a las personas. Los puños pueden noquear a alguien pero nunca matarlo.");
	Character_RegisterBusyCheck("Combat_BusyCheck");
	Command_Describe("equip","Desarrollador: equipa cualquier arma por índice.");
	Command_Describe("equipshield","Desarrollador: equipa cualquier escudo por índice.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_ACTION,"Combat_KeyContext");
	Keys_RegisterContext(KEY_HANDBRAKE,KEYS_PRIO_ACTION,"Combat_KeyContext");
	Keys_RegisterContext(KEY_CTRL_BACK,KEYS_PRIO_ACTION,"Combat_KeyContext");
	AnimPreload_Register("SWORD");
	AnimPreload_Register("KNIFE");
	AnimPreload_Register("BASEBALL");
	AnimPreload_Register("DILDO");
	AnimPreload_Register("FIGHT_B");
	AnimPreload_Register("FIGHT_E");
	AnimPreload_Register("CRACK");
	AnimPreload_Register("CAMERA");
	Keys_RegisterContext(KEY_SECONDARY_ATTACK,KEYS_PRIO_ACTION,"Combat_KeyContext");
	Log_Info("combat","%d armas, %d escudos",WEAPON_COUNT,Shield_GetCount());
}
