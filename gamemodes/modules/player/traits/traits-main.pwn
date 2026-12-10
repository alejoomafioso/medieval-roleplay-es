#include <pp-hooks>

hook OnGameModeInit()
{
	Log_Info("traits","%d efectos de rasgo en juego",Traits_CountEffects());
	Help_Register(HELP_SECTION_START,"¿Qué hacen mis rasgos?","~w~Tus dos ~y~rasgos~w~ y tu ~y~fuerza de voluntad~w~ cambian la rapidez con la que tienes hambre, cómo te afecta el frío y cómo luchas y trabajas.~n~~n~Cada uno que hace algo se enumera debajo de tu personaje (~y~Sprint + Walk~w~) > ~y~Buffs~w~, con lo que hace por ti.");
}
