#include <pp-hooks>

hook OnGameModeInit()
{
	Command_Describe("help","Respuestas a preguntas comunes y todos los comandos que puedes usar. /help y una palabra busca ambos.","","Help");
	Command_Describe("searchcmd","Busque la ayuda y los comandos, como /searchcmd susurro.","","Help");
}
