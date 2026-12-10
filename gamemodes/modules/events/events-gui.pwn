static const s_DeclareHours[4] = {1, 2, 4, 8};
static const s_DeclarePurses[5] = {0, 120, 240, 480, 960};
static const s_DeclareFees[4] = {0, 6, 12, 24};

stock Events_OpenOrder(playerid)
{
	new lines[16][96], count = 0, now = gettime();

	for (new event = 0;event < EVENTS_MAX && count < sizeof(lines) - 2;event++)
	{
		if (!Events_IsValid(event))
		{
			continue;
		}

		new money[24], fee[24], left = Events_GetStarts(event) - now;
		Economy_Format(Events_GetPurse(event),money);
		Economy_Format(Events_GetFee(event),fee);
		format(lines[count++],96,"El %s: %s. Monedero %s, entrada %s.",g_EventKindNames[Events_GetKind(event)],left > 0 ? sprintf("en %d minutos",left / 60 + 1) : ("en marcha"),money,fee);

		for (new contest = 0;contest < CONTEST_COUNT && count < sizeof(lines);contest++)
		{
			if (Events_HasContest(event,contest))
			{
				format(lines[count++],96,"%s: %d ingresada, %d apuestas%s",g_ContestDefs[contest][E_CONTEST_DEF_NAME],Events_GetEntryCount(event,contest),Events_CountBets(event,contest),Events_IsContestDone(event,contest) ? (", hecho") : (Events_GetRunningContest() == contest && Events_GetRunningEvent() == event ? (", ahora") : ("")));
			}
		}
	}

	if (count == 0)
	{
		strcopy(lines[count++],"No se proclama nada. El señor declara torneos en el escritorio del mayordomo.",96);
	}

	new epoch = Gui_BeginFlow(playerid), Float:x, Float:y, Float:width;
	Kit_Begin(playerid,KIT_LAYER_SCREEN,"El orden del día");
	Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,EVENTS_PANEL_WIDTH + 80.0,float(count) * KIT_ROW + 6.0 + KIT_ROW + 12.0,"El orden del día",x,y,width);

	for (new i = 0;i < count;i++)
	{
		Kit_AddText(playerid,x,y + KIT_ROW * float(i),lines[i],i == 0 ? KIT_COLOUR_ACCENT : KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
	}

	Kit_AddButton(playerid,x + width / 2.0 - 40.0,y + float(count) * KIT_ROW + 8.0,80.0,GUI_BUTTON_BACK,KIT_BACK);
	await Kit_Present(playerid);

	if (Gui_IsFlowCurrent(playerid,epoch))
	{
		Kit_Close(playerid);
	}
}

static Events_OpenContests(list[],size = sizeof(list))
{
	new count = 0;

	for (new event = 0;event < EVENTS_MAX;event++)
	{
		for (new contest = 0;contest < CONTEST_COUNT && count < size;contest++)
		{
			if (Events_HasContest(event,contest) && !Events_IsContestDone(event,contest) && Events_GetState(event) != EVENT_DONE && !(Events_GetRunningEvent() == event && Events_GetRunningContest() == contest))
			{
				list[count++] = event * CONTEST_COUNT + contest;
			}
		}
	}

	return count;
}

static Events_PickContest(playerid,const title[])
{
	new list[EVENTS_MAX * CONTEST_COUNT], count = Events_OpenContests(list);

	if (count == 0)
	{
		Gui_Notify(playerid,"Ningún concurso acepta inscripciones ahora.");
		return -1;
	}

	new epoch = Gui_BeginFlow(playerid), Float:x, Float:y, Float:width;
	Kit_Begin(playerid,KIT_LAYER_SCREEN,title);
	Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,EVENTS_PANEL_WIDTH,float(count) * KIT_ROW + 6.0 + KIT_ROW + 12.0,title,x,y,width);

	for (new i = 0;i < count;i++)
	{
		new event = list[i] / CONTEST_COUNT, contest = list[i] % CONTEST_COUNT, label[32];
		strcopy(label,g_ContestDefs[contest][E_CONTEST_DEF_NAME]);
		label[0] = toupper(label[0]);
		Kit_AddChoice(playerid,x,y + KIT_ROW * float(i),width,label,i,KIT_COLOUR_TEXT,sprintf("%d ingresado",Events_GetEntryCount(event,contest)),KIT_COLOUR_MUTED);
	}

	Kit_AddButton(playerid,x + width / 2.0 - 40.0,y + float(count) * KIT_ROW + 8.0,80.0,GUI_BUTTON_BACK,KIT_BACK);
	new pick = await Kit_Present(playerid);
	Kit_Close(playerid);

	if (!Gui_IsFlowCurrent(playerid,epoch) || pick < 0 || pick >= count)
	{
		return -1;
	}

	return list[pick];
}

