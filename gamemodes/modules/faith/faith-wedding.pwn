#define FAITH_BANNS_READINGS (3)
#define FAITH_BANNS_MAX (3)
#define FAITH_BANNS_LINES (4)
#define FAITH_ALTAR_RANGE (3.0)
#define FAITH_WEDDING_MASS_GAP (180)
#define FAITH_WEDDING_NAME_LEN (CHARACTER_NAME_MAX * 2 + 2)

enum E_FAITH_BANNS
{
	E_FAITH_BANNS_CHARACTER,
	E_FAITH_BANNS_NAME[FAITH_WEDDING_NAME_LEN],
	E_FAITH_BANNS_SPOUSE[FAMILY_NAME_LEN],
	E_FAITH_BANNS_READ,
}

enum E_FAITH_ASKED
{
	bool:E_FAITH_ASKED_LOADED,
	bool:E_FAITH_ASKED_PENDING,
	E_FAITH_ASKED_SPOUSE[FAMILY_NAME_LEN],
	E_FAITH_ASKED_AGE,
	E_FAITH_ASKED_READ,
}

static s_FaithBanns[FAITH_BANNS_MAX][E_FAITH_BANNS];
static s_FaithBannsCount;
static s_FaithAsked[MAX_PLAYERS][E_FAITH_ASKED];

stock bool:Faith_IsBannsLoaded(playerid)
{
	return Util_IsValidPlayer(playerid) && s_FaithAsked[playerid][E_FAITH_ASKED_LOADED];
}

stock bool:Faith_HasBanns(playerid)
{
	return Util_IsValidPlayer(playerid) && s_FaithAsked[playerid][E_FAITH_ASKED_PENDING];
}

stock Faith_GetBannsReads(playerid)
{
	return Faith_HasBanns(playerid) ? s_FaithAsked[playerid][E_FAITH_ASKED_READ] : 0;
}

stock bool:Faith_AreBannsRead(playerid)
{
	return Faith_HasBanns(playerid) && s_FaithAsked[playerid][E_FAITH_ASKED_READ] >= FAITH_BANNS_READINGS;
}

stock bool:Faith_AskBanns(playerid,const spouse[],age)
{
	if (!Session_IsPlaying(playerid) || !s_FaithAsked[playerid][E_FAITH_ASKED_LOADED] || s_FaithAsked[playerid][E_FAITH_ASKED_PENDING] || !Family_IsLoaded(playerid) || Family_HasSpouse(playerid) || !Character_ValidateName(spouse))
	{
		return false;
	}

	s_FaithAsked[playerid][E_FAITH_ASKED_PENDING] = true;
	strcopy(s_FaithAsked[playerid][E_FAITH_ASKED_SPOUSE],spouse,FAMILY_NAME_LEN);
	s_FaithAsked[playerid][E_FAITH_ASKED_AGE] = clamp(age,16,60);
	s_FaithAsked[playerid][E_FAITH_ASKED_READ] = 0;
	mysql_tquery_s(g_Mysql,str_format("REPLACE INTO character_banns (character_id, spouse_name, spouse_age, church, asked_day, read_count) VALUES (%d, '%e', %d, 0, %d, 0)",Character_GetId(playerid),spouse,s_FaithAsked[playerid][E_FAITH_ASKED_AGE],Family_Today()));

	new full[FAITH_WEDDING_NAME_LEN];
	Character_GetName(playerid,full);
	Crier_Announce(CRIER_KIND_FAITH,"Prohibiciones de matrimonio",sprintf("%s y %s quieren casarse en la iglesia del monasterio. Sus amonestaciones se leen en las tres misas siguientes. Si alguno conoce causa o justo impedimento por el cual estos dos no deben unirse, que lo declare.",full,spouse));
	return true;
}

stock Faith_WithdrawBanns(playerid)
{
	if (!Faith_HasBanns(playerid))
	{
		return;
	}

	s_FaithAsked[playerid][E_FAITH_ASKED_PENDING] = false;
	s_FaithAsked[playerid][E_FAITH_ASKED_READ] = 0;
	mysql_tquery_s(g_Mysql,str_format("DELETE FROM character_banns WHERE character_id = %d",Character_GetId(playerid)));
}

