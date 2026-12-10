#include <pp-hooks>

hook OnGameModeInit()
{
	Command_Describe("near","Personal: enumere los objetos del mapa más cercanos a usted.");
	Command_Describe("cols","Personal: enumera las piezas de colisión a tu alrededor.");
	Command_Describe("hide","Personal: oculta piezas de colisión por id desde /cols.");
	Command_Describe("ray","Bastón: lanza un rayo hacia abajo para comprobar el suelo.");
	Command_Describe("raydump","Personal: lanza un rayo hacia abajo en cada sonda de scriptfiles/mapq/probes.txt, para la paridad con mapq.py.");
	Command_Describe("fw","Personal: empújese hacia adelante.");
	Command_Describe("up","Personal: empújate hacia arriba.");
	Command_Describe("dn","Personal: empújate hacia abajo.");
	Command_Describe("walllog","Personal: registra las paredes invisibles contra las que empujas.");
	Command_Describe("flymode","Personal: vuela la cámara por el mapa.");
	Command_Describe("pos","Staff: imprime tu posición o la cámara.");
	Command_Describe("mapzones","Personal: enciende o apaga el mapa de radar dibujado.");
	Streamer_VisibleItems(STREAMER_TYPE_OBJECT,MAP_VISIBLE_OBJECTS);
	CA_RemoveBuilding(-1,0.0,0.0,0.0,MAP_STRIP_RADIUS);
	CA_RemoveBuilding(-1,MAP_EDGE_STRIP_X,MAP_EDGE_STRIP_Y,MAP_EDGE_STRIP_Z,MAP_EDGE_STRIP_RADIUS);

	if (!CA_Init())
	{
		Log_Error("map","ColAndreas no tiene datos de colisiones, los rayos no responden nada");
	}

	Timer_Start(Map_WallCheck,MAP_WALL_CHECK_MS);
	Boot_RegisterLoader("Map_BuildRadarOnBoot");
}
