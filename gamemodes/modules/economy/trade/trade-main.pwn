#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo cambio con otro jugador?","~w~Párate cara a cara con ellos y presiona ~y~Caminar + Y~w~ (Alt izquierda + Y). Una vez que estén de acuerdo, ambos verán su bolso y lo que cada uno da.~n~~n~Haga clic en los elementos de su bolso para colocarlos y haga clic nuevamente para recuperarlos. Los botones de monedas añaden pfennig. Cuando ambos estén contentos, ambos presionen ~y~Aceptar~w~. Cualquier cambio posterior anula las aceptaciones, para que nadie se deje engañar en el último momento.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Trade_KeyContext");
	SetTimer("Trade_Tick",TRADE_TICK_MS,true);
}