stock Faith_LoadBannsState(playerid)
{
	yield 1;

	new token = Account_GetToken(playerid), characterid = Character_GetId(playerid);
	await mysql_aquery_s(g_Mysql,str_format("SELECT spouse_name, spouse_age, read_count FROM character_banns WHERE character_id = %d",characterid));

	if (!IsPlayerConnected(playerid) || Account_GetToken(playerid) != token || Character_GetId(playerid) != characterid)
	{
		return;
	}

	s_FaithAsked[playerid][E_FAITH_ASKED_PENDING] = cache_num_rows() > 0;

	if (s_FaithAsked[playerid][E_FAITH_ASKED_PENDING])
	{
		cache_get_value_name(0,"spouse_name",s_FaithAsked[playerid][E_FAITH_ASKED_SPOUSE],FAMILY_NAME_LEN);
		cache_get_value_name_int(0,"spouse_age",s_FaithAsked[playerid][E_FAITH_ASKED_AGE]);
		cache_get_value_name_int(0,"read_count",s_FaithAsked[playerid][E_FAITH_ASKED_READ]);
	}

	s_FaithAsked[playerid][E_FAITH_ASKED_LOADED] = true;
}

stock Faith_LoadBanns(church)
{
	yield 1;

	s_FaithBannsCount = 0;
	await mysql_aquery_s(g_Mysql,str_format("SELECT b.character_id, b.spouse_name, b.read_count, c.name, c.surname FROM character_banns b JOIN characters c ON c.id = b.character_id WHERE b.church = %d AND b.read_count < %d AND c.alive = 1 ORDER BY b.asked_day, b.character_id LIMIT %d",church,FAITH_BANNS_READINGS,FAITH_BANNS_MAX));

	new rows = min(cache_num_rows(),FAITH_BANNS_MAX);

	for (new r = 0;r < rows;r++)
	{
		new name[CHARACTER_NAME_MAX + 1], surname[CHARACTER_NAME_MAX + 1];
		cache_get_value_name_int(r,"character_id",s_FaithBanns[r][E_FAITH_BANNS_CHARACTER]);
		cache_get_value_name(r,"spouse_name",s_FaithBanns[r][E_FAITH_BANNS_SPOUSE],FAMILY_NAME_LEN);
		cache_get_value_name_int(r,"read_count",s_FaithBanns[r][E_FAITH_BANNS_READ]);
		cache_get_value_name(r,"name",name);
		cache_get_value_name(r,"surname",surname);
		format(s_FaithBanns[r][E_FAITH_BANNS_NAME],FAITH_WEDDING_NAME_LEN,"%s %s",name,surname);
	}

	s_FaithBannsCount = rows;
}

stock Faith_CountBanns()
{
	return s_FaithBannsCount;
}

static Faith_MarkBannsRead(index)
{
	new characterid = s_FaithBanns[index][E_FAITH_BANNS_CHARACTER];
	mysql_tquery_s(g_Mysql,str_format("UPDATE character_banns SET read_count = read_count + 1 WHERE character_id = %d",characterid));

	foreach (new playerid : Player)
	{
		if (Character_GetId(playerid) == characterid && s_FaithAsked[playerid][E_FAITH_ASKED_PENDING])
		{
			s_FaithAsked[playerid][E_FAITH_ASKED_READ]++;

			if (s_FaithAsked[playerid][E_FAITH_ASKED_READ] >= FAITH_BANNS_READINGS)
			{
				Gui_Notify(playerid,sprintf("Tus amonestaciones con %s han sido leídas tres veces y nadie habló en contra del matrimonio. Ir al altar para casarse.",s_FaithAsked[playerid][E_FAITH_ASKED_SPOUSE]));
			}
			else
			{
				Gui_Notify(playerid,sprintf("Tus amonestaciones con %s fueron leídas en misa, %d de %d veces.",s_FaithAsked[playerid][E_FAITH_ASKED_SPOUSE],s_FaithAsked[playerid][E_FAITH_ASKED_READ],FAITH_BANNS_READINGS));
			}
		}
	}
}

