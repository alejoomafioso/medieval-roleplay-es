#include <pp-hooks>

hook OnGameModeInit()
{
    fremove("maintenance.done");
    Command_Describe("maintenance","Gestión: /maintenance <minutos> [motivo], o /maintenance cancel.");
    SetTimer("Maintenance_Tick",1000,true);
}
