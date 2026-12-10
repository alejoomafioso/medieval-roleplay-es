#include <pp-hooks>

hook OnGameModeInit()
{
    Help_Register(HELP_SECTION_SURVIVAL,"¿Qué significan las barras de supervivencia?","~w~Las barras en la parte inferior derecha muestran ~y~Salud~w~, ~y~Resistencia~w~, ~y~Hambre~w~, ~y~Sed~w~ y ~y~Calidez~w~. Come y bebe de tu bolso (~y~N~w~) antes de que se vacíe el hambre o la sed. Los bares vacíos de comida y bebida cuestan salud. Use ropa abrigada o párese cerca del fuego cuando baje el calor. La resistencia se recupera cuando descansas entre acciones.",true);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo me mantengo alimentado y abrigado?","~w~Necesitas ~y~comida~w~, ~y~bebida~w~ y ~y~calor~w~. Las ~y~barras en la parte inferior derecha~w~ muestran cómo lo estás haciendo. Las noches de invierno son frías. Usa ropa abrigada o quédate cerca del fuego.~n~~n~Durante tu primera hora de juego, ~y~el calor del recién llegado~w~ mantiene el frío a raya. La ~y~barra al lado del mapa~w~ muestra cuánto tiempo le queda.");
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo como?","~w~El pescado crudo debe cocinarse antes de poder comerlo. ~y~La comida cocinada~w~ te llena más.~n~~n~Come de tu ~y~bolsa (N)~w~ cuando tu ~y~barra de comida~w~ esté baja. Si se vacía, pierdes salud.");
	Character_RegisterBusyCheck("Needs_BusyCheck");
	AnimPreload_Register("COMIDA");
	AnimPreload_Register("VENDER");
}

hook OnMigrationRun()
{
	Migration_Add("necesidades-1-columnas", "ALTER TABLE characters ADD COLUMN IF NOT EXISTS hunger INT NOT NULL DEFAULT 100000, ADD COLUMN IF NOT EXISTS thirst INT NOT NULL DEFAULT 100000");
}