stock Faith_GetBannsLine(line,dest[],size = sizeof(dest))
{
	new index = line / FAITH_BANNS_LINES, part = line % FAITH_BANNS_LINES;
	dest[0] = EOS;

	if (index >= s_FaithBannsCount)
	{
		return 0;
	}

	switch (part)
	{
		case 0: format(dest,size,"Publico las amonestaciones de matrimonio entre %s y %s, ambos de esta parroquia.",s_FaithBanns[index][E_FAITH_BANNS_NAME],s_FaithBanns[index][E_FAITH_BANNS_SPOUSE]);
		case 1: strcopy(dest,"Si alguno de ustedes sabe causa o simplemente impedimento por el cual estas dos personas",size);
		case 2: strcopy(dest,"no deben unirse en santo matrimonio, os corresponde declararlo.",size);
		default:
		{
			new read = s_FaithBanns[index][E_FAITH_BANNS_READ];
			format(dest,size,"Este es el %s momento de preguntar.",read == 0 ? ("primer") : (read == 1 ? ("segundo") : ("tercer")));
			Faith_MarkBannsRead(index);
		}
	}

	return 1;
}

stock bool:Faith_CanUseAltar(playerid)
{
    if (!Session_IsPlaying(playerid) || Faith_IsPraying(playerid) || Gui_IsBusy(playerid) || Work_IsWorking(playerid) || Combat_IsInMode(playerid) || Mount_IsRiding(playerid) || Wounds_IsDown(playerid) || GetPlayerState(playerid) != PLAYER_STATE_ONFOOT || Faith_IsServiceRunning() || Faith_IsRiteRunning() || !IsValidActor(Faith_GetIdlePriestActor()))
    {
        return false;
    }

	new Float:x, Float:y, Float:z, Float:a;
	Faith_GetPriestSpot(0,x,y,z,a);
    return GetPlayerVirtualWorld(playerid) == 0 && GetPlayerInterior(playerid) == 0 && IsPlayerInRangeOfPoint(playerid,FAITH_ALTAR_RANGE,x,y,z);
}

