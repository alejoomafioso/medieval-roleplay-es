#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Dónde puedo lavarme?","~w~En los ~y~lavaderos~w~ junto al mercado de Talmberg, la iglesia y la caseta de vigilancia: quédate junto a uno y pulsa ~y~Y~w~. Cada lavado aspira el agua hacia abajo y el comedero se vuelve a llenar con el paso de las horas. También puedes lavarte en un río, aunque no quedarás tan limpio.",false);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Dónde puedo conseguir agua potable?","~w~Párate junto a un pozo, como el pozo de Talmberg o el pozo de la iglesia de la aldea, y presiona ~y~Y~w~. Si su odre de agua está parcialmente vacío, se vuelve a llenar; en caso contrario, se bebe del pozo. Los pozos nunca se congelan ni se secan. El manantial del monasterio y los comerciantes del mercado también dan agua.",false);
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Yard_PromptContext");
	SetTimer("Yard_PromptTick",YARD_PROMPT_MS,true);
	Yard_Place();
}
