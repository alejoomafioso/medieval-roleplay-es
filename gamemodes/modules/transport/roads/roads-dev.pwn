CMD<ADMIN_LEVEL_TRIAL>:roads(cmdid, playerid, params[])
{
	#pragma unused cmdid

	new action[12], value;

	if (!sscanf(params,"s[12]D(-1)",action,value) && !strcmp(action,"bandits",true))
	{
		Bandits_SetForce(value);

		if (value == 1)
		{
			new Float:x, Float:y, Float:z, point = -1, Float:best = 100000.0;
			GetPlayerPos(playerid,x,y,z);

			for (new i = 0;i < ROADS_SEED_AMBUSHES;i++)
			{
				new Float:d = VectorSize(x - g_RoadsAmbushes[i][0],y - g_RoadsAmbushes[i][1],0.0);

				if (d < best)
				{
					best = d;
					point = i;
				}
			}

			if (point != -1 && Bandits_Start(playerid,point) != -1)
			{
				SendClientMessage(playerid,0xFFFFFFFF,"Los bandidos vienen a por ti; cada paso por un tramo solitario puede tender una emboscada hasta /roads bandits -1.");
				return 1;
			}
		}

		SendClientMessage(playerid,0xFFFFFFFF,sprintf("Fuerza bandida: %d.",value));
		return 1;
	}

	if (!sscanf(params,"s[12]D(-1)",action,value) && !strcmp(action,"mud",true))
	{
		Roads_SetMudOverride(value);
		SendClientMessage(playerid,0xFFFFFFFF,sprintf("Anulación de lodo: %d (-1 sigue el clima). Fangoso ahora: %d.",value,Roads_IsMuddy()));
		return 1;
	}

	new Float:x, Float:y, Float:z, Float:distance;
	GetPlayerPos(playerid,x,y,z);
	new stone = Roads_NearestWaystone(x,y,distance);
	SendClientMessage(playerid,0xFFFFFFFF,sprintf("En una carretera: %d. Fangoso: %d. Escala de paseo %.2f. Waystones %d, más cercano %d a %.0f m. Línea de autocares %d puntos, %d paradas. Emboscadas %d.",Roads_IsOnRoad(x,y,z - 1.0),Roads_IsMuddy(),Roads_GetScale(playerid),ROADS_SEED_WAYSTONES,stone,distance,ROADS_COACH_POINTS,ROADS_COACH_STOPS,ROADS_SEED_AMBUSHES));
	return 1;
}
