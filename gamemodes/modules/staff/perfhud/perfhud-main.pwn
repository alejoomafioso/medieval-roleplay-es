#include <pp-hooks>

hook OnGameModeInit()
{
    Command_Describe("fps","Desarrollador: alterna tu FPS, ping y medidor de pérdida de paquetes.");
    Command_Describe("fpscheck","Desarrollador: recorra los puntos lentos a una hora fija (mediodía predeterminado, cielo despejado), gire en 8 direcciones y registre la mediana de FPS durante 12 segundos cada una; otra vez para parar.");
}
