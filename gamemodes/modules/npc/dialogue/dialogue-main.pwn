#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo uso el panel de conversación?","~w~Acércate a un aldeano, presiona ~y~Y~w~ y elige ~y~Habla con él~w~ o ~y~Habla con ella~w~. Elija un tema y luego haga clic en la línea que desea decir. Utilice ~y~Siguiente~w~ para ver más preguntas.~n~~n~Los aldeanos responden las opciones en este panel. Presione ~y~ESC~w~ o elija ~y~Adiós~w~ para detener.");
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué puedo preguntarle a un aldeano?","~w~El panel de conversación tiene ~y~Saludo~w~, ~y~Trabajo~w~, ~y~Familia~w~, ~y~Pueblo~w~ y ~y~Su oficio~w~. Pide trabajo o comida a través de esas filas. Los miembros del hogar también tienen preguntas sobre lo que dicen en su mesa.",false);
	new whereHelp[HELP_ANSWER_LEN];
	format(whereHelp,sizeof(whereHelp),"~w~Pregúntale a alguien que viva en el mismo pueblo. En ~y~Aldea~w~ hay preguntas como ~y~¿Dónde puedo encontrar al herrero?~w~ para hasta %d de los oficios de la aldea. Si el intercambio que deseas no está allí, pregúntale a otra persona.~n~~n~Te dicen dónde está esa persona ahora, hasta qué campana y adónde suele ir después de eso. La hora del timbre se muestra junto a la fecha en la parte superior de la pantalla.",DIALOGUE_WHERE_MAX);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo encuentro un aldeano?",whereHelp,false);
	Command_Describe("dialogue","Personal: vea si el servicio de diálogo responde, recargue su configuración, ábralo para todos, lea lo que recuerdan de usted.");
	Dialogue_LoadConfig();
	SetTimer("Dialogue_Tick",DIALOGUE_TICK_MS,true);
}
