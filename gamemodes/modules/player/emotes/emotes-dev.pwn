CMD<ADMIN_LEVEL_TRIAL>:emote(cmdid, playerid, params[])
{
	#pragma unused cmdid

	new emote;

	if (sscanf(params,"i",emote))
	{
		SendClientMessage(playerid,0xFFFFFFFF,sprintf("/emote <0-%d> reproduce un gesto por número (Walk + N abre el panel). Reproduciendo: %d.",Emotes_Count() - 1,Emotes_GetPlaying(playerid)));
		return 1;
	}

	if (!Emotes_Play(playerid,emote))
	{
		SendClientMessage(playerid,0xFFFFFFFF,"No puedes hacer eso aquí.");
	}

	return 1;
}