static Events_PickProduce(playerid)
{
	new slots[10], count = 0;

	for (new index = 0, total = Inventory_GetCount(playerid);index < total && count < sizeof(slots);index++)
	{
		new E_ITEM_KIND:kind, param, amount;

		if (Inventory_GetSlot(playerid,index,kind,param,amount) && amount > 0 && (kind == ITEM_KIND_FOOD || kind == ITEM_KIND_MATERIAL))
		{
			slots[count++] = index;
		}
	}

	if (count == 0)
	{
		Gui_Notify(playerid,"Traiga algunos productos en su bolso para ingresar.");
		return -1;
	}

	new epoch = Gui_BeginFlow(playerid), Float:x, Float:y, Float:width;
	Kit_Begin(playerid,KIT_LAYER_SCREEN,"Tu mejor producto");
	Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,EVENTS_PANEL_WIDTH,float(count) * KIT_ROW + 6.0 + KIT_ROW + 12.0,"Tu mejor producto",x,y,width);

	for (new i = 0;i < count;i++)
	{
		new E_ITEM_KIND:kind, param, amount, name[ITEM_NAME_LEN];
		Inventory_GetSlot(playerid,slots[i],kind,param,amount);
		Item_GetName(kind,param,name);
		Kit_AddChoice(playerid,x,y + KIT_ROW * float(i),width,name,i,KIT_COLOUR_TEXT,sprintf("%d estrellas",Inventory_GetSlotStars(playerid,slots[i])),KIT_COLOUR_ACCENT);
	}

	Kit_AddButton(playerid,x + width / 2.0 - 40.0,y + float(count) * KIT_ROW + 8.0,80.0,GUI_BUTTON_BACK,KIT_BACK);
	new pick = await Kit_Present(playerid);
	Kit_Close(playerid);

	if (!Gui_IsFlowCurrent(playerid,epoch) || pick < 0 || pick >= count)
	{
		return -1;
	}

	return slots[pick];
}

stock Events_OpenSignUp(playerid)
{
	new chosen = Events_PickContest(playerid,"Regístrate");

	if (chosen == -1)
	{
		return;
	}

	new event = chosen / CONTEST_COUNT, contest = chosen % CONTEST_COUNT, index = -1, reason[64];

	if (contest == CONTEST_PRODUCE)
	{
		index = Events_PickProduce(playerid);

		if (index == -1)
		{
			return;
		}
	}

	if (Events_SignUp(playerid,event,contest,reason,sizeof(reason),index))
	{
		Gui_Notify(playerid,sprintf("El heraldo escribe su nombre para %s. Sea %s cuando se llame.",g_ContestDefs[contest][E_CONTEST_DEF_NAME],g_ContestDefs[contest][E_CONTEST_DEF_CALL]));
	}
	else
	{
		Gui_Notify(playerid,reason);
	}
}

stock Events_OpenBet(playerid)
{
	new chosen = Events_PickContest(playerid,"Hacer una apuesta");

	if (chosen == -1)
	{
		return;
	}

	new event = chosen / CONTEST_COUNT, contest = chosen % CONTEST_COUNT, count = Events_GetEntryCount(event,contest);

	if (count == 0)
	{
		Gui_Notify(playerid,"Nadie ha entrado para apostar todavía.");
		return;
	}

	new epoch = Gui_BeginFlow(playerid), Float:x, Float:y, Float:width;
	Kit_Begin(playerid,KIT_LAYER_SCREEN,"¿Sobre quién?");
	Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,EVENTS_PANEL_WIDTH,float(count) * KIT_ROW + 6.0 + KIT_ROW + 12.0,"¿Sobre quién?",x,y,width);

	for (new i = 0;i < count;i++)
	{
		new name[MAX_PLAYER_NAME];
		Events_EntryName(event,contest,i,name);
		Kit_AddChoice(playerid,x,y + KIT_ROW * float(i),width,name,i,KIT_COLOUR_TEXT);
	}

	Kit_AddButton(playerid,x + width / 2.0 - 40.0,y + float(count) * KIT_ROW + 8.0,80.0,GUI_BUTTON_BACK,KIT_BACK);
	new pick = await Kit_Present(playerid);
	Kit_Close(playerid);

	if (!Gui_IsFlowCurrent(playerid,epoch) || pick < 0 || pick >= count)
	{
		return;
	}

	new text[8], reason[64];

	if (!Groups_AskText(playerid,"La estaca","¿Cuántos pfennig?",text,sizeof(text)))
	{
		return;
	}

	if (Events_PlaceBet(playerid,event,contest,Events_EntryCharacter(event,contest,pick),strval(text),reason))
	{
		Gui_Notify(playerid,"La casa de apuestas aumenta tu apuesta.");
	}
	else
	{
		Gui_Notify(playerid,reason);
	}
}

