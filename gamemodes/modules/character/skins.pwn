#define SKIN_NAME_LEN (24)
#define SKIN_LOOK_LEN (64)

enum E_SKIN_KIND
{
	SKIN_STARTER,
	SKIN_ROLE,
	SKIN_CHILD,
}

enum E_SKIN_ROW
{
	E_SKIN_MODEL,
	E_SKIN_BASE,
	E_SKIN_DFF[SKIN_NAME_LEN],
	E_SKIN_TXD[SKIN_NAME_LEN],
	E_SKIN_SEX,
	E_SKIN_KIND:E_SKIN_TYPE,
	E_SKIN_LOOK[SKIN_LOOK_LEN],
}

static const s_Skins[][E_SKIN_ROW] = {
	{20159, 133, "peasent41", "peasent41", 0, SKIN_STARTER, "con una túnica a rayas grises"},
	{20001, 133, "peasent42", "peasent42", 0, SKIN_STARTER, "con una larga bata marrón"},
	{20002, 133, "peasent2", "peasent2", 0, SKIN_STARTER, "en un jubón de piel"},
	{20003, 133, "peasent3", "peasent3", 0, SKIN_STARTER, "con un abrigo acolchado pálido"},
	{20004, 133, "peasent5", "peasent5", 0, SKIN_STARTER, "con una túnica gris y una capa roja"},
	{20005, 133, "peasent6", "peasent6", 0, SKIN_STARTER, "con una chaqueta acolchada de color marrón oscuro"},
	{20006, 133, "peasent8", "peasent8", 0, SKIN_STARTER, "con un chaleco verde y una gorra negra"},
	{20007, 133, "peasent9", "peasent9", 0, SKIN_STARTER, "con una túnica verde a cuadros"},
	{20008, 133, "peasent10", "peasent10", 0, SKIN_STARTER, "con una túnica azul y una capucha verde"},
	{20009, 133, "peasent11", "peasent11", 0, SKIN_STARTER, "con un abrigo largo negro"},
	{20010, 133, "peasent13", "peasent13", 0, SKIN_STARTER, "con una túnica ocre y un manto rojo"},
	{20011, 133, "peasent14", "peasent14", 0, SKIN_STARTER, "con una túnica blanca bordada"},
	{20012, 133, "fuckinpeasent", "fuckinpeasent", 0, SKIN_ROLE, "con una túnica roja y una gorra marrón"},
	{20013, 133, "oldasfuckpeasent", "oldasfuckpeasent", 0, SKIN_ROLE, "con un abrigo largo y monótono y una capucha"},
	{20014, 133, "peasent16", "peasent16", 0, SKIN_STARTER, "con un jubón de piel y pantalones azules"},
	{20015, 133, "peasent17", "peasent17", 0, SKIN_STARTER, "con el pelo rubio y un jubón de piel"},
	{20016, 133, "naked1", "naked1", 0, SKIN_ROLE, "desnudo hasta la cintura"},
	{20017, 133, "peasent22", "peasent22", 0, SKIN_STARTER, "en un delantal de cuero"},
	{20019, 133, "peasent24", "peasent24", 0, SKIN_STARTER, "con una túnica gris lisa"},
	{20020, 133, "peasent25", "peasent25", 0, SKIN_STARTER, "en una túnica verde"},
	{20021, 133, "peasent26", "peasent26", 0, SKIN_STARTER, "con barba, con un abrigo largo y monótono"},
	{20022, 133, "peasent27", "peasent27", 0, SKIN_STARTER, "con cabello largo y rubio, con una túnica roja"},
	{20023, 133, "peasent28", "peasent28", 0, SKIN_STARTER, "con una cota de malla y un abrigo largo"},
	{20024, 133, "kidpeasent", "kidpeasent", 0, SKIN_CHILD, "en una bata amarilla"},
	{20025, 133, "kidpeasent2", "kidpeasent2", 0, SKIN_CHILD, "con una camisa verde"},
	{20026, 133, "kidgirlpeasent1", "kidgirlpeasent1", 1, SKIN_CHILD, "con un vestido verde y un delantal blanco"},
	{20027, 133, "kidgirlpeasent2", "kidgirlpeasent2", 1, SKIN_CHILD, "con un vestido lila y un delantal blanco"},
	{20028, 133, "peasent29", "peasent29", 0, SKIN_STARTER, "con una túnica acolchada azul"},
	{20029, 133, "peasent30", "peasent30", 0, SKIN_STARTER, "en negro con una capa roja sobre los hombros"},
	{20030, 133, "peasent31", "peasent31", 0, SKIN_STARTER, "con un delantal de cuero y una gorra blanca"},
	{20031, 133, "survivor1", "survivor1", 0, SKIN_ROLE, "con una túnica marrón y una bufanda verde"},
	{20032, 133, "survivor2", "survivor2", 0, SKIN_ROLE, "en un tabardo verde monótono"},
	{20033, 133, "peasent32", "peasent32", 0, SKIN_STARTER, "en un tabardo azul"},
	{20034, 133, "peasent33", "peasent33", 0, SKIN_STARTER, "con un jubón rojo sobre una camisa blanca"},
	{20035, 133, "peasent34", "peasent34", 0, SKIN_STARTER, "con un jubón verde sobre una camisa blanca"},
	{20036, 133, "peasent35", "peasent35", 0, SKIN_STARTER, "con un abrigo oscuro ribeteado de piel"},
	{20037, 133, "peasent36", "peasent36", 0, SKIN_STARTER, "con una bata negra con capucha"},
	{20038, 133, "peasent37", "peasent37", 0, SKIN_STARTER, "con bigote rubio, con túnica azul"},
	{20039, 133, "peasent38", "peasent38", 0, SKIN_STARTER, "con un abrigo largo color oliva"},
	{20040, 133, "peasent39", "peasent39", 0, SKIN_STARTER, "con una túnica blanca y una capucha negra"},
	{20041, 133, "peasent40", "peasent40", 0, SKIN_STARTER, "con una chaqueta acolchada azul oscuro"},
	{20042, 133, "peasent43", "peasent43", 0, SKIN_STARTER, "con una chaqueta acolchada color canela"},
	{20043, 133, "peasent44", "peasent44", 0, SKIN_STARTER, "con una bata marrón con capucha"},
	{20044, 133, "peasent45", "peasent45", 0, SKIN_STARTER, "con barba roja, con túnica verde"},
	{20045, 133, "peasent46", "peasent46", 0, SKIN_STARTER, "con el pelo rojo, con una túnica marrón"},
	{20046, 133, "peasent47", "peasent47", 0, SKIN_STARTER, "con barba rubia, con túnica gris"},
	{20047, 133, "peasent48", "peasent48", 0, SKIN_STARTER, "con una túnica azul y una capa roja"},
	{20048, 133, "viking1", "viking1", 0, SKIN_ROLE, "desnudo hasta la cintura, con una barba rubia"},
	{20049, 133, "viking2", "viking2", 0, SKIN_ROLE, "con el pelo largo y rubio, con una cota de malla"},
	{20050, 133, "viking3", "viking3", 0, SKIN_ROLE, "con un chaleco de cuero marrón"},
	{20051, 133, "viking4", "viking4", 0, SKIN_ROLE, "con el pelo largo y rubio, con un chaleco acolchado"},
	{20052, 133, "viking5", "viking5", 0, SKIN_ROLE, "con la cabeza rapada y una cota de malla"},
	{20053, 133, "norman", "norman", 0, SKIN_ROLE, "en una camisa de malla corta"},
	{20054, 133, "norman2", "norman2", 0, SKIN_ROLE, "con una sobrevesta a rayas con una cruz negra"},
	{20055, 133, "norman3", "norman3", 0, SKIN_ROLE, "con una sobrevesta roja con un león dorado"},
	{20056, 133, "norman4", "norman4", 0, SKIN_ROLE, "con una cota de malla y una falda blanca"},
	{20057, 133, "norman5", "norman5", 0, SKIN_ROLE, "con una cota de malla con mangas rojas"},
	{20058, 133, "norman6", "norman6", 0, SKIN_ROLE, "con un jubón negro tachonado"},
	{20059, 133, "saxon1", "saxon1", 0, SKIN_ROLE, "en correo sobre una túnica verde"},
	{20060, 133, "saxon2", "saxon2", 0, SKIN_ROLE, "con una túnica verde oscuro"},
	{20061, 133, "saxon3", "saxon3", 0, SKIN_ROLE, "con un chaleco marrón sobre una túnica verde"},
	{20062, 133, "saxon4", "saxon4", 0, SKIN_ROLE, "con una cota de malla y una falda escocesa verde"},
	{20063, 133, "saxon5", "saxon5", 0, SKIN_ROLE, "con el pelo largo y rojo, con una túnica verde"},
	{20064, 133, "turkic", "turkic", 0, SKIN_ROLE, "con armadura laminar y faja roja"},
	{20065, 133, "turkic2", "turkic2", 0, SKIN_ROLE, "con armadura de escamas y una túnica verde"},
	{20066, 133, "turkic3", "turkic3", 0, SKIN_ROLE, "con una bata pálida forrada de piel"},
	{20067, 133, "turkic4", "turkic4", 0, SKIN_ROLE, "con un chaleco de escamas azul"},
	{20068, 133, "turkic5", "turkic5", 0, SKIN_ROLE, "con un abrigo marrón con capucha"},
	{20069, 133, "turkic6", "turkic6", 0, SKIN_ROLE, "con un jubón marrón y pantalones oscuros"},
	{20070, 133, "priest", "priest", 0, SKIN_ROLE, "con gorra negra y hábito gris"},
	{20071, 133, "priest2", "priest2", 0, SKIN_ROLE, "con un hábito gris con una cruz"},
	{20072, 133, "priest3", "priest3", 0, SKIN_ROLE, "con hábito marrón con una cruz"},
	{20073, 133, "priest4", "priest4", 0, SKIN_ROLE, "con una capa negra y una estola bordada"},
	{20080, 193, "woman1", "woman1", 1, SKIN_STARTER, "con un vestido marrón con capucha"},
	{20081, 193, "woman2", "woman2", 1, SKIN_STARTER, "con cabello rubio, con un vestido verde"},
	{20082, 191, "woman3", "woman3", 1, SKIN_STARTER, "con un vestido rosa y un delantal blanco"},
	{20083, 191, "woman4", "woman4", 1, SKIN_STARTER, "con un vestido verde con cuello azul"},
	{20084, 191, "woman5", "woman5", 1, SKIN_STARTER, "con una túnica gris y botas"},
	{20085, 130, "woman6", "woman6", 1, SKIN_STARTER, "con una falda roja y una blusa azul"},
	{20086, 193, "woman7", "woman7", 1, SKIN_STARTER, "con una túnica azul y botas"},
	{20087, 193, "woman8", "woman8", 1, SKIN_STARTER, "con un corpiño dorado y una falda oscura"},
	{20088, 133, "childboy1", "childboy1", 0, SKIN_CHILD, "con una bata rojiza"},
	{20089, 133, "childboy2", "childboy2", 0, SKIN_CHILD, "con camisa azul y pantalones oscuros"},
	{20090, 133, "childgirl1", "childgirl1", 1, SKIN_CHILD, "con un vestido rojo y un delantal blanco"},
	{20091, 133, "childgirl2", "childgirl2", 1, SKIN_CHILD, "con un vestido azul y un delantal blanco"},
	{20092, 130, "elderwoman1", "elderwoman1", 1, SKIN_ROLE, "con el pelo gris, con una falda rojiza"},
	{20093, 130, "elderwoman2", "elderwoman2", 1, SKIN_ROLE, "con una cofia de lino y una falda azul descolorida"},
	{20094, 130, "elderwoman3", "elderwoman3", 1, SKIN_ROLE, "con un pañuelo de lino y lana de color marrón grisáceo"},
	{20100, 133, "kingovernment", "kingovernment", 0, SKIN_ROLE, "con una bata larga estampada"},
	{20101, 133, "king2", "king2", 0, SKIN_ROLE, "con una túnica acolchada pálida y una capa roja"},
	{20102, 133, "pope", "pope", 0, SKIN_ROLE, "con túnicas blancas y mitra"},
	{20110, 133, "bandit1", "bandit1", 0, SKIN_ROLE, "con una túnica de piel peluda"},
	{20111, 133, "bandit2", "bandit2", 0, SKIN_ROLE, "con cabello largo y rubio, con una túnica gris"},
	{20112, 133, "bandit3", "bandit3", 0, SKIN_ROLE, "con pelo rojo, con un chaleco de piel"},
	{20113, 133, "bandit4", "bandit4", 0, SKIN_ROLE, "desnudo hasta la cintura, con barba negra"},
	{20114, 133, "bandit5", "bandit5", 0, SKIN_ROLE, "con el pelo rojo, desnudo hasta la cintura"},
	{20115, 133, "peasent49", "peasent49", 0, SKIN_STARTER, "con barba rubia, con una larga túnica marrón"},
	{20116, 133, "peasent50", "peasent50", 0, SKIN_STARTER, "con una túnica marrón y una capa azul"},
	{20117, 193, "womanpeasent9", "womanpeasent9", 1, SKIN_STARTER, "con un vestido largo rojo"},
	{20119, 133, "peasent51", "peasent51", 0, SKIN_STARTER, "con barba gris, delantal de cuero"},
	{20120, 133, "peasent52", "peasent52", 0, SKIN_STARTER, "con el pelo largo y castaño, con un delantal de cuero"},
	{20121, 133, "peasent53", "peasent53", 0, SKIN_STARTER, "con una sencilla túnica blanca"},
	{20122, 133, "peasent54", "peasent54", 0, SKIN_STARTER, "con una larga túnica negra"},
	{20123, 133, "peasent55", "peasent55", 0, SKIN_STARTER, "con un chaleco largo y monótono"},
	{20124, 133, "turkic7", "turkic7", 0, SKIN_ROLE, "con un abrigo largo marrón con discos plateados"},
	{20125, 133, "turkic8", "turkic8", 0, SKIN_ROLE, "con una bata ocre"},
	{20126, 133, "byz2", "byz2", 0, SKIN_ROLE, "con armadura de escamas y falda roja"},
	{20127, 133, "byz3", "byz3", 0, SKIN_ROLE, "con un chaleco acolchado pálido"},
	{20128, 133, "byz4", "byz4", 0, SKIN_ROLE, "en armadura de escamas blancas"},
	{20129, 133, "byz5", "byz5", 0, SKIN_ROLE, "con una túnica estampada roja y marrón"},
	{20130, 133, "byz6", "byz6", 0, SKIN_ROLE, "con una túnica marrón y una faja roja"},
	{20131, 133, "arab1", "arab1", 0, SKIN_ROLE, "con una bata a rayas verdes y un velo"},
	{20132, 133, "arab2", "arab2", 0, SKIN_ROLE, "con una larga túnica morada"},
	{20133, 133, "arab3", "arab3", 0, SKIN_ROLE, "con una bata gris y una gorra blanca"},
	{20134, 133, "arab4", "arab4", 0, SKIN_ROLE, "con una bata marrón a rayas"},
	{20135, 133, "Arab6", "Arab6", 0, SKIN_ROLE, "con una larga bata blanca"},
	{20136, 133, "Arab7", "Arab7", 0, SKIN_ROLE, "con un abrigo largo verde"},
	{20137, 133, "Arab8", "Arab8", 0, SKIN_ROLE, "con una camisa a escala y una falda oscura"},
	{20138, 133, "arab9", "arab9", 0, SKIN_ROLE, "en armadura de escamas de bronce"},
	{20139, 133, "arab10", "arab10", 0, SKIN_ROLE, "con una túnica blanca y una faja roja"},
	{20140, 133, "arab11", "arab11", 0, SKIN_ROLE, "con un abrigo largo negro con adornos dorados"},
	{20141, 133, "nwarlord", "nwarlord", 0, SKIN_ROLE, "con una sobrevesta negra con un león dorado"},
	{20142, 133, "knight1", "knight1", 0, SKIN_ROLE, "con una sobrevesta roja con cruces blancas"},
	{20143, 133, "knight2", "knight2", 0, SKIN_ROLE, "con una sobrevesta negra con una cruz blanca"},
	{20144, 133, "knight3", "knight3", 0, SKIN_ROLE, "con una sobrevesta blanca con una cruz negra"},
	{20145, 133, "knight4", "knight4", 0, SKIN_ROLE, "con una sobrevesta roja con leones dorados"},
	{20146, 133, "knight4helmet", "knight4", 0, SKIN_ROLE, "con un gran yelmo y una sobrevesta roja"},
	{20147, 133, "knight5", "knight5", 0, SKIN_ROLE, "con una sobrevesta blanca con una cruz dorada"},
	{20148, 133, "gaelic1", "gaelic1", 0, SKIN_ROLE, "con una sobrevesta pálida sobre el correo"},
	{20149, 133, "gaelic3", "gaelic3", 0, SKIN_ROLE, "con un abrigo marrón con tachuelas"},
	{20150, 133, "gaelic4", "gaelic4", 0, SKIN_ROLE, "con el pelo rojo y una falda escocesa"},
	{20151, 133, "gaelic5", "gaelic5", 0, SKIN_ROLE, "con cabello rubio, con una falda escocesa"},
	{20152, 133, "gaelic6", "gaelic6", 0, SKIN_ROLE, "con pelo largo y oscuro, con una falda escocesa"},
	{20153, 133, "gaelic7", "gaelic7", 0, SKIN_ROLE, "con una larga túnica azul y una faja a cuadros"},
	{20154, 133, "viking7", "viking7", 0, SKIN_ROLE, "desnudo hasta la cintura, en pieles"},
	{20155, 133, "set1", "set1", 0, SKIN_ROLE, "en correo con un cuello de piel marrón"},
	{20156, 133, "set2", "set2", 0, SKIN_ROLE, "en correo con mangas rojas"},
	{20157, 133, "set11", "set11", 0, SKIN_ROLE, "en correo con un cuello de piel gris"},
	{20158, 133, "set22", "set22", 0, SKIN_ROLE, "en correo con mangas azules"},
	{21200, 193, "survivorgirl", "survivorgirl", 1, SKIN_ROLE, "con un abrigo largo negro"}
};

