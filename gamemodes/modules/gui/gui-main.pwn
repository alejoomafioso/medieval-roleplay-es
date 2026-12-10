#include <pp-hooks>

hook OnGameModeInit()
{
	Command_Describe("fx","Personal: prueba un efecto de pantalla o devuélvelo.");
	Command_Describe("uidemo","Personal: muestre la demostración del kit de interfaz de usuario.");
	Keys_RegisterContext(KEY_SECONDARY_ATTACK,KEYS_PRIO_MENU,"Gui_KeyContext");
	Keys_RegisterContext(KEY_SPRINT,KEYS_PRIO_MENU,"Gui_KeyContext");
	Keys_RegisterContext(KEY_JUMP,KEYS_PRIO_MENU,"Gui_KeyContext");
	Keys_RegisterContext(KEY_HANDBRAKE,KEYS_PRIO_MENU,"Gui_KeyContext");
	SetTimer("Animator_Process",ANIMATION_UPDATE_RATE,true);
	Log_Info("gui","Cuadros de diálogo, avisos, desvanecimientos y el hud temporal listo.");
}
