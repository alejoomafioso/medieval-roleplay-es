#include <pp-hooks>

hook OnGameModeInit()
{
	SetTimer("Weather_SnowTick",WEATHER_SNOW_TICK_MS,true);
	SetTimer("Weather_MinuteTick",60000,true);
	Command_Describe("snow","Personal: iniciar una pequeña nevada, detenerla o dejar que pase el invierno.");
}