static const s_SkinsRetired[][2] = {
	{20018, 20045},
	{20103, 20009},
	{20104, 20021},
	{21201, 20121}
};

stock Skins_GetCount()
{
	return sizeof(s_Skins);
}

stock Skins_GetModel(index)
{
	if (index < 0 || index >= sizeof(s_Skins))
	{
		return 0;
	}

	return s_Skins[index][E_SKIN_MODEL];
}

stock Skins_Resolve(modelid)
{
	for (new i = 0; i < sizeof(s_SkinsRetired); i++)
	{
		if (s_SkinsRetired[i][0] == modelid)
		{
			return s_SkinsRetired[i][1];
		}
	}

	return modelid;
}

stock Skins_GetGuard()
{
    return 20146;
}

stock Skins_GetRetiredCount()
{
	return sizeof(s_SkinsRetired);
}

stock Skins_GetRetired(index)
{
	return index >= 0 && index < sizeof(s_SkinsRetired) ? s_SkinsRetired[index][0] : 0;
}

stock Skins_AddRetireMigration()
{
	new sql[320], ids[64], part[32];
	strcopy(sql,"UPDATE characters SET skin = CASE skin");

	for (new i = 0; i < sizeof(s_SkinsRetired); i++)
	{
		format(part,sizeof(part)," WHEN %d THEN %d",s_SkinsRetired[i][0],s_SkinsRetired[i][1]);
		strcat(sql,part);
		format(part,sizeof(part),"%s%d",i > 0 ? (",") : (""),s_SkinsRetired[i][0]);
		strcat(ids,part);
	}

	format(part,sizeof(part)," END WHERE skin IN (");
	strcat(sql,part);
	strcat(sql,ids);
	strcat(sql,")");
	Migration_Add("character-skins-retired-1",sql);
}

