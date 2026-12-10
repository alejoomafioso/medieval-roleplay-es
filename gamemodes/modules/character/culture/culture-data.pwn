#define CULTURE_NAME_LEN (24)
#define CULTURE_GROUP_COUNT (22)
#define CULTURE_COUNT (86)
#define CULTURE_DEFAULT (0)
#define LANGUAGE_COMMON (0)
#define LANGUAGE_COUNT (CULTURE_GROUP_COUNT + 1)
#define LANGUAGE_COMMON_COLOUR (0xD8CCB2FF)

enum E_CULTURE_GROUP_ROW
{
	E_CULTURE_GROUP_NAME[CULTURE_NAME_LEN],
	E_CULTURE_GROUP_COLOUR,
}

static const s_CultureGroups[CULTURE_GROUP_COUNT][E_CULTURE_GROUP_ROW] = {
	{"Germánico del norte", 0x3D6DBAFF},
	{"Germánico central", 0x6E61BAFF},
	{"Germánico occidental", 0x9E3636FF},
	{"Latín", 0xBAA830FF},
	{"Ibérico", 0xEBD444FF},
	{"Bizantino", 0xAC65DBFF},
	{"Celta", 0x6DB2DEFF},
	{"Finno Úgric", 0x88D466FF},
	{"Báltico", 0xAFBF73FF},
	{"Altaico", 0xD1A952FF},
	{"Árabe", 0x48BD39FF},
	{"Eslavo oriental", 0x8DAD63FF},
	{"Eslavo occidental", 0x63AD75FF},
	{"Eslavo del sur", 0xA16767FF},
	{"Magiar", 0x72A167FF},
	{"Iraní", 0x9BB531FF},
	{"Africano", 0x8E9963FF},
	{"Israelita", 0xC272B9FF},
	{"Indoario", 0xB53512FF},
	{"Dravidiano", 0xE3A92DFF},
	{"Tibetano birmano", 0xED7E1CFF},
	{"Chino", 0xD93B3BFF}
};

enum E_CULTURE_ROW
{
	E_CULTURE_GROUP,
	E_CULTURE_NAME[CULTURE_NAME_LEN],
	E_CULTURE_COLOUR,
}

static const s_Cultures[CULTURE_COUNT][E_CULTURE_ROW] = {
	{0, "Sueco", 0x3D6DBAFF},
	{0, "Noruego", 0x3662A7FF},
	{0, "Danés", 0x305794FF},
	{1, "Alemán", 0x7C70C0FF},
	{2, "Ingles", 0xB15E5EFF},
	{2, "Frisón", 0x8E3030FF},
	{2, "Holandés", 0x7E2B2BFF},
	{3, "Francés", 0xC7B959FF},
	{3, "Normando", 0xC0B044FF},
	{3, "Italiano", 0xA7972BFF},
	{3, "Occitano", 0x948626FF},
	{3, "Romano", 0x827521FF},
	{4, "Vasco", 0xF3E58EFF},
	{4, "Castellano", 0xEFDC69FF},
	{4, "Catalán", 0xEBD444FF},
	{4, "Portugués", 0xD3BE3DFF},
	{5, "Armenio", 0xBC83E2FF},
	{5, "Griego", 0xB474DEFF},
	{5, "Alan", 0x9A5AC5FF},
	{5, "Georgiano", 0x8950AFFF},
	{5, "Asirio", 0x784699FF},
	{6, "Irlandés", 0x8AC1E4FF},
	{6, "Escocés", 0x7BB9E1FF},
	{6, "Galés", 0x62A0C7FF},
	{6, "Bretón", 0x578EB1FF},
	{7, "Finlandés", 0x9FDC84FF},
	{7, "Sami", 0x93D875FF},
	{7, "Estonio", 0x7ABE5BFF},
	{7, "Komi", 0x6CA951FF},
	{7, "Janti", 0x5F9447FF},
	{7, "Nenets", 0x517F3DFF},
	{7, "Mordvin", 0x446A33FF},
	{8, "Lettigalliano", 0xAFBF73FF},
	{8, "Lituano", 0x9DAB67FF},
	{8, "Prusiano", 0x8C985CFF},
	{9, "Turco", 0xDEC285FF},
	{9, "Cumano", 0xD5B163FF},
	{9, "Bolgar", 0xBC9849FF},
	{9, "Karluk", 0x927639FF},
	{9, "Kirguís", 0x8A7445FF},
	{9, "Uigur", 0x7D6531FF},
	{9, "Mongol", 0x705A2CFF},
	{9, "Kitán", 0x645027FF},
	{9, "Jürchen", 0x574622FF},
	{10, "Beduino", 0x6CCA60FF},
	{10, "Bereber", 0x5AC34CFF},
	{10, "Levantino", 0x48BD39FF},
	{10, "Egipcio", 0x40AA33FF},
	{10, "Andaluz", 0x39972DFF},
	{11, "Ruso", 0x98B572FF},
	{11, "Volinia", 0x708A4FFF},
	{12, "Pomerania", 0x82BD90FF},
	{12, "Bohemio", 0x72B582FF},
	{12, "Polaco", 0x63AD75FF},
	{13, "Croata", 0xAA7676FF},
	{13, "Serbio", 0xA16767FF},
	{13, "Valaco", 0x905C5CFF},
	{13, "Búlgaro", 0x805252FF},
	{14, "Húngaro", 0x72A167FF},
	{15, "Persa", 0xB9CB6EFF},
	{15, "Kurdo", 0x9BB531FF},
	{15, "Afgano", 0x8BA22CFF},
	{15, "Baluchi", 0x7C9027FF},
	{16, "Etíope", 0x99A372FF},
	{16, "Somalí", 0x8E9963FF},
	{16, "Nubio", 0x7F8959FF},
	{16, "Mandé", 0x717A4FFF},
	{17, "Asquenazí", 0xCE8EC7FF},
	{17, "Sefardí", 0xC272B9FF},
	{18, "Bengalí", 0xD28570FF},
	{18, "Oriya", 0xCB7159FF},
	{18, "Asamés", 0xC35D41FF},
	{18, "Indostaní", 0xBC4929FF},
	{18, "Gujarati", 0xB53512FF},
	{18, "Panyabí", 0xA22F10FF},
	{18, "Rajput", 0x902A0EFF},
	{18, "Sindhi", 0x7E250CFF},
	{18, "Marathi", 0x6C1F0AFF},
	{18, "Cingalés", 0x5A1A09FF},
	{18, "Nepalí", 0x481507FF},
	{19, "Tamil", 0xE5B142FF},
	{19, "Telugu", 0xE3A92DFF},
	{19, "Canarés", 0xCC9828FF},
	{20, "Bodpa", 0xEE8A32FF},
	{20, "Tangut", 0xED7E1CFF},
	{21, "Han", 0xD93B3BFF}
};

