#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_START,"¿Qué pasa si dejo de jugar por un tiempo?","~w~Después de ~y~cinco minutos~w~ sin moverte a algún lugar, trabajar, hablar o usar un panel, tu nombre aparece ~y~(ausente)~w~. Nadie puede golpearte ni dispararte mientras estás fuera y no ganas tiempo de talento. Después de ~y~quince minutos~w~ inactivo, se desconecta, o ~y~treinta~w~ en su habitación alquilada o acostado en una cama. Todo lo que haces te trae de vuelta.",false);
	Help_Register(HELP_SECTION_START,"¿Caminar en círculos me mantiene activo?","~w~No. Moverse cuenta cuando llegas a algún lugar: ~y~diez metros~w~ en cinco minutos. Hablar, trabajar, pelear, orar y usar menús también cuentan.",false);
}