stock bool:Skins_IsModel(modelid)
{
	for (new i = 0; i < sizeof(s_Skins); i++)
	{
		if (s_Skins[i][E_SKIN_MODEL] == modelid)
		{
			return true;
		}
	}

	return false;
}

stock bool:Skins_GetLook(modelid,dest[],size = sizeof(dest))
{
	modelid = Skins_Resolve(modelid);

	for (new i = 0; i < sizeof(s_Skins); i++)
	{
		if (s_Skins[i][E_SKIN_MODEL] == modelid)
		{
			strcopy(dest,s_Skins[i][E_SKIN_LOOK],size);
			return true;
		}
	}

	dest[0] = EOS;
	return false;
}

stock bool:Skins_IsStarter(modelid,sex)
{
	for (new i = 0; i < sizeof(s_Skins); i++)
	{
		if (s_Skins[i][E_SKIN_MODEL] == modelid)
		{
			return s_Skins[i][E_SKIN_TYPE] == SKIN_STARTER && s_Skins[i][E_SKIN_SEX] == sex;
		}
	}

	return false;
}

stock Skins_GetStarter(sex,nth)
{
	new seen = 0;
	for (new i = 0; i < sizeof(s_Skins); i++)
	{
		if (s_Skins[i][E_SKIN_TYPE] != SKIN_STARTER || s_Skins[i][E_SKIN_SEX] != sex)
		{
			continue;
		}

		if (seen++ == nth)
		{
			return s_Skins[i][E_SKIN_MODEL];
		}
	}

	return 0;
}

