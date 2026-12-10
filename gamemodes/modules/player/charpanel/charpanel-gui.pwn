#define CHARPANEL_WIDTH (340.0)
#define CHARPANEL_ROWS (15)
#define CHARPANEL_TAB_YOU (1000)
#define CHARPANEL_TAB_HEALTH (1001)
#define CHARPANEL_TAB_SKILLS (1002)
#define CHARPANEL_TAB_BUFFS (1003)
#define CHARPANEL_TAB_FAMILY (1004)
#define CHARPANEL_TAB_LEDGER (1005)
#define CHARPANEL_TITLE "usted mismo"
#define CHARPANEL_INFO_WIDTH (300.0)
#define CHARPANEL_INFO_CHARS (60)
#define CHARPANEL_INFO_LEN (1000)

#define CHARPANEL_PICK_AGE (2000)
#define CHARPANEL_PICK_PEOPLE (2001)
#define CHARPANEL_PICK_RAISED (2002)
#define CHARPANEL_PICK_LIFE (2003)
#define CHARPANEL_PICK_CHURCH (2004)
#define CHARPANEL_PICK_GROUPS (2005)
#define CHARPANEL_GROUPS_LEN (64)
#define CHARPANEL_PICK_HEALTH (3000)
#define CHARPANEL_PICK_STAMINA (3001)
#define CHARPANEL_PICK_FED (3002)
#define CHARPANEL_PICK_HYDRATED (3003)
#define CHARPANEL_PICK_WARMTH (3004)
#define CHARPANEL_PICK_WOUND (3200)
#define CHARPANEL_PICK_AILMENT (3100)
#define CHARPANEL_PICK_BUFF_PREV (4000)
#define CHARPANEL_PICK_BUFF_NEXT (4001)
#define CHARPANEL_BUFF_CHARS (64)

enum
{
	CHARPANEL_YOU,
	CHARPANEL_HEALTH,
	CHARPANEL_SKILLS,
	CHARPANEL_BUFFS,
	CHARPANEL_FAMILY,
}

static s_CharPanelGroups[MAX_PLAYERS][CHARPANEL_GROUPS_LEN];

static CharPanel_Row(playerid,Float:x,Float:y,Float:width,row,const label[],const value[],valueColour = KIT_COLOUR_TEXT)
{
	Kit_AddText(playerid,x,y + float(row) * KIT_ROW,label,KIT_COLOUR_MUTED,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width * 0.38);
	Kit_AddText(playerid,x + width * 0.38,y + float(row) * KIT_ROW,value,valueColour,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width * 0.62);
}

static CharPanel_Choice(playerid,Float:x,Float:y,Float:width,row,const label[],const value[],pick,valueColour = KIT_COLOUR_TEXT)
{
	Kit_AddChoice(playerid,x,y + float(row) * KIT_ROW,width,label,pick,KIT_COLOUR_MUTED,value,valueColour,0.38);
}

