CMD<ADMIN_LEVEL_TRIAL>:cards(cmdid, playerid, params[])
{
	#pragma unused cmdid

	new action[12];

	if (sscanf(params,"s[12]",action) || strcmp(action,"give",true))
	{
		SendClientMessage(playerid,0xFFFFFFFF,"Uso: /cards give");
		return 1;
	}

	if (!Inventory_Give(playerid,CARDS_ITEM_KIND,ITEM_CARDS))
	{
		SendClientMessage(playerid,0xFFFFFFFF,"Tu bolso está lleno.");
		return 1;
	}

	SendClientMessage(playerid,0xFFFFFFFF,"Tienes una baraja de cartas.");
	return 1;
}
