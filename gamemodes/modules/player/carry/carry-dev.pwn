CMD<ADMIN_LEVEL_TRIAL>:carrydebug(cmdid, playerid, params[])
{
	#pragma unused cmdid

	new line[96];
	Carry_Refresh(playerid);
	Carry_Describe(playerid,line);
	SendClientMessage(playerid,0xFFFFFFFF,sprintf("Llevando %s. Banda %d, voluminoso %d, modelo de carga %d, ritmo %d (0 libre, 1 sin sprint, 2 caminando), sin aliento %d.",line,Carry_GetBand(playerid),Inventory_CountBulky(playerid),Carry_GetLoad(playerid),Carry_GetPace(playerid),_:Carry_IsWinded(playerid)));
	return 1;
}