static Faith_WeddingLines(playerid)
{
	new me[CHARACTER_NAME_MAX + 1], full[FAITH_WEDDING_NAME_LEN], spouse[FAMILY_NAME_LEN], groom[FAMILY_NAME_LEN], bride[FAMILY_NAME_LEN], line[FAITH_RITE_TEXT_LEN], bool:isGroom = Character_GetSex(playerid) == 0, groomSays = isGroom ? FAITH_SAY_PLAYER : FAITH_SAY_OTHER, brideSays = isGroom ? FAITH_SAY_OTHER : FAITH_SAY_PLAYER;
	Faith_GivenName(playerid,me);
	Character_GetName(playerid,full);
	strcopy(spouse,s_FaithAsked[playerid][E_FAITH_ASKED_SPOUSE]);
	strcopy(groom,isGroom ? me : spouse);
	strcopy(bride,isGroom ? spouse : me);

	format(line,sizeof(line),"baja al escalón del altar para unir a %s y %s en matrimonio.",full,spouse);
	Faith_RiteAdd(FAITH_SAY_PRIEST_ME,line);
	format(line,sizeof(line),"%s, ¿quieres a esta mujer como tu esposa casada, y para amarla y honrarla,",groom);
	Faith_RiteAdd(FAITH_SAY_PRIEST,line);
	Faith_RiteAdd(FAITH_SAY_PRIEST,"guardarla y servirla en la salud y en la enfermedad, y abandonar a todos los demás por ella, y unirte solo a ella hasta el fin de tus días?");
	Faith_RiteAdd(groomSays,"Lo haré.","",isGroom ? ("El sacerdote le pregunta si la tendrá. Presione ~y~Y~w~ para responder: ~y~Lo haré~w~.") : (""));
	format(line,sizeof(line),"%s, ¿quieres tener a este hombre como tu marido, para obedecerlo y servirlo?",bride);
	Faith_RiteAdd(FAITH_SAY_PRIEST,line);
	Faith_RiteAdd(FAITH_SAY_PRIEST,"amarlo, honrarlo y guardarlo en la salud y en la enfermedad, y abandonar a todos los demás por él, y unirte solo a él hasta el fin de tus días?");
	Faith_RiteAdd(brideSays,"Lo haré.","",isGroom ? ("") : ("El sacerdote le pregunta si lo aceptará. Presione ~y~Y~w~ para responder: ~y~Lo haré~w~."));
	Faith_RiteAdd(FAITH_SAY_PRIEST_ME,"une sus manos derechas.");

	for (new part = 0;part < 2;part++)
	{
		new says = part == 0 ? groomSays : brideSays, bool:isMine = says == FAITH_SAY_PLAYER;
		format(line,sizeof(line),"Yo, %s, te llevo %s a mi casado %s, para tenerlo y conservarlo desde este día en adelante,",part == 0 ? groom : bride,part == 0 ? bride : groom,part == 0 ? ("esposa") : ("marido"));
		Faith_RiteAdd(says,line,"",isMine ? ("De la mano, presiona ~y~Y~w~ para pronunciar tus votos.") : (""));
		Faith_RiteAdd(says,"para bien o para mal, para rico o para pobre, en la enfermedad y en la salud,");
		Faith_RiteAdd(says,"hasta que la muerte nos parta, si la santa Iglesia nos ordena; y a ello te prometo.");
	}

	format(line,sizeof(line),"bendice el anillo y se lo entrega a %s.",groom);
	Faith_RiteAdd(FAITH_SAY_PRIEST_ME,line);
	Faith_RiteAdd(groomSays,"Con este anillo te desposo, y este oro y plata te doy,","",isGroom ? ("Presiona ~y~Y~w~ para que suene con las palabras antiguas.") : (""));
	Faith_RiteAdd(groomSays,"y con mi cuerpo te adoro, y con todos mis bienes mundanos te doto.");
	format(line,sizeof(line),"mira a %s colocar el anillo en la mano de %s.",groom,bride);
	Faith_RiteAdd(FAITH_SAY_PRIEST_ME,line);
	Faith_RiteAdd(FAITH_SAY_PRIEST,"Ego conjungo vos in matrimonium, in nomine Patris, et Filii, et Spiritus Sancti. Amén.","Los uno a ustedes en matrimonio, en el nombre del Padre, del Hijo y del Espíritu Santo. Amén.");
	Faith_RiteAdd(FAITH_SAY_PRIEST,"A los que Dios ha unido, que ningún hombre los separe.");
	Faith_RiteAdd(FAITH_SAY_PRIEST_ME,"levanta la mano sobre la pareja en bendición.");
}

stock bool:Faith_StartWedding(playerid,lineMs = FAITH_RITE_LINE_MS)
{
	if (!Faith_AreBannsRead(playerid) || !Family_IsLoaded(playerid) || Family_HasSpouse(playerid))
	{
		return false;
	}

	new church = 0, Float:x, Float:y, Float:z, Float:a;
	Faith_GetPriestSpot(church,x,y,z,a);

	if (!Faith_RiteBegin(FAITH_RITE_WEDDING,playerid,church,x,y,z,a,"Tu boda",true,lineMs))
	{
		return false;
	}

	new Float:dx = floatsin(-a,degrees), Float:dy = floatcos(-a,degrees), Float:px = x + dx * 1.3, Float:py = y + dy * 1.3, Float:sideX = -dy * 0.5, Float:sideY = dx * 0.5, spouseSex = Character_GetSex(playerid) == 1 ? 0 : 1;
	SetPlayerPos(playerid,px + sideX,py + sideY,z);
	SetPlayerFacingAngle(playerid,a + 180.0);
	Faith_RiteOther(Skins_GetStarter(spouseSex,random(max(Skins_CountStarter(spouseSex),1))),px - sideX,py - sideY,z,a + 180.0,s_FaithAsked[playerid][E_FAITH_ASKED_SPOUSE]);
	Faith_WeddingLines(playerid);
	Faith_RiteStart();
	return true;
}

