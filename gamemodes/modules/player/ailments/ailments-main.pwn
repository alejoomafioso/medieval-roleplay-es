#include <pp-hooks>

hook OnGameModeInit()
{
	Command_Describe("ailment","Desarrollador: darle a un jugador una dolencia.");
	Command_Describe("ails","Desarrollador: enumera las dolencias de un jugador.");
	Command_Describe("ailturn","Desarrollador: mueve las dolencias de un jugador en un día.");
	Command_Describe("treat","Desarrollador: trata la dolencia de un jugador.");
	Command_Describe("cure","Desarrollador: cura la dolencia de un jugador.");
	Log_Info("ailments","%d dolencia(s) en el catálogo",AILMENT_COUNT);
}

hook OnMigrationRun()
{
	Migration_Add("ailments-1-character-ailments", "CREATE TABLE IF NOT EXISTS character_ailments (character_id INT UNSIGNED NOT NULL, ailment SMALLINT NOT NULL, stage TINYINT NOT NULL DEFAULT 0, stage_turn INT NOT NULL DEFAULT 0, severity TINYINT NOT NULL DEFAULT 0, diagnosed TINYINT(1) NOT NULL DEFAULT 0, source VARCHAR(32) NOT NULL DEFAULT '', PRIMARY KEY (character_id, ailment)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("ailments-2-character-marks", "CREATE TABLE IF NOT EXISTS character_marks (character_id INT UNSIGNED NOT NULL, mark SMALLINT NOT NULL, since_turn INT NOT NULL DEFAULT 0, PRIMARY KEY (character_id, mark)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