stock Events_OpenDeclare(playerid)
{
	new contests = (1 << CONTEST_JOUST) | (1 << CONTEST_ARCHERY), hours = 1, purse = 1, fee = 1;

	for (;;)
	{
		new epoch = Gui_BeginFlow(playerid), Float:x, Float:y, Float:width, money[24], feeText[24], rows = CONTEST_PRODUCE + 4;
		Economy_Format(s_DeclarePurses[purse],money);
		Economy_Format(s_DeclareFees[fee],feeText);
		Kit_Begin(playerid,KIT_LAYER_SCREEN,"Declarar un torneo");
		Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,EVENTS_PANEL_WIDTH,float(rows) * KIT_ROW * 0.85 + 6.0 + KIT_ROW + 12.0,"Declarar un torneo",x,y,width);

		for (new contest = 0;contest < CONTEST_PRODUCE;contest++)
		{
			new label[32], bool:on = (contests & (1 << contest)) != 0;
			strcopy(label,g_ContestDefs[contest][E_CONTEST_DEF_NAME]);
			label[0] = toupper(label[0]);
			Kit_AddChoice(playerid,x,y + KIT_ROW * 0.85 * float(contest),width,label,contest,KIT_COLOUR_TEXT,on ? ("held") : ("no"),on ? KIT_COLOUR_GOOD : KIT_COLOUR_MUTED);
		}

		Kit_AddChoice(playerid,x,y + KIT_ROW * 0.85 * float(CONTEST_PRODUCE),width,"Empieza",100,KIT_COLOUR_TEXT,sprintf("en %d horas",s_DeclareHours[hours]),KIT_COLOUR_ACCENT);
		Kit_AddChoice(playerid,x,y + KIT_ROW * 0.85 * float(CONTEST_PRODUCE + 1),width,"Monedero del tesoro",101,KIT_COLOUR_TEXT,money,KIT_COLOUR_ACCENT);
		Kit_AddChoice(playerid,x,y + KIT_ROW * 0.85 * float(CONTEST_PRODUCE + 2),width,"Cuota de entrada",102,KIT_COLOUR_TEXT,feeText,KIT_COLOUR_ACCENT);
		Kit_AddChoice(playerid,x,y + KIT_ROW * 0.85 * float(CONTEST_PRODUCE + 3),width,"Proclamarlo",103,KIT_COLOUR_GOOD);
		Kit_AddButton(playerid,x + width / 2.0 - 40.0,y + float(rows) * KIT_ROW * 0.85 + 8.0,80.0,GUI_BUTTON_BACK,KIT_BACK);
		new pick = await Kit_Present(playerid);
		Kit_Close(playerid);

		if (!Gui_IsFlowCurrent(playerid,epoch) || pick == KIT_BACK || (!Realm_IsRuler(playerid) && !Realm_IsDuke(playerid)))
		{
			return;
		}

		if (pick >= 0 && pick < CONTEST_PRODUCE)
		{
			contests ^= 1 << pick;
			continue;
		}

		switch (pick)
		{
			case 100: hours = (hours + 1) % sizeof(s_DeclareHours);
			case 101: purse = (purse + 1) % sizeof(s_DeclarePurses);
			case 102: fee = (fee + 1) % sizeof(s_DeclareFees);
			case 103:
			{
				if (contests == 0)
				{
					Gui_Notify(playerid,"Elige al menos un concurso.");
					continue;
				}

				if (Events_FindKind(EVENT_TOURNAMENT) != -1)
				{
					Gui_Notify(playerid,"Ya está proclamado torneo.");
					return;
				}

				if (!Events_TakeFromCounty(s_DeclarePurses[purse]))
				{
					Gui_Notify(playerid,"El tesoro no puede pagar esa bolsa.");
					continue;
				}

				new now = gettime(), starts = now + s_DeclareHours[hours] * 3600, event = await Events_Declare(EVENT_TOURNAMENT,contests,starts,starts + 4 * 3600,Character_GetId(playerid),s_DeclarePurses[purse],s_DeclareFees[fee]), list[96], text[REALM_DECREE_TEXT];

				if (event == -1)
				{
					Events_PayCounty(s_DeclarePurses[purse]);
					Gui_Notify(playerid,"No se puede proclamar ahora.");
					return;
				}

				Events_DescribeContests(event,list);
				format(text,sizeof(text),"Un torneo en las listas" EVENTS_LISTS_WHERE ": %s.",list);
				Realm_IssueDecree(REALM_DECREE_FEAST,text,starts,starts + 4 * 3600,Character_GetId(playerid));
				Events_Announce(event);
				Gui_Notify(playerid,"Se proclama el torneo y el heraldo pasa lista en las listas.");
				return;
			}
		}
	}
}

