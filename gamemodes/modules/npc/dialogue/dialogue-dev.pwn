CMD<ADMIN_LEVEL_TRIAL>:dialogue(cmdid, playerid, params[])
{
	#pragma unused cmdid

	new action[12], rest[128];

	if (sscanf(params,"s[12]S()[128]",action,rest))
	{
		SendClientMessage(playerid,0xFFFFFFFF,"/dialogue status | reload | staffonly [0|1] | memory | camera [classic|fixed|scan]");
		return 1;
	}

	if (!strcmp(action,"status",true))
	{
		SendClientMessage(playerid,0xFFFFFFFF,sprintf("Diálogo: %s, %s, %s. Enviado %d, modelo %d, enlatado %d, fallido %d.",Dialogue_UsesModel(playerid) ? ("el modelo te responde") : ("líneas enlatadas para ti"),s_DialogueEnabledText(),s_DialogueStaffOnlyText(),Dialogue_GetStat(DIALOGUE_STAT_SENT),Dialogue_GetStat(DIALOGUE_STAT_MODEL),Dialogue_GetStat(DIALOGUE_STAT_CANNED),Dialogue_GetStat(DIALOGUE_STAT_FAILED)));
		SendClientMessage(playerid,0xD8CCB2FF,sprintf("Último problema: %s",Dialogue_LastError()));
		return 1;
	}

	if (!strcmp(action,"reload",true))
	{
		SendClientMessage(playerid,0xFFFFFFFF,Dialogue_LoadConfig() ? ("Leyendo scriptfiles/dialogue.ini de nuevo.") : ("No existe scriptfiles/dialogue.ini: solo líneas predefinidas."));
		return 1;
	}

	if (!strcmp(action,"staffonly",true))
	{
		Dialogue_SetStaffOnly(strval(rest) != 0);
		SendClientMessage(playerid,0xFFFFFFFF,strval(rest) != 0 ? ("Ahora sólo el personal recibe el modelo.") : ("Todos obtienen el modelo ahora."));
		return 1;
	}

	if (!strcmp(action,"memory",true))
	{
		new memory[DIALOGUE_MEMORY_LEN];
		Dialogue_GetMemory(playerid,memory);
		SendClientMessage(playerid,0xFFFFFFFF,memory[0] != EOS ? memory : ("No recuerdan nada de ti."));
		return 1;
	}

	if (!strcmp(action,"camera",true))
	{
		if (!strcmp(rest,"classic",true) || !strcmp(rest,"fixed",true))
		{
			Dialogue_SetCameraClassic(!strcmp(rest,"classic",true));
			SendClientMessage(playerid,0xFFFFFFFF,Dialogue_IsCameraClassic() ? ("Cámara de conversación: el antiguo punto fijo frente a ellos, sin paredes ni controles de jugador.") : ("Cámara de conversación: comparada con las paredes y otros jugadores."));
			return 1;
		}

		if (!strcmp(rest,"scan",true))
		{
			Dialogue_CameraScan(playerid);
			return 1;
		}

		SendClientMessage(playerid,0xFFFFFFFF,Dialogue_IsCameraClassic() ? ("Cámara de conversación: clásica. /dialogue camera fixed | scan") : ("Cámara de conversación: fija. /dialogue camera classic | scan"));
		return 1;
	}

	return 1;
}
