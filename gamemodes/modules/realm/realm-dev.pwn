CMD<ADMIN_LEVEL_MANAGER>:realm(cmdid, playerid, params[])
{
	#pragma unused cmdid

	new action[12], rest[48];

	if (sscanf(params,"s[12]S()[48]",action,rest))
	{
		SendClientMessage(playerid,0xFFFFFFFF,"/realm duke|count|regent <jugador> (0 lo retira) | policy <clave> <valor> | dues <aldea 0-2> <moneda> | info");
		return 1;
	}

	if (!strcmp(action,"duke",true) || !strcmp(action,"count",true) || !strcmp(action,"regent",true))
	{
		new target;

		if (sscanf(rest,"r",target))
		{
			Realm_SetOffice(!strcmp(action,"duke",true) ? 0 : (!strcmp(action,"count",true) ? 1 : 2),0);
			SendClientMessage(playerid,0xFFFFFFFF,"La oficina está vacía.");
			return 1;
		}

		Realm_SetOffice(!strcmp(action,"duke",true) ? 0 : (!strcmp(action,"count",true) ? 1 : 2),Character_GetId(target));
		SendClientMessage(playerid,0xFFFFFFFF,"La oficina está llena.");
		return 1;
	}

	if (!strcmp(action,"policy",true))
	{
		new key[REALM_KEY_LEN], value;

		if (sscanf(rest,"s[32]i",key,value) || Realm_FindPolicy(key) == -1)
		{
			SendClientMessage(playerid,0xFFFFFFFF,"/realm policy <clave> <valor>");
			return 1;
		}

		SendClientMessage(playerid,0xFFFFFFFF,sprintf("Establecer en %d (sujeto a los límites del duque).",Realm_SetPolicy(REALM_COUNTY,Realm_FindPolicy(key),value,Character_GetId(playerid))));
		return 1;
	}

	if (!strcmp(action,"dues",true))
	{
		new village, coin;

		if (!sscanf(rest,"ii",village,coin))
		{
			Realm_AddDues(REALM_COUNTY,village,coin);
		}

		SendClientMessage(playerid,0xFFFFFFFF,sprintf("Cuotas: %d / %d / %d.",Realm_GetDues(0),Realm_GetDues(1),Realm_GetDues(2)));
		return 1;
	}

	SendClientMessage(playerid,0xFFFFFFFF,sprintf("Conde %d, regente %d, duque %d, vacante %d, tesorería %d pf, %d decretos, mayordomo actor %d, %d peajes.",Realm_GetCount(),Realm_GetRegent(),Realm_GetDuke(),Realm_IsVacant(),Realm_TreasuryCoin(),Realm_CountDecrees(),Realm_GetSteward(),REALM_SEED_TOLLS));
	return 1;
}
