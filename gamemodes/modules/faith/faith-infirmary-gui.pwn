#define INFIRMARY_GUI_WIDTH (260.0)
#define INFIRMARY_GUI_CHARS (52)
#define INFIRMARY_GUI_TEXT_LEN (320)

static const s_InfirmaryGuiLabels[INFIRMARY_TEND_COUNT][40] = {
	"Examinar",
	"Dar un remedio",
	"Coser una herida",
	"Colocar un hueso",
	"Lanza una herida supurante",
	"Dar los últimos ritos"
};

stock InfirmaryGui_Explain(action,status,dest[],size = sizeof(dest))
{
	switch (status)
	{
		case INFIRMARY_CANON:
		{
			strcopy(dest,"La Iglesia prohíbe a sus monjes y clérigos cortar o quemar. Un hermano o hermana laico hace este trabajo.",size);
		}
		case INFIRMARY_NOT_ALLOWED:
		{
			if (action == INFIRMARY_TEND_RITES)
			{
				strcopy(dest,"Sólo un sacerdote da la extremaunción.",size);
			}
			else if (action == INFIRMARY_TEND_EXAMINE || action == INFIRMARY_TEND_REMEDY)
			{
				strcopy(dest,"Sólo un hermano o hermana de la Iglesia examina a los enfermos y les da remedios.",size);
			}
			else
			{
				strcopy(dest,"Sólo un hermano o hermana laico de la Iglesia hace el trabajo de corte.",size);
			}
		}
		case INFIRMARY_NO_NEED:
		{
			switch (action)
			{
				case INFIRMARY_TEND_REMEDY:
				{
					strcopy(dest,"Hoy en día no queda ninguna enfermedad con nombre que tratar. Examínelos primero. Cada enfermedad requiere un remedio al día.",size);
				}
				case INFIRMARY_TEND_STITCH:
				{
					strcopy(dest,"No tienen ninguna herida abierta que coser.",size);
				}
				case INFIRMARY_TEND_SET:
				{
					strcopy(dest,"No tienen ningún hueso roto que arreglar.",size);
				}
				case INFIRMARY_TEND_LANCE:
				{
					strcopy(dest,"No tienen ninguna herida supurante para lanzar.",size);
				}
				default:
				{
					strcopy(dest,"No están lo suficientemente cerca de la muerte como para necesitar los últimos ritos.",size);
				}
			}
		}
		case INFIRMARY_NO_TOOL:
		{
			strcopy(dest,action == INFIRMARY_TEND_STITCH ? ("Necesitas una aguja en tu bolso.") : ("Necesitas una lanceta en tu bolso."),size);
		}
		case INFIRMARY_NO_SUPPLY:
		{
			switch (action)
			{
				case INFIRMARY_TEND_REMEDY:
				{
					strcopy(dest,"Necesitas un remedio en tu bolso: una cataplasma, un ungüento, una tintura o un remedio poco común.",size);
				}
				case INFIRMARY_TEND_STITCH:
				{
					strcopy(dest,"Necesitas un carrete de hilo en tu bolso.",size);
				}
				case INFIRMARY_TEND_SET:
				{
					strcopy(dest,"Necesitas una férula en tu bolso.",size);
				}
				default:
				{
					strcopy(dest,"Necesita agua o bebida fuerte en su bolso para lavar la herida.",size);
				}
			}
		}
		case INFIRMARY_TOO_FAR:
		{
			strcopy(dest,"Están demasiado lejos o han salido de la enfermería.",size);
		}
		case INFIRMARY_BUSY:
		{
			strcopy(dest,"El sacerdote no puede venir mientras se esté realizando la misa u otro rito.",size);
		}
		default:
		{
			dest[0] = EOS;
		}
	}
}

