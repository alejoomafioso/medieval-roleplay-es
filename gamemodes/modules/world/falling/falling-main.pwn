#include <pp-hooks>

hook OnGameModeInit()
{
	Command_Describe("stuck","¿Cayendo por el mapa o atrapado en el paisaje? Te devuelve al lugar donde estuviste por última vez, en tierra firme.");
	Command_Describe("falltest","Personal: colóquese debajo del mapa para probar el rescate en caída.");
	Log_Info("falling","guardia debajo del mapa en los rayos ColAndreas");
}
