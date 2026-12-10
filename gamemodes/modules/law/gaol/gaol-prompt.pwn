enum
{
	GAOL_PROMPT_NONE,
	GAOL_PROMPT_DOOR,
	GAOL_PROMPT_EXIT,
	GAOL_PROMPT_WORK,
	GAOL_PROMPT_MEND,
	GAOL_PROMPT_CELL,
}

static s_GaolPromptKind[MAX_PLAYERS];
static s_GaolPromptTarget[MAX_PLAYERS];
static s_GaolPromptInfobox[MAX_PLAYERS];

static Gaol_ClearPrompt(playerid)
{
	if (s_GaolPromptInfobox[playerid] != 0)
	{
		Infobox_Hide(playerid,s_GaolPromptInfobox[playerid]);
	}

	s_GaolPromptKind[playerid] = GAOL_PROMPT_NONE;
	s_GaolPromptTarget[playerid] = -1;
	s_GaolPromptInfobox[playerid] = 0;
}

stock Gaol_UpdatePrompt(playerid)
{
	if (!Session_IsPlaying(playerid) || Gui_IsBusy(playerid) || Law_IsBound(playerid) || Pillory_IsLocked(playerid) || GetPlayerState(playerid) != PLAYER_STATE_ONFOOT)
	{
		Gaol_ClearPrompt(playerid);
		return;
	}

	new kind = GAOL_PROMPT_NONE, target = -1, text[128];

	if (Gaol_IsLocked(playerid))
	{
		if ((target = Gaol_IsAtGrate(playerid)) != -1)
		{
			kind = GAOL_PROMPT_WORK;
			format(text,sizeof(text),"La rejilla está %d%% suelta.~n~Presiona ~y~Y~w~ para trabajar en ella. Un guardia cercano te escuchará.",Gaol_GetProgress(target));
		}
	}
	else if (Gaol_IsAtDoor(playerid))
	{
		kind = GAOL_PROMPT_DOOR;
		strcopy(text,"Pulsa ~y~Y~w~ para bajar a la cárcel.");
	}
	else if (Gaol_IsAtExit(playerid))
	{
		kind = GAOL_PROMPT_EXIT;
		strcopy(text,"Presione ~y~Y~w~ para subir los escalones.");
	}
	else if (Law_IsGuard(playerid) && (target = Gaol_IsAtCellDoor(playerid)) != -1)
	{
		kind = GAOL_PROMPT_CELL;
		strcopy(text,Gaol_IsCellOpen(target) ? ("La puerta de la celda permanece abierta.~n~Presiona ~y~Y~w~ para cerrarla nuevamente.") : ("La puerta de la celda está cerrada.~n~Presiona ~y~Y~w~ para desbloquearla. Se vuelve a bloquear cuando te alejas."));
	}
	else if (Law_IsGuard(playerid) && (target = Gaol_IsAtGrate(playerid)) != -1 && Gaol_GetProgress(target) > 0)
	{
		kind = GAOL_PROMPT_MEND;
		format(text,sizeof(text),"Alguien ha aflojado esta rejilla %d%%.~n~Presione ~y~Y~w~ para apretarla.",Gaol_GetProgress(target));
	}

	if (kind == GAOL_PROMPT_NONE)
	{
		Gaol_ClearPrompt(playerid);
		return;
	}

	if (kind == GAOL_PROMPT_CELL && Gaol_IsCellOpen(target))
	{
		target += GAOL_CELLS;
	}

	if (kind == s_GaolPromptKind[playerid] && target == s_GaolPromptTarget[playerid] && Infobox_IsShown(playerid,s_GaolPromptInfobox[playerid]))
	{
		return;
	}

	s_GaolPromptKind[playerid] = kind;
	s_GaolPromptTarget[playerid] = target;
	s_GaolPromptInfobox[playerid] = Infobox_ShowPrompt(playerid,s_GaolPromptInfobox[playerid],"La cárcel",text,2);
}

Timer_Declare(Gaol_PromptTick)
{
	foreach (new playerid : Player)
	{
		if (!IsPlayerNPC(playerid))
		{
			Gaol_UpdatePrompt(playerid);
		}
	}

	return 1;
}

Timer_Declare(Gaol_Tick)
{
	Gaol_HoldTick();
	return 1;
}

forward bool:Gaol_PromptContext(playerid);

public bool:Gaol_PromptContext(playerid)
{
	return s_GaolPromptKind[playerid] != GAOL_PROMPT_NONE;
}

#include <pp-hooks>

hook OnPlayerConnect(playerid)
{
	s_GaolPromptKind[playerid] = GAOL_PROMPT_NONE;
	s_GaolPromptTarget[playerid] = -1;
	s_GaolPromptInfobox[playerid] = 0;
}

hook OnPlayerKeyStateChange(playerid,KEY:newkeys,KEY:oldkeys)
{
	if (!(newkeys & KEY_YES) || (oldkeys & KEY_YES) || s_GaolPromptKind[playerid] == GAOL_PROMPT_NONE || Infobox_IsPromptBlocked(playerid,s_GaolPromptInfobox[playerid]) || Keys_IsBusy(playerid,KEY_YES,KEYS_PRIO_MENU))
	{
		return;
	}

	new kind = s_GaolPromptKind[playerid], target = s_GaolPromptTarget[playerid];
	Gaol_ClearPrompt(playerid);

	switch (kind)
	{
		case GAOL_PROMPT_DOOR: Gaol_Enter(playerid);
		case GAOL_PROMPT_EXIT: Gaol_Leave(playerid);
		case GAOL_PROMPT_WORK: Gaol_StartWork(playerid);
		case GAOL_PROMPT_CELL:
		{
			new cell = target % GAOL_CELLS;

			if (!Gaol_IsCellOpen(cell))
			{
				Gaol_OpenCell(cell,playerid);
				Chat_Speak(playerid,CHAT_ME,"gira la llave y abre la puerta de la celda.");
			}
			else if (Gaol_ShutCell(cell))
			{
				Chat_Speak(playerid,CHAT_ME,"cierra la puerta de la celda y la echa el cerrojo.");
			}
			else
			{
				Gui_Notify(playerid,"Todavía hay alguien en la celda o en la puerta. La puerta no se les cerrará.");
			}
		}
		case GAOL_PROMPT_MEND:
		{
			Gaol_SetProgress(target,0);
			Chat_Speak(playerid,CHAT_ME,"vuelve a calzar la rejilla.");
		}
	}
}