static InfirmaryGui_Summary(healerid,patientid,dest[],size = sizeof(dest))
{
	new line[160], wounds = Wounds_Count(patientid), named[96], unnamed = 0;

	if (wounds == 0)
	{
		strcopy(line,"Sin heridas.");
	}
	else
	{
		format(line,sizeof(line),"~y~%d~w~ %s%s.",wounds,wounds == 1 ? ("wound") : ("wounds"),Wounds_IsBleeding(patientid) ? (", ~r~sangrado~w~") : (""));
	}

	for (new i = 0;i < Ailment_GetCount(patientid);i++)
	{
		new ailment = Ailment_GetAt(patientid,i), name[AILMENT_NAME_LEN];

		if (!Ailment_IsDiagnosed(patientid,ailment))
		{
			unnamed++;
			continue;
		}

		Ailment_GetName(ailment,name);
		format(named,sizeof(named),"%s%s~y~%s~w~",named,named[0] != EOS ? (", ") : (""),name);
	}

	if (named[0] != EOS)
	{
		format(line,sizeof(line),"%s Enfermedad: %s.",line,named);
	}

	if (unnamed > 0)
	{
		format(line,sizeof(line),"%s %s ~r~aún no nombrado~w~. Examínelos para descubrir qué es.",line,named[0] != EOS ? ("Algo más es") : ("Algo les aqueja,"));
	}
	else if (named[0] == EOS)
	{
		strcat(line,"Ninguna enfermedad.");
	}

	#pragma unused healerid
	Util_WrapText(line,dest,size,INFIRMARY_GUI_CHARS,"~n~");
}

static InfirmaryGui_Tend(playerid,patientid)
{
	yield 1;

	for (;;)
	{
		if (!Session_IsPlaying(playerid) || !IsPlayerConnected(patientid) || Infirmary_Check(playerid,patientid,INFIRMARY_TEND_EXAMINE) == INFIRMARY_TOO_FAR)
		{
			return;
		}

		new epoch = Gui_BeginFlow(playerid), name[NAMETAG_LEN], title[40], text[INFIRMARY_GUI_TEXT_LEN], reason[24], Float:x, Float:y, Float:width;
		Nametag_GetKnownName(playerid,patientid,name);
		format(title,sizeof(title),"Atender %s",name);
		InfirmaryGui_Summary(playerid,patientid,text);

		new Float:textHeight = Gui_TextHeight(text,INFIRMARY_GUI_WIDTH);
		Kit_Begin(playerid,KIT_LAYER_SCREEN,title);
		Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,INFIRMARY_GUI_WIDTH,textHeight + 4.0 + float(INFIRMARY_TEND_COUNT) * KIT_ROW + 6.0 + KIT_ROW + 12.0,title,x,y,width);
		Kit_AddText(playerid,x,y,text,KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);

		for (new action = 0;action < INFIRMARY_TEND_COUNT;action++)
		{
			new status = Infirmary_Check(playerid,patientid,action);
			Infirmary_Reason(action,status,reason);

			if (status == INFIRMARY_OK)
			{
				strcopy(reason,"Listo");
			}

			Kit_AddChoice(playerid,x,y + textHeight + 4.0 + float(action) * KIT_ROW,width,s_InfirmaryGuiLabels[action],action,status == INFIRMARY_OK ? KIT_COLOUR_TEXT : KIT_COLOUR_MUTED,reason,status == INFIRMARY_OK ? KIT_COLOUR_GOOD : KIT_COLOUR_MUTED,0.42);
		}

		Kit_AddButton(playerid,x + width / 2.0 - 40.0,y + textHeight + 4.0 + float(INFIRMARY_TEND_COUNT) * KIT_ROW + 8.0,80.0,GUI_BUTTON_BACK,KIT_BACK);

		new pick = await Kit_Present(playerid);
		Kit_Close(playerid);

		if (!Gui_IsFlowCurrent(playerid,epoch) || pick < 0 || pick >= INFIRMARY_TEND_COUNT)
		{
			return;
		}

		new status = Infirmary_Tend(playerid,patientid,pick);

		if (status != INFIRMARY_OK)
		{
			new explain[144];
			InfirmaryGui_Explain(pick,status,explain);
			Gui_Notify(playerid,explain);
		}

		if (pick == INFIRMARY_TEND_RITES && status == INFIRMARY_OK)
		{
			return;
		}
	}
}

forward InfirmaryGui_TendDeferred(playerid,patientid,token);

public InfirmaryGui_TendDeferred(playerid,patientid,token)
{
	if (IsPlayerConnected(playerid) && Account_GetToken(playerid) == token && Session_IsPlaying(playerid) && !Gui_IsBusy(playerid))
	{
		InfirmaryGui_Tend(playerid,patientid);
	}

	return 1;
}
