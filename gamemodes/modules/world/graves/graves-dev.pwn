static Graves_DevPlot(playerid,const yard[])
{
	yield 1;

	new Float:x, Float:y, Float:z, Float:a, Float:groundZ, yardCopy[GRAVES_KEY_LEN];
	strcopy(yardCopy,yard);
	GetPlayerPos(playerid,x,y,z);
	GetPlayerFacingAngle(playerid,a);
	x += 1.5 * floatsin(-a,degrees);
	y += 1.5 * floatcos(-a,degrees);

	if (!Placement_FindSurface(x,y,z + 0.5,3.0,groundZ))
	{
		groundZ = z - 1.0;
	}

	new grave = await Grave_CreatePlot(yardCopy,x,y,groundZ,Util_NormalizeAngle(a + 90.0),GetPlayerVirtualWorld(playerid),GetPlayerInterior(playerid));

	if (IsPlayerConnected(playerid))
	{
		SendClientMessage(playerid,0xFFFFFFFF,grave == -1 ? ("La trama no se pudo salvar. La lista puede estar llena.") : sprintf("Parcela %d de '%s' marcada 1,5 m más adelante, con la cabeza alejada de usted. %d parcela(s) libres en total.",Grave_CountYard(yardCopy),yardCopy,Grave_CountPlots(true)));
	}
}

static Graves_DevBury(playerid,characterid)
{
	yield 1;

	new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid,x,y,z);
	new grave = await Graves_Bury(characterid,x,y,z);

	if (IsPlayerConnected(playerid))
	{
		SendClientMessage(playerid,0xFFFFFFFF,grave != -1 ? ("Enterrado en la parcela libre más cercana. El funeral está fijado.") : ("No enterrado en una trama: ya enterrado, sin tal personaje, o sin trama libre (entonces la cripta se los llevó, si la hay)."));
	}
}

static Graves_DevCrypt(playerid,const key[])
{
	yield 1;

	new Float:x, Float:y, Float:z, Float:a, keyCopy[GRAVES_KEY_LEN];
	strcopy(keyCopy,key);
	GetPlayerPos(playerid,x,y,z);
	GetPlayerFacingAngle(playerid,a);
	new crypt = await Crypt_Create(keyCopy,x,y,z,a,GetPlayerVirtualWorld(playerid),GetPlayerInterior(playerid));

	if (IsPlayerConnected(playerid))
	{
		SendClientMessage(playerid,0xFFFFFFFF,crypt == -1 ? ("La cripta no se pudo salvar. La lista puede estar llena.") : sprintf("La cripta '%s' se abre aquí (mirando hacia donde miras). /crypt enter para mirar dentro.",keyCopy));
	}
}

static Graves_DevFill(playerid,crypt,count)
{
	yield 1;

	new placed = 0;

	for (new i = 0;i < count;i++)
	{
		new niche = Crypt_FindFreeNiche(crypt);

		if (niche == -1 && Crypt_Grow(crypt))
		{
			niche = Crypt_FindFreeNiche(crypt);
		}

		if (niche == -1)
		{
			break;
		}

		await mysql_aquery_s(g_Mysql,str_format("INSERT INTO crypt_niches (crypt_id, niche, character_id) VALUES (%d, %d, 0)",Crypt_GetRow(crypt),niche));

		new row = cache_insert_id();

		if (row > 0 && Crypt_AddNiche(row,crypt,niche,0,sprintf("Alma de prueba %d",niche + 1),0,30,40,"la prueba") != -1)
		{
			placed++;
		}
	}

	if (IsPlayerConnected(playerid))
	{
		SendClientMessage(playerid,0xFFFFFFFF,sprintf("%d nicho(s) de prueba sellados; la cripta tiene %d cámara(s).",placed,Crypt_GetChambers(crypt)));
	}
}