stock bool:Culture_IsValid(culture)
{
	return culture >= 0 && culture < CULTURE_COUNT;
}

stock bool:Culture_IsValidGroup(group)
{
	return group >= 0 && group < CULTURE_GROUP_COUNT;
}

stock Culture_GetGroup(culture)
{
	return Culture_IsValid(culture) ? s_Cultures[culture][E_CULTURE_GROUP] : 0;
}

stock Culture_GetName(culture,dest[],size = sizeof(dest))
{
	if (!Culture_IsValid(culture))
	{
		dest[0] = EOS;
		return;
	}

	strcopy(dest,s_Cultures[culture][E_CULTURE_NAME],size);
}

stock Culture_GetColour(culture)
{
	return Culture_IsValid(culture) ? s_Cultures[culture][E_CULTURE_COLOUR] : LANGUAGE_COMMON_COLOUR;
}

stock Culture_GetGroupName(group,dest[],size = sizeof(dest))
{
	if (!Culture_IsValidGroup(group))
	{
		dest[0] = EOS;
		return;
	}

	strcopy(dest,s_CultureGroups[group][E_CULTURE_GROUP_NAME],size);
}

stock Culture_GetGroupColour(group)
{
	return Culture_IsValidGroup(group) ? s_CultureGroups[group][E_CULTURE_GROUP_COLOUR] : LANGUAGE_COMMON_COLOUR;
}

stock Culture_CountInGroup(group)
{
	new count = 0;

	for (new i = 0;i < CULTURE_COUNT;i++)
	{
		if (s_Cultures[i][E_CULTURE_GROUP] == group)
		{
			count++;
		}
	}

	return count;
}

stock Culture_GetFromGroup(group,index)
{
	for (new i = 0,seen = 0;i < CULTURE_COUNT;i++)
	{
		if (s_Cultures[i][E_CULTURE_GROUP] != group)
		{
			continue;
		}

		if (seen++ == index)
		{
			return i;
		}
	}

	return -1;
}

stock bool:Language_IsValid(language)
{
	return language >= LANGUAGE_COMMON && language < LANGUAGE_COUNT;
}

stock Language_GetNative(culture)
{
	return Culture_GetGroup(culture) + 1;
}

stock Language_GetName(language,dest[],size = sizeof(dest))
{
	if (language == LANGUAGE_COMMON || !Language_IsValid(language))
	{
		strcopy(dest,"Común",size);
		return;
	}

	Culture_GetGroupName(language - 1,dest,size);
}

stock Language_GetColour(language)
{
	return (language == LANGUAGE_COMMON || !Language_IsValid(language)) ? LANGUAGE_COMMON_COLOUR : Culture_GetGroupColour(language - 1);
}