stock Faith_OnWeddingDone(playerid,church,const priest[])
{
	if (!IsPlayerConnected(playerid))
	{
		return;
	}

	new spouse[FAMILY_NAME_LEN], full[FAITH_WEDDING_NAME_LEN];
	strcopy(spouse,s_FaithAsked[playerid][E_FAITH_ASKED_SPOUSE]);
	Character_GetName(playerid,full);
	s_FaithAsked[playerid][E_FAITH_ASKED_PENDING] = false;
	s_FaithAsked[playerid][E_FAITH_ASKED_READ] = 0;
	mysql_tquery_s(g_Mysql,str_format("DELETE FROM character_banns WHERE character_id = %d",Character_GetId(playerid)));
	Family_GrantSpouse(playerid,spouse,s_FaithAsked[playerid][E_FAITH_ASKED_AGE]);

	foreach (new i : Player)
	{
		if (i != playerid && Faith_IsInChurch(i,church))
		{
			Gui_Notify(i,sprintf("%s y %s están casados.",full,spouse));
		}
	}

	Log_Info("faith","%s casarse %s en el altar (%s)",full,spouse,priest);
	Crier_Announce(CRIER_KIND_FAITH,"Una boda en la iglesia del monasterio.",sprintf("%s y %s fueron unidos en matrimonio ante Dios por %s. Que su casa sea bendecida con niños.",full,spouse,priest));
	pawn_call_public("Faith_OnWedding","ds",playerid,spouse);
}

forward Faith_OnWedding(playerid,const spouse[]);

public Faith_OnWedding(playerid,const spouse[])
{
	return 1;
}

static FaithWedding_AskName(playerid,token,dest[],size = sizeof(dest))
{
	new response[DIALOG_RESPONSE], body[320], error[128];
	error[0] = EOS;
	dest[0] = EOS;

	for (;;)
	{
		format(body,sizeof(body),GUI_TEXT "¿Con quién deseas casarte? El sacerdote escribe su nombre de pila en las amonestaciones.\n\n" GUI_MUTED "Sólo letras, la primera en mayúscula. El partido es %s de una familia del pueblo.",Character_GetSex(playerid) == 1 ? ("un hijo") : ("una hija"));

		if (error[0] != EOS)
		{
			format(body,sizeof(body),"%s\n\n" GUI_BAD "%s",body,error);
		}

		await_arr(response) ShowAsyncDialog(playerid,DIALOG_STYLE_INPUT,"Las prohibiciones",body,GUI_BUTTON_OKAY,GUI_BUTTON_BACK);

		if (!IsPlayerConnected(playerid) || Account_GetToken(playerid) != token || !response[DIALOG_RESPONSE_RESPONSE])
		{
			return;
		}

		if (!Character_ValidateName(response[DIALOG_RESPONSE_INPUTTEXT]))
		{
			format(error,sizeof(error),"Ese no es un nombre que un sacerdote escribiría. Utilice letras %d a %d y comience con mayúscula.",CHARACTER_NAME_MIN,CHARACTER_NAME_MAX);
			continue;
		}

		strcopy(dest,response[DIALOG_RESPONSE_INPUTTEXT],size);
		return;
	}
}

static FaithWedding_AskAge(playerid)
{
	static const ages[] = {18, 20, 22, 25, 30, 35, 40};
	new Float:x, Float:y, Float:width, label[16];
	Kit_Begin(playerid,KIT_LAYER_SCREEN,"Su edad");
	Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,200.0,float(sizeof(ages)) * KIT_ROW + 6.0 + KIT_ROW + 12.0,"Su edad",x,y,width);

	for (new i = 0;i < sizeof(ages);i++)
	{
		format(label,sizeof(label),"%d años",ages[i]);
		Kit_AddChoice(playerid,x,y + float(i) * KIT_ROW,width,label,i,KIT_COLOUR_TEXT);
	}

	Kit_AddButton(playerid,x + width / 2.0 - 40.0,y + float(sizeof(ages)) * KIT_ROW + 8.0,80.0,GUI_BUTTON_BACK,KIT_BACK);

	new pick = await Kit_Present(playerid);
	Kit_Close(playerid);
	return pick >= 0 && pick < sizeof(ages) ? ages[pick] : 0;
}