CMD<ADMIN_LEVEL_TRIAL>:grave(cmdid, playerid, params[])
{
	#pragma unused cmdid

	new action[12], arg[GRAVES_KEY_LEN];

	if (sscanf(params,"s[12]S()[24]",action,arg))
	{
		SendClientMessage(playerid,0xFFFFFFFF,"Uso: /grave plot <patio>, remove, list, bury <id de personaje>, settle, marker <madera|lápida|cruz>, funeral, exhume");
		return 1;
	}

	if (!strcmp(action,"plot",true))
	{
		if (arg[0] == EOS)
		{
			SendClientMessage(playerid,0xFFFFFFFF,"Uso: /grave plot <patio>, por ejemplo /grave plot monastery. Colócate a los pies, mirando a la cabecera.");
			return 1;
		}

		Graves_DevPlot(playerid,arg);
		return 1;
	}

	if (!strcmp(action,"list",true))
	{
		SendClientMessage(playerid,0xFFFFFFFF,sprintf("%d parcela(s), %d libre; %d funeral(es) esperando%s.",Grave_CountPlots(),Grave_CountPlots(true),Funeral_CountPending(),Funeral_IsRiteRunning() ? (", uno en marcha") : ("")));
		return 1;
	}

	if (!strcmp(action,"bury",true))
	{
		new characterid = strval(arg);

		if (characterid <= 0)
		{
			SendClientMessage(playerid,0xFFFFFFFF,"Uso: /grave bury <id de personaje>. El personaje debe estar muerto definitivamente.");
			return 1;
		}

		Graves_DevBury(playerid,characterid);
		return 1;
	}

	new grave = Grave_FindForPlayer(playerid,3.0);

	if (grave == -1)
	{
		SendClientMessage(playerid,0xFFFFFFFF,"No hay ninguna parcela a menos de 3 m de usted.");
		return 1;
	}

	if (!strcmp(action,"remove",true))
	{
		if (Grave_IsTaken(grave))
		{
			SendClientMessage(playerid,0xFFFFFFFF,"Alguien yace ahí. Usa /grave exhume primero.");
			return 1;
		}

		Grave_RemovePlot(grave);
		SendClientMessage(playerid,0xFFFFFFFF,"La trama se ha ido.");
		return 1;
	}

	if (!strcmp(action,"exhume",true))
	{
		Grave_Exhume(grave);
		SendClientMessage(playerid,0xFFFFFFFF,"La trama vuelve a estar vacía.");
		return 1;
	}

	if (!strcmp(action,"settle",true))
	{
		Grave_Settle(grave);
		SendClientMessage(playerid,0xFFFFFFFF,"El montículo se ha asentado y cubierto de pasto.");
		return 1;
	}

	if (!strcmp(action,"marker",true))
	{
		for (new i = 0;i < GRAVE_MARKER_COUNT;i++)
		{
			if (!strcmp(arg,g_GraveMarkerNames[i],true))
			{
				Grave_SetMarker(grave,i);
				SendClientMessage(playerid,0xFFFFFFFF,sprintf("La tumba ahora tiene un marcador %s.",g_GraveMarkerNames[i]));
				return 1;
			}
		}

		SendClientMessage(playerid,0xFFFFFFFF,"Uso: /grave marker <madera|lápida|cruz>");
		return 1;
	}

	if (!strcmp(action,"funeral",true))
	{
		new funeral = Funeral_FindByCharacter(Grave_GetCharacter(grave));

		if (funeral == -1 || !Funeral_StartRite(funeral))
		{
			SendClientMessage(playerid,0xFFFFFFFF,"No hay ningún funeral esperando a esta tumba, o ya hay uno en marcha.");
			return 1;
		}

		SendClientMessage(playerid,0xFFFFFFFF,"El sacerdote llega a la tumba.");
		return 1;
	}

	SendClientMessage(playerid,0xFFFFFFFF,"Uso: /grave plot <patio>, remove, list, bury <id de personaje>, settle, marker <madera|lápida|cruz>, funeral, exhume");
	return 1;
}

CMD<ADMIN_LEVEL_TRIAL>:crypt(cmdid, playerid, params[])
{
	#pragma unused cmdid

	new action[12], arg[GRAVES_KEY_LEN];

	if (sscanf(params,"s[12]S()[24]",action,arg))
	{
		SendClientMessage(playerid,0xFFFFFFFF,"Uso: /crypt place <clave>, enter, grow, fill <cantidad>, list, remove");
		return 1;
	}

	if (!strcmp(action,"place",true))
	{
		if (arg[0] == EOS)
		{
			SendClientMessage(playerid,0xFFFFFFFF,"Uso: /crypt place <clave>. Colócate en la puerta, mirando hacia fuera.");
			return 1;
		}

		Graves_DevCrypt(playerid,arg);
		return 1;
	}

	if (!strcmp(action,"list",true))
	{
		for (new i = 0;i < CRYPT_MAX;i++)
		{
			if (Crypt_IsValid(i))
			{
				new key[GRAVES_KEY_LEN];
				Crypt_GetKey(i,key);
				SendClientMessage(playerid,0xFFFFFFFF,sprintf("%s: %d cámara(s), %d de %d nichos sellados, mundo %d.",key,Crypt_GetChambers(i),Crypt_CountNiches(i),Crypt_GetChambers(i) * CRYPT_NICHES_PER_CHAMBER,Crypt_GetWorld(i)));
			}
		}

		return 1;
	}

	new crypt = Crypt_FindByWorld(GetPlayerVirtualWorld(playerid));

	if (crypt == -1)
	{
		crypt = Crypt_FindDoorNear(playerid,6.0);
	}

	if (crypt == -1)
	{
		for (new i = 0;i < CRYPT_MAX && crypt == -1;i++)
		{
			if (Crypt_IsValid(i))
			{
				crypt = i;
			}
		}
	}

	if (crypt == -1)
	{
		SendClientMessage(playerid,0xFFFFFFFF,"Todavía no hay cripta. Usa /crypt place <clave> en la puerta de una iglesia.");
		return 1;
	}

	if (!strcmp(action,"enter",true))
	{
		Crypt_Enter(playerid,crypt);
		return 1;
	}

	if (!strcmp(action,"grow",true))
	{
		SendClientMessage(playerid,0xFFFFFFFF,Crypt_Grow(crypt) ? ("Se cava una nueva cámara.") : ("La cripta es tan grande como parece."));
		return 1;
	}

	if (!strcmp(action,"fill",true))
	{
		Graves_DevFill(playerid,crypt,Util_ClampInt(strval(arg),1,CRYPT_NICHES_PER_CHAMBER * 2));
		return 1;
	}

	if (!strcmp(action,"remove",true))
	{
		Crypt_Remove(crypt);
		SendClientMessage(playerid,0xFFFFFFFF,"La cripta y sus nichos han desaparecido.");
		return 1;
	}

	SendClientMessage(playerid,0xFFFFFFFF,"Uso: /crypt place <clave>, enter, grow, fill <cantidad>, list, remove");
	return 1;
}