forward Events_MenuOrder(playerid,index,data);

public Events_MenuOrder(playerid,index,data)
{
	Events_OpenOrder(playerid);
	return 1;
}

forward Events_MenuSignUp(playerid,index,data);

public Events_MenuSignUp(playerid,index,data)
{
	Events_OpenSignUp(playerid);
	return 1;
}

forward Events_MenuBet(playerid,index,data);

public Events_MenuBet(playerid,index,data)
{
	Events_OpenBet(playerid);
	return 1;
}

forward Events_MenuDeclare(playerid,index,data);

public Events_MenuDeclare(playerid,index,data)
{
	Events_OpenDeclare(playerid);
	return 1;
}

forward Events_OfferExpired(playerid,epoch);
public Events_OfferExpired(playerid,epoch)
{
    if (Gui_IsFlowCurrent(playerid,epoch) && Kit_IsOpen(playerid))
    {
        Kit_Close(playerid);
        Gui_Notify(playerid,"La oferta ha caducado. Esté atento al próximo concurso o pregúntele al anfitrión nuevamente.");
    }
    return 1;
}

forward Events_HeraldDeferred(playerid);
public Events_HeraldDeferred(playerid)
{
    if (IsPlayerConnected(playerid) && Events_GetPlayerHerald() == playerid && Events_IsAtHeraldStand(playerid))
    {
        Events_OpenHerald(playerid);
    }
    return 1;
}

stock Events_OpenHerald(playerid)
{
    yield 1;
    new epoch = Gui_BeginFlow(playerid);
    Events_SetHeraldFlow(epoch);
    for (;;)
    {
        if (Events_GetPlayerHerald() != playerid || !Events_IsAtHeraldStand(playerid))
        {
            return;
        }
        new Float:positionX, Float:positionY, Float:width;
        Kit_Begin(playerid,KIT_LAYER_SCREEN,"La posición del heraldo");
        Kit_OpenPanel(playerid,KIT_ANCHOR_BOTTOM,300.0,6.0 * KIT_ROW + 12.0,"La posición del heraldo",positionX,positionY,width);
        Kit_AddChoice(playerid,positionX,positionY,width,"Llamar a la siguiente pareja",0);
        Kit_AddChoice(playerid,positionX,positionY + KIT_ROW,width,"Detener el combate",1);
        Kit_AddChoice(playerid,positionX,positionY + KIT_ROW * 2.0,width,"Aceptar un rendimiento solicitado",2);
        Kit_AddChoice(playerid,positionX,positionY + KIT_ROW * 3.0,width,"Detener la pelea",3,KIT_COLOUR_BAD);
        Kit_AddChoice(playerid,positionX,positionY + KIT_ROW * 4.0,width,"Entrega el estrado a Hans.",4);
        Kit_AddButton(playerid,positionX + width / 2.0 - 40.0,positionY + KIT_ROW * 5.0 + 8.0,80.0,"Cerrar",KIT_BACK);
        new pick = await Kit_Present(playerid);
        if (!Gui_IsFlowCurrent(playerid,epoch))
        {
            return;
        }
        Kit_Close(playerid);
        if (pick == KIT_BACK || Events_GetPlayerHerald() != playerid || !Events_IsAtHeraldStand(playerid))
        {
            return;
        }
        if (!Events_HeraldAction(playerid,pick))
        {
            Gui_Notify(playerid,"Esa llamada no está disponible ahora. Un luchador debe exigir una rendición y el tiempo necesita una pelea continua.");
        }
        if (pick == 4)
        {
            return;
        }
    }
}

