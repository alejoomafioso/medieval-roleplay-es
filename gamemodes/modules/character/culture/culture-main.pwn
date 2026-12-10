#include <pp-hooks>

hook OnMigrationRun()
{
	Migration_Add("culture-1-points", "CREATE TABLE IF NOT EXISTS culture_points (account_id INT UNSIGNED NOT NULL, points INT NOT NULL DEFAULT 0, PRIMARY KEY (account_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("culture-2-unlocks", "CREATE TABLE IF NOT EXISTS culture_unlocks (account_id INT UNSIGNED NOT NULL, culture SMALLINT NOT NULL, PRIMARY KEY (account_id, culture)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

hook OnGameModeInit()
{
	Command_Describe("language","Elige qué lengua hablas: la común o la tuya.","","Hablando");
	Command_Describe("cultureunlock","Dale a alguien puntos de desbloqueo cultural (loremasters).","Culture_UnlockCommandGate","Cultura");
	Log_Info("culture","%d cultura(s) en %d grupo(s), %d idioma(s)",CULTURE_COUNT,CULTURE_GROUP_COUNT,LANGUAGE_COUNT);
}
