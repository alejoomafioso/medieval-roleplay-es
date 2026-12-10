#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo va un turno a los dados?","~w~Tira los seis dados. Haz clic en los dados que puntúan para conservarlos, luego ~y~Acumula~w~ los puntos o ~y~Tira el resto~w~ para obtener más. Si una tirada no tiene nada que puntuar, pierdes todo en ese turno.~n~~n~Conserva los seis y tira los seis nuevamente. El primero en alcanzar la puntuación acordada gana el bote. Si no te mueves en 30 segundos, el juego deposita tus mejores dados por ti.");
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué puntúa en los dados?","~w~Un solo 1 vale 100 y un solo 5 vale 50. Tres iguales valen la cara multiplicada por 100, y tres unos valen 1000. Cada dado extra de la misma cara lo duplica.~n~~n~Una serie de 1 a 5 vale 500, 2 a 6 vale 750 y 1 a 6 vale 1500.",false);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué hacen los dados especiales?","~w~Los dados especiales en tu bolsa se juegan en lugar de los simples, hasta seis. Un ~y~dado ponderado~w~ cae en 1 más a menudo y un ~y~dado pesado~w~ en 5. Un ~y~dado del diablo~w~ cuenta un 6 como 1. Un ~y~dado de la suerte~w~ te salva de una quiebra por juego al tirar los dados nuevamente.~n~~n~Todos en la mesa pueden ver qué dados juegas con.",false);
	Table_RegisterGame(TABLE_GAME_DICE,"dice",DICE_ITEM_KIND,ITEM_DICE,"El primero en llegar a %s se lleva el bote.","Jugar a","1500 puntos|3000 puntos|5000 puntos");
	Command_Describe("dice","Personal: da dados o manipula la siguiente tirada en tu mesa.");
	SetTimer("Dice_Tick",DICE_TICK_MS,true);
}