forward Events_AppointDeferred(playerid);
public Events_AppointDeferred(playerid)
{
    if (IsPlayerConnected(playerid) && Events_IsAtHeraldStand(playerid))
    {
        Events_OpenAppointment(playerid);
    }
    return 1;
}

stock Events_OpenAppointment(playerid)
{
    yield 1;
    new event = Events_FindKind(EVENT_TOURNAMENT), epoch = Gui_BeginFlow(playerid);
    if (!Events_CanAppointHerald(playerid,event))
    {
        Gui_Notify(playerid,"Sólo el anfitrión del torneo puede nombrar un heraldo. Habla con el anfitrión en el estrado.");
        return;
    }
    new players[8], count = 0, Float:positionX, Float:positionY, Float:width;
    Kit_Begin(playerid,KIT_LAYER_SCREEN,"Nombrar un heraldo");
    foreach (new targetid : Player)
    {
        if (count < sizeof(players) && !IsPlayerNPC(targetid) && Events_IsAtHeraldStand(targetid) && !Mount_IsRiding(targetid) && !Character_IsBusy(targetid))
        {
            players[count++] = targetid;
        }
    }
    Kit_OpenPanel(playerid,KIT_ANCHOR_BOTTOM,300.0,float(count + 1) * KIT_ROW + 12.0,"Nombrar un heraldo",positionX,positionY,width);
    for (new i = 0;i < count;i++)
    {
        new name[MAX_PLAYER_NAME];
        Character_GetName(players[i],name);
        Kit_AddChoice(playerid,positionX,positionY + KIT_ROW * float(i),width,name,i);
    }
    Kit_AddButton(playerid,positionX + width / 2.0 - 40.0,positionY + KIT_ROW * float(count) + 8.0,80.0,"Volver",KIT_BACK);
    new pick = await Kit_Present(playerid);
    if (!Gui_IsFlowCurrent(playerid,epoch))
    {
        return;
    }
    Kit_Close(playerid);
    if (pick < 0 || pick >= count || !Events_CanAppointHerald(playerid,event) || !Events_IsAtHeraldStand(playerid) || !Events_IsAtHeraldStand(players[pick]))
    {
        return;
    }
    if (players[pick] == playerid)
    {
        Events_AppointHerald(playerid,playerid,event);
    }
    else if (!Gui_IsBusy(players[pick]))
    {
        SetTimerEx("Events_HeraldOfferDeferred",0,false,"dddd",playerid,players[pick],event,Character_GetId(players[pick]));
        Gui_Notify(playerid,"Se ha ofrecido el nombramiento de heraldo. El jugador debe aceptar en el panel.");
    }
    else
    {
        Gui_Notify(playerid,"Ese jugador tiene un panel abierto. Pídales que lo cierren y vuelva a intentarlo.");
    }
}

forward Events_HeraldOfferDeferred(hostid,playerid,event,characterid);
public Events_HeraldOfferDeferred(hostid,playerid,event,characterid)
{
    if (IsPlayerConnected(hostid) && IsPlayerConnected(playerid) && Character_GetId(playerid) == characterid && Events_CanAppointHerald(hostid,event) && !Gui_IsBusy(playerid))
    {
        Events_OpenHeraldOffer(hostid,playerid,event,characterid);
    }
    return 1;
}

