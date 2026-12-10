CMD<ADMIN_LEVEL_NONE>:g(cmdid, playerid, params[])
{
	new group = Groups_GetChatGroup(playerid);

	if (group == GROUP_INVALID)
	{
		SendClientMessage(playerid,COMMAND_COLOUR_ERROR,"No perteneces a ningún grupo.");
		return 1;
	}

	if (isnull(params))
	{
		new name[GROUPS_NAME_LEN];
		Groups_GetName(group,name);
		Command_Usage(playerid,cmdid,sprintf("<texto> (a %s; elige otro en el panel de tu grupo)",name));
		return 1;
	}

	Groups_Word(playerid,group,params);
	return 1;
}
