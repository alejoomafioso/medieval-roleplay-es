CMD<ADMIN_LEVEL_TRIAL>:falltest(cmdid, playerid, params[])
{
	new Float:drop = 30.0;

	if (params[0] != EOS && sscanf(params,"f",drop))
	{
		Command_Usage(playerid,cmdid,"[soltar, predeterminado 30]");
		return 1;
	}

	new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid,x,y,z);
	SetPlayerPos(playerid,x,y,z - drop);
	SendClientMessage(playerid,0xFFFFFFFF,sprintf("Dejó caer %.0f bajo tierra. Dos segundos de caída te devuelven al último lugar donde estuviste.",drop));
	return 1;
}