stock Events_OpenHeraldOffer(hostid,playerid,event,characterid)
{
    yield 1;
    new epoch = Gui_BeginFlow(playerid), hostCharacter = Character_GetId(hostid), offeredAt = GetTickCount();
    SetTimerEx("Events_OfferExpired",60000,false,"dd",playerid,epoch);
    new Float:positionX, Float:positionY, Float:width;
    Kit_Begin(playerid,KIT_LAYER_SCREEN,"Ser el heraldo");
    Kit_OpenPanel(playerid,KIT_ANCHOR_BOTTOM,300.0,KIT_ROW * 3.0 + 12.0,"Ser el heraldo",positionX,positionY,width);
    Kit_AddText(playerid,positionX,positionY,"El anfitrión le ofrece el puesto del heraldo.",KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
    Kit_AddChoice(playerid,positionX,positionY + KIT_ROW,width,"Aceptar la cita",1,KIT_COLOUR_GOOD);
    Kit_AddButton(playerid,positionX + width / 2.0 - 40.0,positionY + KIT_ROW * 2.0 + 8.0,80.0,"Rechazar",KIT_BACK);
    new pick = await Kit_Present(playerid);
    if (!Gui_IsFlowCurrent(playerid,epoch))
    {
        return;
    }
    Kit_Close(playerid);
    if (pick == 1 && Character_GetId(playerid) == characterid && IsPlayerConnected(hostid) && Character_GetId(hostid) == hostCharacter && GetTickCount() - offeredAt <= 60000 && Events_AppointHerald(hostid,playerid,event))
    {
        Gui_Notify(hostid,"El jugador aceptó la postura del heraldo.");
    }
}

forward Events_MenuAppoint(playerid,index,data);
public Events_MenuAppoint(playerid,index,data)
{
    #pragma unused index, data
    SetTimerEx("Events_AppointDeferred",0,false,"d",playerid);
    return 1;
}

forward Events_SparringDeferred(playerid);
public Events_SparringDeferred(playerid)
{
    if (Events_IsSparringOffered(playerid))
    {
        if (Gui_IsBusy(playerid))
        {
            SetTimerEx("Events_SparringDeferred",500,false,"d",playerid);
        }
        else
        {
            Events_OpenSparring(playerid);
        }
    }
    return 1;
}

stock Events_OpenSparring(playerid)
{
    yield 1;
    new epoch = Gui_BeginFlow(playerid), characterid = Character_GetId(playerid);
    SetTimerEx("Events_OfferExpired",60000,false,"dd",playerid,epoch);
    new Float:positionX, Float:positionY, Float:width;
    Kit_Begin(playerid,KIT_LAYER_SCREEN,"El caballero de combate");
    Kit_OpenPanel(playerid,KIT_ANCHOR_BOTTOM,320.0,KIT_ROW * 4.0 + 12.0,"El caballero de combate",positionX,positionY,width);
    Kit_AddText(playerid,positionX,positionY,"Eres el único participante. ¿Justa contra el caballero de entrenamiento?",KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
    Kit_AddText(playerid,positionX,positionY + KIT_ROW,"Sin premio. Se devuelven las apuestas. Acepte en 60 segundos.",KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
    Kit_AddChoice(playerid,positionX,positionY + KIT_ROW * 2.0,width,"Acepta la pelea de práctica",1,KIT_COLOUR_GOOD);
    Kit_AddButton(playerid,positionX + width / 2.0 - 40.0,positionY + KIT_ROW * 3.0 + 8.0,80.0,"Rechazar",KIT_BACK);
    new pick = await Kit_Present(playerid);
    if (!Gui_IsFlowCurrent(playerid,epoch))
    {
        return;
    }
    Kit_Close(playerid);
    if (Character_GetId(playerid) != characterid)
    {
        return;
    }
    if (pick == 1)
    {
        if (!Events_AcceptSparring(playerid))
        {
            Gui_Notify(playerid,"La oferta de entrenamiento ha terminado. Esté atento al próximo concurso.");
        }
    }
    else if (Events_GetRunPhase() == RUN_CALLING && Events_GetRunningContest() == CONTEST_JOUST)
    {
        Events_DeclineSparring(playerid);
    }
}

#include <pp-hooks>

hook Actors_OnMenuBuild(playerid,index)
{
	if (index == -1)
	{
		return;
	}

	if (index == Events_GetHerald())
	{
		Actors_MenuAdd(playerid,"El orden del día","Events_MenuOrder");
		Actors_MenuAdd(playerid,"Regístrate para un concurso","Events_MenuSignUp",0,KIT_COLOUR_GOOD);
		Actors_MenuAdd(playerid,"Hacer una apuesta","Events_MenuBet");
        if (Events_CanAppointHerald(playerid,Events_FindKind(EVENT_TOURNAMENT)))
        {
            Actors_MenuAdd(playerid,"Nombrar un heraldo","Events_MenuAppoint");
        }
		return;
	}

	if (index == Realm_GetSteward() && (Realm_IsRuler(playerid) || Realm_IsDuke(playerid)))
	{
		Actors_MenuAdd(playerid,"Declarar un torneo","Events_MenuDeclare",0,KIT_COLOUR_ACCENT);
	}
}