static bool:FaithWedding_Choice(playerid,const title[],const text[],const button[])
{
	new Float:x, Float:y, Float:contentWidth, Float:textHeight = Gui_TextHeight(text,300.0);
	Kit_Begin(playerid,KIT_LAYER_SCREEN,title);
	Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,300.0,textHeight + KIT_ROW + 10.0,title,x,y,contentWidth);
	Kit_AddText(playerid,x,y,text,KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,contentWidth);
	Kit_AddButton(playerid,x,y + textHeight + 8.0,contentWidth * 0.45,button,1,KIT_COLOUR_ACCENT);
	Kit_AddButton(playerid,x + contentWidth * 0.55,y + textHeight + 8.0,contentWidth * 0.45,GUI_BUTTON_BACK,KIT_BACK);

	new pick = await Kit_Present(playerid);
	Kit_Close(playerid);
	return pick == 1;
}

stock FaithWedding_OpenAltar(playerid)
{
    new token = Account_GetToken(playerid);
	yield 1;

    if (!IsPlayerConnected(playerid) || Account_GetToken(playerid) != token)
    {
        return;
    }
    if (!Faith_CanUseAltar(playerid))
    {
        return;
    }

	new text[400], wrapped[480], spouse[FAMILY_NAME_LEN];

	if (Family_HasSpouse(playerid))
	{
		Family_GetSpouseName(playerid,spouse);
		format(text,sizeof(text),"Ya estás casado con ~y~%s~w~. La Iglesia te casa una vez, hasta que la muerte te marcha.",spouse);
		Util_WrapText(text,wrapped,sizeof(wrapped),60,"~n~");
		Gui_ShowMessage(playerid,"Matrimonio",wrapped,GUI_BUTTON_BACK,300.0);
		return;
	}

	if (!Faith_HasBanns(playerid))
	{
		Util_WrapText("El sacerdote casa a las parejas de la parroquia aquí en el altar.~n~~n~Primero lee vuestras ~y~prohibiciones~w~ en tres misas, para que cualquiera que sepa una razón por la que no podéis casaros pueda decirlo. Una vez que los lean, regresen aquí para casarse.",wrapped,sizeof(wrapped),60,"~n~");

		if (!FaithWedding_Choice(playerid,"Matrimonio",wrapped,"Pedir prohibiciones") || !IsPlayerConnected(playerid) || Account_GetToken(playerid) != token)
		{
			return;
		}

		FaithWedding_AskName(playerid,token,spouse);

		if (spouse[0] == EOS || !IsPlayerConnected(playerid) || Account_GetToken(playerid) != token)
		{
			return;
		}

		new age = FaithWedding_AskAge(playerid);

		if (age <= 0 || !IsPlayerConnected(playerid) || Account_GetToken(playerid) != token)
		{
			return;
		}

		if (Faith_AskBanns(playerid,spouse,age))
		{
			Gui_Notify(playerid,sprintf("El sacerdote escribe tus amonestaciones con %s. Se leen en las siguientes tres misas; después de eso, regresa al altar para casarte.",spouse));
		}

		return;
	}

	strcopy(spouse,s_FaithAsked[playerid][E_FAITH_ASKED_SPOUSE]);

	if (!Faith_AreBannsRead(playerid))
	{
		new seconds = Faith_SecondsToNextService();
		format(text,sizeof(text),"Tus banns con ~y~%s~w~ han sido leídos ~y~%d~w~ de %d veces. La siguiente masa está en %dh %02dm.~n~~n~Retíralas si has cambiado de opinión.",spouse,Faith_GetBannsReads(playerid),FAITH_BANNS_READINGS,seconds / 3600,(seconds % 3600) / 60);
		Util_WrapText(text,wrapped,sizeof(wrapped),60,"~n~");

		if (FaithWedding_Choice(playerid,"Las prohibiciones",wrapped,"Retirarse") && IsPlayerConnected(playerid) && Account_GetToken(playerid) == token)
		{
			Faith_WithdrawBanns(playerid);
			Gui_Notify(playerid,"El sacerdote borra tus amonestaciones del libro.");
		}

		return;
	}

	if (Faith_IsServiceRunning() || Faith_SecondsToNextService() < FAITH_WEDDING_MASS_GAP)
	{
		Gui_ShowMessage(playerid,"Matrimonio","La misa está por comenzar. Vuelve tras ella y el sacerdote se casará contigo.",GUI_BUTTON_BACK,300.0);
		return;
	}

	format(text,sizeof(text),"Tus amonestaciones han sido leídas tres veces y nadie habló en contra del matrimonio.~n~~n~El sacerdote puede casarte contigo y con ~y~%s~w~ ahora. Respondes y pronuncias tus votos con ~y~Y~w~.",spouse);
	Util_WrapText(text,wrapped,sizeof(wrapped),60,"~n~");

	if (FaithWedding_Choice(playerid,"Matrimonio",wrapped,"Casarse") && IsPlayerConnected(playerid) && Account_GetToken(playerid) == token && !Faith_StartWedding(playerid))
	{
		Gui_Notify(playerid,"El sacerdote no puede casarse contigo ahora mismo. Inténtalo de nuevo en un momento.");
	}
}

