#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Por qué suenan las campanas de la iglesia?","~w~Las campanas suenan las horas del día: ~y~Prima~w~ a las seis, cuando el pueblo se levanta y se abren las puertas; ~y~Terce~w~ a las nueve; ~y~Sext~w~ a las once, cena; ~y~Ninguno~w~ a uno; ~y~Vísperas~w~ a las seis, cena; ~y~Completas~w~ a las ocho, cuando las puertas están cerradas.~n~~n~En invierno el día es más corto: Prima a las ocho, Sexta al mediodía, Vísperas a las cuatro. La hora se muestra junto a la fecha en la parte superior de la pantalla.");
	Command_Describe("hours","Personal: muestra la hora de la iglesia y dispara el fotograma clave actual nuevamente.");
}

hook OnServerFinishLoading()
{
	Routine_Refresh();
}
