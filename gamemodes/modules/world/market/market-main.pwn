#include <pp-hooks>

hook OnGameModeInit()
{
	Market_Place();
    Help_Register(HELP_SECTION_WORK,"¿Cuándo abre el mercado de Talmberg?","~w~El mercado abre los sábados de 09:00 a 16:00 según el calendario del condado. Los comerciantes traen sus mercancías y los aldeanos se reúnen en la plaza. Entre los días de mercado los puestos permanecen vacíos. La feria de temporada también abre el mercado.",true);
}

hook OnServerFinishLoading()
{
    Market_Refresh();
}

hook Calendar_OnHour(hour)
{
    #pragma unused hour
    Market_Refresh();
}

hook Calendar_OnSet()
{
    Market_Refresh();
}