stock Skins_CountStarter(sex)
{
	new count = 0;
	for (new i = 0; i < sizeof(s_Skins); i++)
	{
		if (s_Skins[i][E_SKIN_TYPE] == SKIN_STARTER && s_Skins[i][E_SKIN_SEX] == sex)
		{
			count++;
		}
	}

	return count;
}

#include <pp-hooks>

hook Models_OnRegister()
{
	new dff[40], txd[40];
	for (new i = 0; i < sizeof(s_Skins); i++)
	{
		format(dff,sizeof(dff),"peds/%s.dff",s_Skins[i][E_SKIN_DFF]);
		format(txd,sizeof(txd),"peds/%s.txd",s_Skins[i][E_SKIN_TXD]);
		Models_AddSkin(s_Skins[i][E_SKIN_MODEL],dff,txd,s_Skins[i][E_SKIN_BASE]);
	}

	for (new r = 0; r < sizeof(s_SkinsRetired); r++)
	{
		for (new i = 0; i < sizeof(s_Skins); i++)
		{
			if (s_Skins[i][E_SKIN_MODEL] == s_SkinsRetired[r][1])
			{
				format(dff,sizeof(dff),"peds/%s.dff",s_Skins[i][E_SKIN_DFF]);
				format(txd,sizeof(txd),"peds/%s.txd",s_Skins[i][E_SKIN_TXD]);
				Models_AddSkin(s_SkinsRetired[r][0],dff,txd,s_Skins[i][E_SKIN_BASE]);
			}
		}
	}
}
