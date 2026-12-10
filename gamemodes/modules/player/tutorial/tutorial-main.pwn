#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_START,"¿Por dónde empiezo?","~w~A partir de ahora, nadie te dirá qué hacer a continuación. Estos te ayudarán a encontrar tu lugar.~n~~n~La mayoría de las ~y~familias del pueblo~w~ alimentan a un huésped de forma gratuita. Presiona ~y~Y~w~ en uno de ellos antes de que suene el mediodía o la campana de la tarde (Sexto o Vísperas) y pide comer con ellos. Elige ~y~Pregunta si hay trabajo~w~ para un ~y~recado~w~ que pague monedas. Durante tus primeras ~y~2 horas~w~ de juego, los recados pagan el doble.~n~~n~~y~Bohuslav~w~, el comerciante del mercado de Talmberg, compra lo que recolectas. También vende cuerdas, pergaminos y un cabestro para caballo. Por un pfennig te llena el odre de agua. Los ~y~tablones de anuncios~w~ del mercado y de la aldea de la iglesia enumeran trabajos remunerados y noticias.");
	Command_Describe("tutskip","Desarrollador: salta el tutorial.");
	TutorialIsland_Create();
	Timer_Start(Tutorial_BoonTick,TUTORIAL_BOON_TICK_MS);
}
