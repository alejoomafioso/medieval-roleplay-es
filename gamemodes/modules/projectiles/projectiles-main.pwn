#include <pp-hooks>

hook OnGameModeInit()
{
	new text[HELP_ANSWER_LEN];
	format(text,sizeof(text),"~w~Presiona ~y~Y~w~ para dibujar la ballesta. Una ballesta floja debe girarse antes de que pueda disparar. ~y~Clic izquierdo~w~ para comenzar a girar. Tarda unos %d segundos, y si alguien te golpea, pierdes el agarre y tienes que empezar de nuevo.~n~~n~Cuando esté extendido, ~y~haz clic izquierdo~w~ para colocar un perno. Luego ~y~haga clic izquierdo~w~ una vez más para disparar hacia donde apunta la mira. Un rayo golpea más fuerte que una flecha y vuela más plano, y cada disparo usa un rayo de tu bolsa.",PROJECTILE_CRANK_MS / 1000);
	Help_Register(HELP_SECTION_COMBAT,"¿Cómo uso una ballesta?",text);
	Help_Register(HELP_SECTION_COMBAT,"¿Cómo uso un cabestrillo?","~w~Presiona ~y~Y~w~ para dibujar el cabestrillo. ~y~Haz clic izquierdo~w~ para cargar una piedra de tu bolsa. La carga tarda menos de un segundo. Luego ~y~haz clic izquierdo~w~ nuevamente para girar la honda y disparar hacia donde apunta la mira.~n~~n~Una honda hace menos daño que un arco, pero las piedras son baratas. Puedes recolectarlos en un afloramiento rocoso, y una piedra que falla se encuentra donde aterrizó para que puedas recogerla nuevamente.");
	AnimPreload_Register("GRENADE");
	Log_Info("projectiles","alcance %.0fm, %d en vuelo como máximo",PROJECTILE_RANGE,MAX_PROJECTILES);
}
