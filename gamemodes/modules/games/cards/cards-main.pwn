#include <pp-hooks>

hook OnGameModeInit()
{
	new answer[HELP_ANSWER_LEN];
	format(answer,sizeof(answer),"~w~Lleva una ~y~mazo de cartas~w~, abre tu bolso y presiona ~y~Juegos~w~. Todos ponen la apuesta en el bote y reciben una carta, boca arriba.~n~~n~En cada ronda te quedas, subes según la apuesta o te retiras. Luego, tres cartas van a la pila de descarte y una carta se gira en el medio. Si la carta del medio tiene el mismo valor que la tuya, ganas el bote. Dos partidos lo comparten.~n~~n~Si se acaba el mazo, gana la carta más alta. Nadie aporta más de %d pfennig.",TABLE_STAKE_MAX);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo juego Lansquenet?",answer);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué carta Lansquenet es la más alta?","~w~La Reina es la más alta, luego el Rey y el Granjero, luego 7 hasta 1. En cartas iguales, las Hojas vencen a los Corazones, los Corazones vencen a las Campanas y las Campanas vencen a las Bellotas.",false);
	Table_RegisterGame(TABLE_GAME_CARDS,"Lansquenet",CARDS_ITEM_KIND,ITEM_CARDS,"Haz coincidir la carta del medio con la tuya para llevarte el bote.");
	Command_Describe("cards","Personal: regálate una baraja de cartas.");
	SetTimer("Cards_Tick",CARDS_TICK_MS,true);
}