static CharPanel_DrawYou(playerid,Float:x,Float:y,Float:width)
{
	new line[64], culture[CULTURE_NAME_LEN], row = 0;
	Character_GetName(playerid,line);
	CharPanel_Row(playerid,x,y,width,row++,"Nombre",line,KIT_COLOUR_ACCENT);
	format(line,sizeof(line),"%s, %d años",Character_GetSex(playerid) ? ("una mujer") : ("un hombre"),Lineage_GetAge(playerid));
	CharPanel_Choice(playerid,x,y,width,row++,"edad",line,CHARPANEL_PICK_AGE);
	Culture_GetName(Character_GetCulture(playerid),culture);
	CharPanel_Choice(playerid,x,y,width,row++,"gente",culture,CHARPANEL_PICK_PEOPLE);
	Creator_OriginName(E_ORIGIN:Character_GetOrigin(playerid),line);
	CharPanel_Choice(playerid,x,y,width,row++,"levantado",line,CHARPANEL_PICK_RAISED);
	Creator_LifestyleName(E_LIFESTYLE:Character_GetLifestyle(playerid),line);
	CharPanel_Choice(playerid,x,y,width,row++,"vida",line,CHARPANEL_PICK_LIFE);
	Clergy_GetTitle(playerid,line);

	if (line[0] != EOS)
	{
		CharPanel_Choice(playerid,x,y,width,row++,"Iglesia",line,CHARPANEL_PICK_CHURCH);
	}
	else
	{
		row++;
	}

	for (new E_ATTRIBUTE:attr = ATTR_WILLPOWER;attr < ATTR_COUNT;attr++)
	{
		Creator_AttributeName(attr,line);
		Kit_AddText(playerid,x,y + float(row) * KIT_ROW,line,KIT_COLOUR_MUTED,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width * 0.38);
		Kit_AddPips(playerid,x + width * 0.38,y + float(row) * KIT_ROW + 2.0,Character_GetAttribute(playerid,_:attr),5,Creator_AttributeColour(attr));
		row++;
	}

	if (s_CharPanelGroups[playerid][0] != EOS)
	{
		CharPanel_Choice(playerid,x,y,width,row,"Grupos",s_CharPanelGroups[playerid],CHARPANEL_PICK_GROUPS,KIT_COLOUR_ACCENT);
	}

	row++;

	for (new i = 0;i < 2;i++)
	{
		new raw = Character_GetTrait(playerid,i == 1), E_TRAIT:trait = E_TRAIT:raw, text[96];

		if (raw >= 0 && trait < TRAIT_COUNT)
		{
			Creator_TraitName(trait,line);
			Creator_TraitText(trait,text);
			CharPanel_Row(playerid,x,y,width,row++,line,text);
		}
	}

	Kit_AddText(playerid,x,y + float(CHARPANEL_ROWS - 1) * KIT_ROW,"Haga clic en una línea para leer más.",KIT_COLOUR_MUTED,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
}

stock CharPanel_SetGroups(playerid,const text[])
{
	if (Util_IsValidPlayer(playerid))
	{
		strcopy(s_CharPanelGroups[playerid],text,CHARPANEL_GROUPS_LEN);
	}
}

static CharPanel_Percent(Float:value,dest[],size = sizeof(dest))
{
	format(dest,size,"%d%%",floatround(value));
}

static CharPanel_Duration(seconds,dest[],size = sizeof(dest))
{
	if (seconds >= 5400)
	{
		format(dest,size,"%d horas",(seconds + 1800) / 3600);
	}
	else if (seconds >= 3000)
	{
		strcopy(dest,"una hora",size);
	}
	else
	{
		format(dest,size,"%d minutos",max(5,(seconds + 150) / 300 * 5));
	}
}

static CharPanel_NeedLine(playerid,E_NEED:need,dest[],size = sizeof(dest))
{
	new value = Needs_Get(playerid,need), left = Needs_GetSecondsUntilLow(playerid,need), duration[16];

	if (value <= 0)
	{
		format(dest,size,"0%%, te está costando salud");
	}
	else if (left <= 0)
	{
		format(dest,size,"%d%%, tienes %s",value,need == NEED_HUNGER ? ("hambre") : ("sed"));
	}
	else
	{
		CharPanel_Duration(left,duration);
		format(dest,size,"%d%%, tendrás %s en aproximadamente %s",value,need == NEED_HUNGER ? ("hambre") : ("sed"),duration);
	}
}

static CharPanel_WoundLine(playerid,index,dest[],size = sizeof(dest))
{
	new part, kind, severity, flags, Float:bleed;
	Wounds_GetAt(playerid,index,part,kind,severity,flags,bleed);
	Wounds_Describe(kind,severity,dest,size);

	if (bleed > 0.0)
	{
		strcat(dest,", sangrando",size);
	}
	else if (flags & WOUND_FLAG_FESTERING)
	{
		strcat(dest,", enconado",size);
	}
	else if (flags & WOUND_FLAG_SPLINTED)
	{
		strcat(dest,", entablillado",size);
	}
	else if (flags & WOUND_FLAG_BANDAGED)
	{
		strcat(dest,", vendado",size);
	}

	return (bleed > 0.0 || (flags & WOUND_FLAG_FESTERING) || severity == WOUND_GRAVE) ? KIT_COLOUR_BAD : KIT_COLOUR_ACCENT;
}

static CharPanel_WorstWoundOn(playerid,part,&count)
{
	new worst = -1, worstScore = -1;
	count = 0;

	for (new i = 0;i < Wounds_Count(playerid);i++)
	{
		new woundPart, kind, severity, flags, Float:bleed;
		Wounds_GetAt(playerid,i,woundPart,kind,severity,flags,bleed);

		if (woundPart != part)
		{
			continue;
		}

		new score = severity * 10 + (bleed > 0.0 ? 5 : 0) + ((flags & WOUND_FLAG_FESTERING) ? 3 : 0);
		count++;

		if (score > worstScore)
		{
			worst = i;
			worstScore = score;
		}
	}

	return worst;
}

static CharPanel_DrawHealth(playerid,Float:x,Float:y,Float:width)
{
	new line[96], row = 0, season[16], interior = GetPlayerInterior(playerid), Float:px, Float:py, Float:pz;
	CharPanel_Percent(Vitals_GetHealth(playerid),line);

	if (Vitals_GetHealthLimit(playerid) < VITALS_MAX)
	{
		format(line,sizeof(line),"%s, como máximo %d%% mientras estás enfermo",line,floatround(Vitals_GetHealthLimit(playerid)));
	}

	CharPanel_Choice(playerid,x,y,width,row++,"Salud",line,CHARPANEL_PICK_HEALTH);
	CharPanel_Percent(Vitals_GetStamina(playerid),line);

	if (Vitals_GetStaminaCap(playerid) < VITALS_MAX)
	{
		format(line,sizeof(line),"%s, como máximo %d%%",line,floatround(Vitals_GetStaminaCap(playerid)));
	}

	CharPanel_Choice(playerid,x,y,width,row++,"Resistencia",line,CHARPANEL_PICK_STAMINA);
	CharPanel_NeedLine(playerid,NEED_HUNGER,line);
	CharPanel_Choice(playerid,x,y,width,row++,"alimentado",line,CHARPANEL_PICK_FED,Needs_IsLow(playerid,NEED_HUNGER) ? KIT_COLOUR_BAD : KIT_COLOUR_TEXT);
	CharPanel_NeedLine(playerid,NEED_THIRST,line);
	CharPanel_Choice(playerid,x,y,width,row++,"hidratado",line,CHARPANEL_PICK_HYDRATED,Needs_IsLow(playerid,NEED_THIRST) ? KIT_COLOUR_BAD : KIT_COLOUR_TEXT);
	Warmth_BandName(Warmth_GetBand(playerid),line);
	format(line,sizeof(line),"%s (tu ropa da %d)",line,Warmth_GetClothing(playerid));
	CharPanel_Choice(playerid,x,y,width,row++,"Calidez",line,CHARPANEL_PICK_WARMTH);
	GetPlayerPos(playerid,px,py,pz);
	Calendar_SeasonName(Calendar_GetSeason(),season);
	format(line,sizeof(line),"%s, %.0f grados%s",season,Calendar_GetTemperature(px,py,pz,interior),interior != 0 ? (" adentro") : (""));
	CharPanel_Row(playerid,x,y,width,row++,"afuera",line);
	Hygiene_Describe(playerid,line);
	CharPanel_Row(playerid,x,y,width,row++,"limpio",line,Hygiene_IsStinking(playerid) ? KIT_COLOUR_BAD : (Hygiene_GetDirt(playerid) >= HYGIENE_GRIMY ? KIT_COLOUR_ACCENT : KIT_COLOUR_GOOD));
	Carry_Describe(playerid,line);
	CharPanel_Row(playerid,x,y,width,row++,"Cargar",line,Carry_GetBand(playerid) == 2 ? KIT_COLOUR_BAD : (Carry_GetBand(playerid) == 1 ? KIT_COLOUR_ACCENT : KIT_COLOUR_TEXT));
	Fatigue_Describe(playerid,line);
	CharPanel_Row(playerid,x,y,width,row++,"Descanso",line,Fatigue_GetBand(playerid) == 2 ? KIT_COLOUR_BAD : (Fatigue_GetBand(playerid) == 1 ? KIT_COLOUR_ACCENT : KIT_COLOUR_GOOD));

	new ailments = 0;

	for (new i = 0;i < Ailment_GetCount(playerid);i++)
	{
		Ailment_GetStageCue(Ailment_GetAt(playerid,i),Ailment_GetStage(playerid,Ailment_GetAt(playerid,i)),line);

		if (line[0] != EOS)
		{
			ailments++;
		}
	}

	for (new part = WOUND_PART_HEAD;part < WOUND_PART_COUNT;part++)
	{
		new partName[12], count, worst = CharPanel_WorstWoundOn(playerid,part,count);
		Wounds_PartName(part,partName);

		if (worst < 0)
		{
			CharPanel_Row(playerid,x,y,width,row++,partName,"unhurt",KIT_COLOUR_GOOD);
			continue;
		}

		new colour = CharPanel_WoundLine(playerid,worst,line);

		if (count > 1)
		{
			format(line,sizeof(line),"%s (heridas %d)",line,count);
		}

		CharPanel_Choice(playerid,x,y,width,row++,partName,line,CHARPANEL_PICK_WOUND + worst,colour);
	}

	if (Wounds_IsBleeding(playerid))
	{
		format(line,sizeof(line),"%.1f salud por minuto",Wounds_GetBleedRate(playerid) * 60.0);
		CharPanel_Row(playerid,x,y,width,row++,"Sangrado",line,KIT_COLOUR_BAD);
	}

	for (new i = 0;i < Ailment_GetCount(playerid) && row < CHARPANEL_ROWS - 1;i++)
	{
		new ailment = Ailment_GetAt(playerid,i), label[AILMENT_NAME_LEN];
		Ailment_GetStageCue(ailment,Ailment_GetStage(playerid,ailment),line);

		if (line[0] == EOS)
		{
			continue;
		}

		if (Ailment_IsDiagnosed(playerid,ailment))
		{
			Ailment_GetName(ailment,label);
		}
		else
		{
			strcopy(label,"te sientes");
		}

		CharPanel_Choice(playerid,x,y,width,row++,label,line,CHARPANEL_PICK_AILMENT + i,KIT_COLOUR_BAD);
	}

	if (ailments == 0 && row < CHARPANEL_ROWS - 1)
	{
		CharPanel_Row(playerid,x,y,width,row++,"enfermedad","ninguna",KIT_COLOUR_GOOD);
	}

	Kit_AddText(playerid,x,y + float(CHARPANEL_ROWS - 1) * KIT_ROW,"Haga clic en una línea para leer más.",KIT_COLOUR_MUTED,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
}

static CharPanel_DrawSkills(playerid,Float:x,Float:y,Float:width)
{
	new line[48], name[JOB_NAME_LEN], row = 0, shown = 0;
	format(line,sizeof(line),"%d para gastar",Talent_GetPoints(playerid));
	CharPanel_Row(playerid,x,y,width,row++,"Puntos de talento",line,KIT_COLOUR_ACCENT);
	row++;

	for (new trade = 0;trade < TRADE_COUNT && row < CHARPANEL_ROWS;trade++)
	{
		new level = Work_GetLevel(playerid,trade);

		if (level <= 0 && Work_GetPractice(playerid,trade) <= 0)
		{
			continue;
		}

		Trade_GetName(trade,name);
		format(line,sizeof(line),"nivel %d de %d",level,Work_GetLevelCap(playerid,trade));
		CharPanel_Row(playerid,x,y,width,row++,name,line);
		shown++;
	}

	if (shown == 0)
	{
		CharPanel_Row(playerid,x,y,width,row,"Comercios","ninguno todavía. Trabaja en una estación para aprender una.",KIT_COLOUR_MUTED);
	}
}

static CharPanel_GetBuffOrder(playerid,order[],size = sizeof(order))
{
	new name[BUFF_NAME_LEN], text[BUFF_TEXT_LEN], left, count = 0;

	for (new pass = 0;pass < 2;pass++)
	{
		for (new i = 0;count < size && Buff_GetAt(playerid,i,name,text,left);i++)
		{
			if ((left > 0) == (pass == 0))
			{
				order[count++] = i;
			}
		}
	}

	return count;
}

static CharPanel_GetBuffRows(playerid,index,label[],wrapped[],labelSize,wrappedSize)
{
	new name[BUFF_NAME_LEN], text[BUFF_TEXT_LEN], left, lines = 1;

	if (!Buff_GetAt(playerid,index,name,text,left))
	{
		return 0;
	}

	if (left > 0)
	{
		format(label,labelSize,"Quedan minutos %s, %d",name,(left + 59) / 60);
	}
	else
	{
		strcopy(label,name,labelSize);
	}

	Util_WrapText(text,wrapped,wrappedSize,CHARPANEL_BUFF_CHARS,"~n~");

	for (new at = strfind(wrapped,"~n~");at != -1;at = strfind(wrapped,"~n~",false,at + 3))
	{
		lines++;
	}

	return lines + 2;
}

static CharPanel_DrawBuffs(playerid,Float:x,Float:y,Float:width,&page)
{
	new order[BUFF_MAX], count = CharPanel_GetBuffOrder(playerid,order), label[48], wrapped[BUFF_TEXT_LEN + 32], budget = CHARPANEL_ROWS - 1, pages = 1, used = 0, current = 0;

	if (count == 0)
	{
		page = 0;
		Kit_AddText(playerid,x,y,"Nada te está ayudando en este momento.",KIT_COLOUR_MUTED,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
		return;
	}

	for (new i = 0, rows;i < count;i++)
	{
		rows = CharPanel_GetBuffRows(playerid,order[i],label,wrapped,sizeof(label),sizeof(wrapped));

		if (used > 0 && used + rows - 1 > budget)
		{
			pages++;
			used = 0;
		}

		used += rows;
	}

	page = Util_ClampInt(page,0,pages - 1);
	used = 0;

	for (new i = 0, rows;i < count;i++)
	{
		rows = CharPanel_GetBuffRows(playerid,order[i],label,wrapped,sizeof(label),sizeof(wrapped));

		if (used > 0 && used + rows - 1 > budget)
		{
			current++;
			used = 0;
		}

		if (current == page)
		{
			Kit_AddText(playerid,x,y + float(used) * KIT_ROW,label,KIT_COLOUR_ACCENT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
			Kit_AddText(playerid,x + 6.0,y + float(used + 1) * KIT_ROW,wrapped,KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width - 6.0);
		}

		used += rows;
	}

	if (pages > 1)
	{
		new Float:pageY = y + float(CHARPANEL_ROWS - 1) * KIT_ROW, text[16];
		format(text,sizeof(text),"%d de %d",page + 1,pages);
		Kit_AddText(playerid,x,pageY,text,KIT_COLOUR_MUTED,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width * 0.4);

		if (page > 0)
		{
			Kit_AddChoice(playerid,x + width * 0.4,pageY,width * 0.3,"< Atrás",CHARPANEL_PICK_BUFF_PREV,KIT_COLOUR_ACCENT);
		}

		if (page < pages - 1)
		{
			Kit_AddChoice(playerid,x + width * 0.7,pageY,width * 0.3,"Más >",CHARPANEL_PICK_BUFF_NEXT,KIT_COLOUR_ACCENT);
		}
	}
}

static CharPanel_AddParagraph(dest[],const text[],size = sizeof(dest))
{
	new wrapped[CHARPANEL_INFO_LEN];
	Util_WrapText(text,wrapped,sizeof(wrapped),CHARPANEL_INFO_CHARS,"~n~");

	if (dest[0] != EOS)
	{
		strcat(dest,"~n~~n~",size);
	}

	strcat(dest,wrapped,size);
}

static CharPanel_AddLine(dest[],const text[],size = sizeof(dest))
{
	new wrapped[CHARPANEL_INFO_LEN];
	Util_WrapText(text,wrapped,sizeof(wrapped),CHARPANEL_INFO_CHARS,"~n~");

	if (dest[0] != EOS)
	{
		strcat(dest,"~n~",size);
	}

	strcat(dest,wrapped,size);
}

static CharPanel_ExplainAilment(playerid,index,title[],text[],titleSize,textSize)
{
	new ailment = Ailment_GetAt(playerid,index), stage = Ailment_GetStage(playerid,ailment), line[128];

	if (Ailment_IsDiagnosed(playerid,ailment))
	{
		Ailment_GetName(ailment,title,titleSize);
	}
	else
	{
		strcopy(title,"como te sientes",titleSize);
	}

	Ailment_GetStageSelfText(ailment,stage,line);
	CharPanel_AddParagraph(text,line,textSize);
	strcat(text,"~n~",textSize);

	if (Ailment_GetStageStamina(ailment,stage) > 0)
	{
		format(line,sizeof(line),"Tu resistencia es máxima ~r~%d inferior~w~.",Ailment_GetStageStamina(ailment,stage));
		CharPanel_AddLine(text,line,textSize);
	}

	if (Ailment_GetStageHealth(ailment,stage) > 0)
	{
		format(line,sizeof(line),"Tu salud es máxima ~r~%d inferior~w~.",Ailment_GetStageHealth(ailment,stage));
		CharPanel_AddLine(text,line,textSize);
	}

	if (Ailment_GetStageHunger(ailment,stage) > 100)
	{
		format(line,sizeof(line),"Te da hambre ~r~%d%% más rápido~w~.",Ailment_GetStageHunger(ailment,stage) - 100);
		CharPanel_AddLine(text,line,textSize);
	}

	if (Ailment_GetStageThirst(ailment,stage) > 100)
	{
		format(line,sizeof(line),"Tienes sed ~r~%d%% más rápido~w~.",Ailment_GetStageThirst(ailment,stage) - 100);
		CharPanel_AddLine(text,line,textSize);
	}

	if (Ailment_GetStageDrain(ailment,stage) > 0.0)
	{
		CharPanel_AddLine(text,"Lentamente ~r~toma tu salud~w~.",textSize);
	}

	if (Ailment_GetStageWork(ailment,stage) > 0)
	{
		CharPanel_AddLine(text,"Tu ~r~trabajo en las estaciones~w~ se vuelve más difícil.",textSize);
	}

	if (Ailment_StageSpreads(ailment,stage))
	{
		CharPanel_AddLine(text,"Puede ~r~pasar a las personas cercanas a ti~w~.",textSize);
	}

	if (Ailment_IsLethal(ailment))
	{
		CharPanel_AddLine(text,"~r~Si no se trata, puede matarte.~w~",textSize);
	}
}

static CharPanel_AddSentences(dest[],const text[],size = sizeof(dest))
{
	new sentence[CHARPANEL_INFO_LEN], length = 0;

	for (new i = 0;text[i] != EOS;i++)
	{
		sentence[length++] = text[i];

		if ((text[i] == '.' || text[i] == '!') && (text[i + 1] == ' ' || text[i + 1] == EOS))
		{
			sentence[length] = EOS;
			new line[CHARPANEL_INFO_LEN];
			format(line,sizeof(line),"~y~-~w~ %s",sentence);
			CharPanel_AddLine(dest,line,size);
			length = 0;

			while (text[i + 1] == ' ')
			{
				i++;
			}
		}
	}

	if (length > 0)
	{
		sentence[length] = EOS;
		new line[CHARPANEL_INFO_LEN];
		format(line,sizeof(line),"~y~-~w~ %s",sentence);
		CharPanel_AddLine(dest,line,size);
	}
}

stock bool:CharPanel_Explain(playerid,pick,title[],text[],titleSize = sizeof(title),textSize = sizeof(text))
{
	new line[256], name[64], other[64];
	title[0] = EOS;
	text[0] = EOS;

	switch (pick)
	{
		case CHARPANEL_PICK_AGE:
		{
			new age = Lineage_GetAge(playerid), clock = Lineage_GetLifeClock(playerid);
			strcopy(title,"tus años",titleSize);

			if (clock > 0)
			{
				format(line,sizeof(line),"Tienes ~y~%d años~w~ años. A tu reloj vital le queda ~r~%d %s~w~.",age,clock,clock == 1 ? ("death") : ("deaths"));
			}
			else
			{
				format(line,sizeof(line),"Tienes ~y~%d años~w~ y ~r~marcado por la muerte~w~. Tu próxima muerte es la última.",age);
			}

			CharPanel_AddParagraph(text,line,textSize);
			CharPanel_AddParagraph(text,"Morir en una pelea, ante una bestia o por accidente quita a ~una~w~ la muerte de tu reloj vital. Morir de una enfermedad grave requiere ~r~dos~w~. Cuando el reloj llegue a cero, ~r~tu próxima muerte será permanente~w~.",textSize);
			CharPanel_AddParagraph(text,"Cuanto mayor seas, menos muertes deparará tu reloj vital. Comienza a las ~y~cinco~w~ para los jóvenes y baja a ~y~uno~w~ pasados los sesenta y cinco. ~y~Fuerza de voluntad 5~w~ añade uno más.",textSize);
			CharPanel_AddParagraph(text,"Cada mes del calendario pasa un año. Cada cumpleaños puede acortar el reloj, nunca alargarlo.",textSize);

			if (clock <= 0)
			{
				CharPanel_AddParagraph(text,"Marcado, también puedes ~y~jubilarte~w~: dejar tu trabajo y vivir tus días en paz. Termina el personaje como una muerte última, pero en tus propios términos.",textSize);
			}
		}
		case CHARPANEL_PICK_PEOPLE:
		{
			new culture = Character_GetCulture(playerid), cultureName[CULTURE_NAME_LEN];
			Culture_GetName(culture,cultureName);
			strcopy(title,cultureName,titleSize);
			Culture_GetGroupName(Culture_GetGroup(culture),other);
			Language_GetName(Language_GetNative(culture),name);
			format(line,sizeof(line),"Eres ~y~%s~w~, una de las ~y~%s~w~ culturas. Tu idioma nativo es ~y~%s~w~.",cultureName,other,name);
			CharPanel_AddParagraph(text,line,textSize);
			new ways[CULTURE_WAYS_LEN];
			Culture_GetWays(culture,ways);
			strcat(text,"~n~",textSize);
			CharPanel_AddSentences(text,ways,textSize);
			CharPanel_AddParagraph(text,"Sólo las personas que hablan tu idioma lo entienden. Todo el mundo entiende ~y~Común~w~.",textSize);
		}
		case CHARPANEL_PICK_RAISED:
		{
			new E_ORIGIN:origin = E_ORIGIN:Character_GetOrigin(playerid);
			Creator_OriginName(origin,title,titleSize);
			Creator_OriginText(origin,line);
			CharPanel_AddParagraph(text,line,textSize);
		}
		case CHARPANEL_PICK_LIFE:
		{
			new E_LIFESTYLE:lifestyle = E_LIFESTYLE:Character_GetLifestyle(playerid);
			Creator_LifestyleName(lifestyle,title,titleSize);
			Creator_LifestyleText(lifestyle,line);
			CharPanel_AddParagraph(text,line,textSize);
			CharPanel_AddParagraph(text,"Es la ~y~forma de vida~w~ que elegiste en el creador de personajes. También decidió dónde engendró por primera vez.",textSize);
		}
		case CHARPANEL_PICK_HEALTH:
		{
			strcopy(title,"Salud",titleSize);
			format(line,sizeof(line),"Tu salud es ~y~%d%%~w~.",floatround(Vitals_GetHealth(playerid)));
			CharPanel_AddParagraph(text,line,textSize);

			if (Vitals_GetHealthLimit(playerid) < VITALS_MAX)
			{
				format(line,sizeof(line),"Mientras esté enfermo, no puede superar ~r~%d%%~w~.",floatround(Vitals_GetHealthLimit(playerid)));
				CharPanel_AddLine(text,line,textSize);
			}

			format(line,sizeof(line),"~r~Golpes~w~, ~r~sangrado~w~, ~r~frío~w~, ~r~hambre~w~ y ~r~sed~w~ toman salud. Debajo de ~r~%.0f%%~w~ estás derribado y necesitas que alguien te ayude a levantarte. En ~r~0%%~w~ mueres.",COMBAT_STRUCK_THRESHOLD);
			CharPanel_AddParagraph(text,line,textSize);

			if (Wounds_IsBleeding(playerid))
			{
				format(line,sizeof(line),"Estás sangrando ~r~%.2f salud por un segundo~w~. Un ~y~vendaje~w~ detiene el sangrado de una herida inmediatamente.",Wounds_GetBleedRate(playerid));
				CharPanel_AddParagraph(text,line,textSize);
			}

			if (Wounds_Count(playerid) > 0)
			{
				format(line,sizeof(line),"Tienes ~y~%d %s~w~, enumerados a continuación por parte del cuerpo.",Wounds_Count(playerid),Wounds_Count(playerid) == 1 ? ("wound") : ("wounds"));
			}
			else
			{
				strcopy(line,"No tienes ~y~ ninguna herida~w~.");
			}

			CharPanel_AddParagraph(text,line,textSize);
			format(line,sizeof(line),"Una ~y~venda~w~ de tu bolso te devuelve ~y~%d~w~ salud. Las heridas sanan mientras juegas, una vez que dejan de sangrar.",Item_GetValue(ITEM_KIND_TOOL,ITEM_BANDAGE));
			CharPanel_AddParagraph(text,line,textSize);
		}
		case CHARPANEL_PICK_STAMINA:
		{
			strcopy(title,"Resistencia",titleSize);
			format(line,sizeof(line),"Tu resistencia es ~y~%d%%~w~.",floatround(Vitals_GetStamina(playerid)));
			CharPanel_AddParagraph(text,line,textSize);
			CharPanel_AddParagraph(text,"~y~Correr~w~, ~y~balancearse~w~ y ~y~bloquear~w~ consumen resistencia. Se recarga rápidamente una vez que te detienes.~n~~n~Sin energía restante, no puedes balancearte ni correr. Cuando esté bajo, un solo golpe te derribará.",textSize);

			if (Vitals_GetStaminaCap(playerid) < VITALS_MAX)
			{
				format(line,sizeof(line),"~r~El hambre, la sed, la enfermedad o una herida~w~ lo están reteniendo. En este momento no puede superar ~r~%d%%~w~.",floatround(Vitals_GetStaminaCap(playerid)));
				CharPanel_AddParagraph(text,line,textSize);
			}
		}
		case CHARPANEL_PICK_FED:
		{
			strcopy(title,"alimentado",titleSize);
			format(line,sizeof(line),"Estás ~y~%d%%~w~ alimentado.",Needs_GetHunger(playerid));
			CharPanel_AddParagraph(text,line,textSize);
			CharPanel_AddParagraph(text,"Te da hambre con el tiempo, más rápido cuando ~y~trabajas~w~ o estás ~r~enfermo~w~. Come comida de tu ~y~bolsa~w~. ~y~La comida cocinada~w~ es la que más te llena. ~r~Morir de hambre cuesta salud.~w~",textSize);
		}
		case CHARPANEL_PICK_HYDRATED:
		{
			strcopy(title,"hidratado",titleSize);
			format(line,sizeof(line),"Estás ~y~%d%%~w~ hidratado.",Needs_GetThirst(playerid));
			CharPanel_AddParagraph(text,line,textSize);
			CharPanel_AddParagraph(text,"Tienes sed con el tiempo, más rápido con el ~y~calor~w~. Bebe agua de tu ~y~bolsa~w~. ~r~El agua sucia puede enfermarte.~w~ ~r~La sed cuesta salud.~w~",textSize);
		}
		case CHARPANEL_PICK_WARMTH:
		{
			strcopy(title,"Calidez",titleSize);
			Warmth_BandName(Warmth_GetBand(playerid),name);
			format(line,sizeof(line),"Eres ~y~%s~w~. La cantidad de calor que necesitas depende del clima y la temporada. Tu ropa te da ~y~%d~w~. Estar cerca de un ~y~fuego~w~ te da más.",name,Warmth_GetClothing(playerid));
			CharPanel_AddParagraph(text,line,textSize);
			CharPanel_AddParagraph(text,"~r~Congelar~w~ cuesta salud y puede provocar ~r~escalofríos~w~ o ~r~congelación~w~. Cuando tienes ~r~demasiado calor~w~, puedes sufrir ~r~insolación~w~.",textSize);
		}
		default:
		{
			if (pick >= CHARPANEL_PICK_AILMENT && pick < CHARPANEL_PICK_AILMENT + Ailment_GetCount(playerid))
			{
				CharPanel_ExplainAilment(playerid,pick - CHARPANEL_PICK_AILMENT,title,text,titleSize,textSize);
			}
		}
	}

	return text[0] != EOS;
}

CharPanel_Open(playerid,tab = CHARPANEL_YOU)
{
	yield 1;

	if (!Session_IsPlaying(playerid))
	{
		return;
	}

	new epoch = Gui_BeginFlow(playerid), bool:isFirst = true, Float:x, Float:y, Float:width, buffPage = 0;

	for (;;)
	{
		Kit_Begin(playerid,KIT_LAYER_SCREEN,CHARPANEL_TITLE);
		Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,CHARPANEL_WIDTH,float(CHARPANEL_ROWS) * KIT_ROW + 6.0 + KIT_ROW + 12.0,CHARPANEL_TITLE,x,y,width);

		switch (tab)
		{
			case CHARPANEL_HEALTH: CharPanel_DrawHealth(playerid,x,y,width);
			case CHARPANEL_SKILLS: CharPanel_DrawSkills(playerid,x,y,width);
			case CHARPANEL_BUFFS: CharPanel_DrawBuffs(playerid,x,y,width,buffPage);
			case CHARPANEL_FAMILY: FamilyGui_DrawTab(playerid,x,y,width,CHARPANEL_ROWS);
			default: CharPanel_DrawYou(playerid,x,y,width);
		}

		new Float:footerY = y + float(CHARPANEL_ROWS) * KIT_ROW + 8.0, Float:button = (width - 56.0 - 12.0) / 6.0;
		Kit_AddButton(playerid,x,footerY,button - 3.0,"tu",CHARPANEL_TAB_YOU,tab == CHARPANEL_YOU ? KIT_COLOUR_ACCENT : KIT_COLOUR_MUTED);
		Kit_AddButton(playerid,x + button,footerY,button - 3.0,"Salud",CHARPANEL_TAB_HEALTH,tab == CHARPANEL_HEALTH ? KIT_COLOUR_ACCENT : KIT_COLOUR_MUTED);
		Kit_AddButton(playerid,x + button * 2.0,footerY,button - 3.0,"Habilidades",CHARPANEL_TAB_SKILLS,tab == CHARPANEL_SKILLS ? KIT_COLOUR_ACCENT : KIT_COLOUR_MUTED);
		Kit_AddButton(playerid,x + button * 3.0,footerY,button - 3.0,"Mejoras",CHARPANEL_TAB_BUFFS,tab == CHARPANEL_BUFFS ? KIT_COLOUR_ACCENT : KIT_COLOUR_MUTED);
		Kit_AddButton(playerid,x + button * 4.0,footerY,button - 3.0,"familia",CHARPANEL_TAB_FAMILY,tab == CHARPANEL_FAMILY ? KIT_COLOUR_ACCENT : KIT_COLOUR_MUTED);
		Kit_AddButton(playerid,x + button * 5.0,footerY,button - 3.0,"Libro mayor",CHARPANEL_TAB_LEDGER,KIT_COLOUR_MUTED);
		Kit_AddButton(playerid,x + width - 56.0,footerY,56.0,GUI_BUTTON_CLOSE,KIT_BACK);

		new Task:shown = Kit_Present(playerid);

		if (isFirst)
		{
			isFirst = false;
			pawn_call_public("CharPanel_OnOpened","d",playerid);
		}

		pawn_call_public("CharPanel_OnTab","dd",playerid,tab);

		new pick = await shown;

		if (!Gui_IsFlowCurrent(playerid,epoch) || pick == KIT_BACK)
		{
			Kit_Close(playerid);
			pawn_call_public("CharPanel_OnClosed","d",playerid);
			return;
		}

		switch (pick)
		{
			case CHARPANEL_TAB_YOU: tab = CHARPANEL_YOU;
			case CHARPANEL_TAB_HEALTH: tab = CHARPANEL_HEALTH;
			case CHARPANEL_TAB_SKILLS: tab = CHARPANEL_SKILLS;
			case CHARPANEL_TAB_BUFFS: { tab = CHARPANEL_BUFFS; buffPage = 0; }
			case CHARPANEL_PICK_BUFF_PREV: buffPage--;
			case CHARPANEL_PICK_BUFF_NEXT: buffPage++;
			case CHARPANEL_TAB_FAMILY: tab = CHARPANEL_FAMILY;
			case CHARPANEL_TAB_LEDGER:
			{
				Kit_Close(playerid);
				pawn_call_public("CharPanel_OnClosed","d",playerid);
				pawn_call_public("CharPanel_OnLedger","d",playerid);
				return;
			}
			case CHARPANEL_PICK_GROUPS:
			{
				Kit_Close(playerid);
				pawn_call_public("CharPanel_OnClosed","d",playerid);
				pawn_call_public("CharPanel_OnGroups","d",playerid);
				return;
			}
			default:
			{
				new title[48], text[CHARPANEL_INFO_LEN];

				if (FamilyGui_OnPick(playerid,epoch,pick))
				{
					if (!Gui_IsFlowCurrent(playerid,epoch))
					{
						pawn_call_public("CharPanel_OnClosed","d",playerid);
						return;
					}
				}
				else if (pick == CHARPANEL_PICK_CHURCH)
				{
					ClergyGui_Open(playerid,epoch);

					if (!Gui_IsFlowCurrent(playerid,epoch))
					{
						pawn_call_public("CharPanel_OnClosed","d",playerid);
						return;
					}
				}
				else if (pick >= CHARPANEL_PICK_WOUND && pick < CHARPANEL_PICK_WOUND + WOUND_MAX)
				{
					WoundsGui_ShowWound(playerid,epoch,pick - CHARPANEL_PICK_WOUND);

					if (!Gui_IsFlowCurrent(playerid,epoch))
					{
						pawn_call_public("CharPanel_OnClosed","d",playerid);
						return;
					}
				}
				else if (pick == CHARPANEL_PICK_AGE && Lineage_IsMarked(playerid) && CharPanel_Explain(playerid,pick,title,text))
				{
					if (LineageGui_ShowYears(playerid,title,text,CHARPANEL_INFO_WIDTH) || !Gui_IsFlowCurrent(playerid,epoch))
					{
						pawn_call_public("CharPanel_OnClosed","d",playerid);
						return;
					}
				}
				else if (CharPanel_Explain(playerid,pick,title,text))
				{
					Gui_ShowMessage(playerid,title,text,GUI_BUTTON_BACK,CHARPANEL_INFO_WIDTH);

					if (!Gui_IsFlowCurrent(playerid,epoch))
					{
						pawn_call_public("CharPanel_OnClosed","d",playerid);
						return;
					}
				}
			}
		}
	}
}

forward CharPanel_OnOpened(playerid);

public CharPanel_OnOpened(playerid)
{
	return 1;
}

forward CharPanel_OnTab(playerid,tab);

public CharPanel_OnTab(playerid,tab)
{
	return 1;
}

forward CharPanel_OnGroups(playerid);

public CharPanel_OnGroups(playerid)
{
	return 1;
}

forward CharPanel_OnLedger(playerid);

public CharPanel_OnLedger(playerid)
{
	return 1;
}

forward CharPanel_OnClosed(playerid);

public CharPanel_OnClosed(playerid)
{
	return 1;
}

forward CharPanel_OpenDeferred(playerid);

public CharPanel_OpenDeferred(playerid)
{
	if (IsPlayerConnected(playerid) && Session_IsPlaying(playerid) && !Gui_IsBusy(playerid) && !Work_IsWorking(playerid))
	{
		CharPanel_Open(playerid);
	}

	return 1;
}

#include <pp-hooks>

hook OnPlayerKeyStateChange(playerid,KEY:newkeys,KEY:oldkeys)
{
	new KEY:both = KEY_SPRINT | KEY_WALK;

	if ((newkeys & both) != both || (oldkeys & both) == both || !Session_IsPlaying(playerid) || Gui_IsBusy(playerid) || Work_IsWorking(playerid) || Combat_IsInMode(playerid) || Mount_IsRiding(playerid))
	{
		return;
	}

	SetTimerEx("CharPanel_OpenDeferred",0,false,"d",playerid);
}
