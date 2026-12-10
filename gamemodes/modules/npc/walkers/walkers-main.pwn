#include <pp-hooks>

hook OnGameModeInit()
{
	Walkers_Setup();
    SetTimer("Walkers_TrafficTick",250,true);
	Command_Describe("walkers","Personal: cuántos aldeanos están fuera y el tamaño de su gráfico de ruta.");
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Quiénes son las personas que caminan por las carreteras?","~w~Las personas en las carreteras pertenecen a los hogares del reino y caminan entre sus hogares y su trabajo.~n~~n~Acércate a alguien y presiona Y cuando aparezca el mensaje para hablar. Se detienen mientras hablas y continúan después de despedirte.");
}