forward Faith_AltarMarriageAsk(playerid,index,data);

public Faith_AltarMarriageAsk(playerid,index,data)
{
    #pragma unused index, data

    if (IsPlayerConnected(playerid))
    {
        FaithWedding_OpenAltar(playerid);
    }
    return 1;
}

forward Faith_AltarMassAsk(playerid,index,data);

public Faith_AltarMassAsk(playerid,index,data)
{
    #pragma unused index, data

    if (!IsPlayerConnected(playerid) || !Session_IsPlaying(playerid))
    {
        return 1;
    }

    if (!Faith_CanUseAltar(playerid) || !Clergy_CanLead(playerid))
    {
        return 1;
    }

    if (Faith_SecondsToNextService() < FAITH_WEDDING_MASS_GAP)
    {
        Gui_Notify(playerid,"Ahora no: la próxima misa está a punto de comenzar. Párate en el altar cuando comience y lo guiarás.");
    }
    else if (!Faith_StartService(0,FAITH_LINE_MS,playerid))
    {
        Gui_Notify(playerid,"La misa no puede empezar ahora mismo. Inténtalo de nuevo en un momento.");
    }
    return 1;
}

forward Faith_BannsLoadDeferred(playerid,token);

public Faith_BannsLoadDeferred(playerid,token)
{
	if (IsPlayerConnected(playerid) && Account_GetToken(playerid) == token)
	{
		Faith_LoadBannsState(playerid);
	}

	return 1;
}

#include <pp-hooks>

hook OnPlayerConnect(playerid)
{
	s_FaithAsked[playerid][E_FAITH_ASKED_LOADED] = false;
	s_FaithAsked[playerid][E_FAITH_ASKED_PENDING] = false;
}

hook OnPlayerDisconnect(playerid,reason)
{
	#pragma unused reason

}

hook Character_OnLoaded(playerid,characterid)
{
	#pragma unused characterid

	s_FaithAsked[playerid][E_FAITH_ASKED_LOADED] = false;
	s_FaithAsked[playerid][E_FAITH_ASKED_PENDING] = false;
	SetTimerEx("Faith_BannsLoadDeferred",0,false,"dd",playerid,Account_GetToken(playerid));
}

hook Character_OnUnloaded(playerid)
{
	s_FaithAsked[playerid][E_FAITH_ASKED_LOADED] = false;
	s_FaithAsked[playerid][E_FAITH_ASKED_PENDING] = false;
}

hook Actors_OnMenuBuild(playerid,index)
{
	if (index == -1 || index != Actors_FindByKey(FAITH_ANSELM_KEY) || !Faith_CanUseAltar(playerid))
	{
		return;
	}

	if (Clergy_CanLead(playerid))
	{
		Actors_MenuAdd(playerid,"Decir misa ahora","Faith_AltarMassAsk",0,KIT_COLOUR_ACCENT);
	}

	Actors_MenuAdd(playerid,"Matrimonio y prohibiciones","Faith_AltarMarriageAsk");
}
