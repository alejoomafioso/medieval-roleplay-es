#include <pp-hooks>

hook OnGameModeInit()
{
    Help_Register(HELP_SECTION_START,"¿Cómo abro el panel de mi personaje?","~w~Presiona ~y~Correr + Caminar (Espacio + Alt izquierda)~w~ mientras estás a pie, fuera de combate y fuera del trabajo. También puedes abrir tu bolso (~y~N~w~) > Personaje. El panel muestra los detalles y la condición de tu personaje. Presione ~y~ESC~w~ para regresar.",true);
	Inventory_AddMenuButton("Personaje","CharPanel_OpenDeferred");
}
