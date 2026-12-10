#include <pp-hooks>

hook OnGameModeInit()
{
	Recipe_RegisterSceneAnims();
	Log_Info("jobs","%d oficio(s), %d ocupación(es), %d receta(s)",TRADE_COUNT,OCCUPATION_COUNT,Recipe_GetCount());
}
