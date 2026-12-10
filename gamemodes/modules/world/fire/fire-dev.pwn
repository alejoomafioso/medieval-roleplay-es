CMD<ADMIN_LEVEL_ADMIN>:fire(cmdid, playerid, params[])
{
	#pragma unused cmdid

	new action[12], which[16], value;

	if (sscanf(params,"s[12]S(near)[16]I(0)",action,which,value))
	{
		SendClientMessage(playerid,0xFFFFFFFF,"/fire list | start|out|gut|rebuild|paid <clave o cerca> | heat <clave o cerca> <0-100>");
		return 1;
	}

	if (!strcmp(action,"list",true))
	{
		SendClientMessage(playerid,0xFFFFFFFF,sprintf("%d edificios pueden arder: %d ardiendo, %d destruidos. El crecimiento ahora %d es un tic.",FIRE_SEED_BUILDINGS,Fire_CountBurning(),Fire_CountGutted(),Fire_GetGrowth()));

		for (new building = 0;building < FIRE_SEED_BUILDINGS;building++)
		{
			if (Fire_GetState(building) != FIRE_STATE_SOUND)
			{
				new name[28];
				Fire_GetName(building,name);
				SendClientMessage(playerid,0xFFFFFFFF,sprintf("%s (%s): %s, calentar %d, de %s",name,g_FireBuildingDefs[building][E_FIRE_BUILDING_DEF_KEY],g_FireStateNames[Fire_GetState(building)],Fire_GetHeat(building),Fire_GetCause(building) >= 0 && Fire_GetCause(building) < FIRE_CAUSE_COUNT ? g_FireCauseNames[Fire_GetCause(building)] : ("nothing")));
			}
		}

		return 1;
	}

	new building = !strcmp(which,"near",true) ? Fire_FindNearPlayer(playerid,20.0) : Fire_FindByKey(which);

	if (building == -1)
	{
		SendClientMessage(playerid,0xFFFFFFFF,"No hay ningún edificio allí: quédate junto a uno o da su clave (lista /fire).");
		return 1;
	}

	new name[28];
	Fire_GetName(building,name);

	if (!strcmp(action,"start",true))
	{
		SendClientMessage(playerid,0xFFFFFFFF,Fire_Start(building,FIRE_CAUSE_STAFF) ? sprintf("%s está encendido.",name) : ("Está ardiendo o ya quemado."));
	}
	else if (!strcmp(action,"out",true))
	{
		Fire_PutOut(building);
		SendClientMessage(playerid,0xFFFFFFFF,"Apagar.");
	}
	else if (!strcmp(action,"gut",true))
	{
		Fire_Gut(building);
		SendClientMessage(playerid,0xFFFFFFFF,"Gutted.");
	}
	else if (!strcmp(action,"rebuild",true))
	{
		Fire_Rebuild(building);
		SendClientMessage(playerid,0xFFFFFFFF,"Rebuilt.");
	}
	else if (!strcmp(action,"paid",true))
	{
		Fire_SetRebuildPaid(building);
		SendClientMessage(playerid,0xFFFFFFFF,"Pagado: reconstruido al amanecer.");
	}
	else if (!strcmp(action,"heat",true))
	{
		Fire_SetHeat(building,value);
		SendClientMessage(playerid,0xFFFFFFFF,sprintf("Calor %d.",Fire_GetHeat(building)));
	}
	else
	{
		SendClientMessage(playerid,0xFFFFFFFF,"Desconocido: usa /fire para ver la lista.");
	}

	return 1;
}
