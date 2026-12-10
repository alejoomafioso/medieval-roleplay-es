#include <pp-hooks>

hook OnGameModeInit()
{
	Log_Info("injury","%d charcos, sangrado %ds",INJURY_PUDDLES,INJURY_BLEED_SECONDS);
}
