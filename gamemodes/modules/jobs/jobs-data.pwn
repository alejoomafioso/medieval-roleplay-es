#define JOB_NAME_LEN (24)

enum
{
	TRADE_FARMING = 0,
	TRADE_WATER,
	TRADE_ORCHARD,
	TRADE_HERDSMAN,
	TRADE_BUTCHER,
	TRADE_MILLER,
	TRADE_BAKER,
	TRADE_BREWER,
	TRADE_BEEKEEPER,
	TRADE_TAVERN,
	TRADE_WOODCUTTING,
	TRADE_MINING,
	TRADE_SMITH,
	TRADE_CARPENTER,
	TRADE_TAILOR,
	TRADE_POTTER,
	TRADE_HERBALIST,
	TRADE_PHYSICIAN,
	TRADE_FAITH,
	TRADE_HUNTING,
	TRADE_CHANDLER,
	TRADE_FISHING,
	TRADE_SCRIBE,
	TRADE_MERCHANT,
	TRADE_COUNT,
}

#define TRADE_NONE (-1)

enum
{
	RUNG_PEASANT = 0,
	RUNG_CRAFTSMAN,
	RUNG_BURGHER,
	RUNG_NOBLE,
	RUNG_COUNT,
}

enum E_TRADE_DEF
{
	E_TRADE_DEF_NAME[JOB_NAME_LEN],
}

enum E_OCCUPATION_DEF
{
	E_OCCUPATION_DEF_NAME[JOB_NAME_LEN],
	E_OCCUPATION_DEF_RUNG,
	E_OCCUPATION_DEF_TRADE,
}

static const s_TradeDefs[TRADE_COUNT][E_TRADE_DEF] = {
	{"Agricultura"},
	{"Acarreo de agua"},
	{"Huertos"},
	{"Pastoreo"},
	{"Carnicería"},
	{"Molinería"},
	{"Panadería"},
	{"Cervecería"},
	{"Apicultura"},
	{"Cocina"},
	{"Tala"},
	{"Minería"},
	{"Herrería"},
	{"Carpintería"},
	{"Sastrería"},
	{"Alfarería"},
	{"Herbolaria"},
	{"Medicina"},
	{"Fe"},
	{"Caza"},
	{"Cerería"},
	{"Pesca"},
	{"Escritura"},
	{"Comercio"}
};

enum
{
	OCCUPATION_FARMHAND = 0,
	OCCUPATION_KITCHEN_HAND,
	OCCUPATION_APPRENTICE,
	OCCUPATION_NOVICE,
	OCCUPATION_RECRUIT,
	OCCUPATION_WATER_CARRIER,
	OCCUPATION_HERD_BOY,
	OCCUPATION_DIGGER,
	OCCUPATION_TOWN_CRIER,
	OCCUPATION_FARMER,
	OCCUPATION_ORCHARD_KEEPER,
	OCCUPATION_HERDSMAN,
	OCCUPATION_BEEKEEPER,
	OCCUPATION_BUTCHER,
	OCCUPATION_CHANDLER,
	OCCUPATION_SCRIBE,
	OCCUPATION_BAKER,
	OCCUPATION_MILLER,
	OCCUPATION_BREWER,
	OCCUPATION_SMITH,
	OCCUPATION_CARPENTER,
	OCCUPATION_TAILOR,
	OCCUPATION_POTTER,
	OCCUPATION_FORESTER,
	OCCUPATION_CHARCOAL_BURNER,
	OCCUPATION_MINER,
	OCCUPATION_FISHERMAN,
	OCCUPATION_HERBALIST,
	OCCUPATION_HUNTER,
	OCCUPATION_MASON,
	OCCUPATION_THATCHER,
	OCCUPATION_INNKEEPER,
	OCCUPATION_MERCHANT,
	OCCUPATION_PHYSICIAN,
	OCCUPATION_PRIEST,
	OCCUPATION_MONK,
	OCCUPATION_GUARD,
	OCCUPATION_COUNT_TITLE,
	OCCUPATION_DUKE,
	OCCUPATION_BISHOP,
	OCCUPATION_COUNT,
}

static const s_OccupationDefs[OCCUPATION_COUNT][E_OCCUPATION_DEF] = {
	{"Jornalero", RUNG_PEASANT, TRADE_FARMING},
	{"Ayudante de cocina", RUNG_PEASANT, TRADE_TAVERN},
	{"Aprendiz", RUNG_PEASANT, TRADE_SMITH},
	{"Novicio", RUNG_PEASANT, TRADE_FAITH},
	{"Recluta", RUNG_PEASANT, TRADE_NONE},
	{"Aguador", RUNG_PEASANT, TRADE_WATER},
	{"Zagal", RUNG_PEASANT, TRADE_HERDSMAN},
	{"Cavador", RUNG_PEASANT, TRADE_MINING},
	{"Pregonero", RUNG_PEASANT, TRADE_NONE},
	{"Granjero", RUNG_CRAFTSMAN, TRADE_FARMING},
	{"Hortelano", RUNG_CRAFTSMAN, TRADE_ORCHARD},
	{"Pastor", RUNG_CRAFTSMAN, TRADE_HERDSMAN},
	{"Apicultor", RUNG_CRAFTSMAN, TRADE_BEEKEEPER},
	{"Carnicero", RUNG_CRAFTSMAN, TRADE_BUTCHER},
	{"Cerero", RUNG_CRAFTSMAN, TRADE_CHANDLER},
	{"Escriba", RUNG_CRAFTSMAN, TRADE_SCRIBE},
	{"Panadero", RUNG_CRAFTSMAN, TRADE_BAKER},
	{"Molinero", RUNG_CRAFTSMAN, TRADE_MILLER},
	{"Cervecero", RUNG_CRAFTSMAN, TRADE_BREWER},
	{"Herrero", RUNG_CRAFTSMAN, TRADE_SMITH},
	{"Carpintero", RUNG_CRAFTSMAN, TRADE_CARPENTER},
	{"Sastre", RUNG_CRAFTSMAN, TRADE_TAILOR},
	{"Alfarero", RUNG_CRAFTSMAN, TRADE_POTTER},
	{"Guardabosques", RUNG_CRAFTSMAN, TRADE_WOODCUTTING},
	{"Carbonero", RUNG_CRAFTSMAN, TRADE_WOODCUTTING},
	{"Minero", RUNG_CRAFTSMAN, TRADE_MINING},
	{"Pescador", RUNG_CRAFTSMAN, TRADE_FISHING},
	{"Herbolario", RUNG_CRAFTSMAN, TRADE_HERBALIST},
	{"Cazador", RUNG_CRAFTSMAN, TRADE_HUNTING},
	{"Albañil", RUNG_CRAFTSMAN, TRADE_MINING},
	{"Techador", RUNG_CRAFTSMAN, TRADE_CARPENTER},
	{"Tabernero", RUNG_BURGHER, TRADE_TAVERN},
	{"Mercader", RUNG_BURGHER, TRADE_MERCHANT},
	{"Médico", RUNG_BURGHER, TRADE_PHYSICIAN},
	{"Sacerdote", RUNG_BURGHER, TRADE_FAITH},
	{"Monje", RUNG_BURGHER, TRADE_FAITH},
	{"Guardia", RUNG_BURGHER, TRADE_NONE},
	{"Conde", RUNG_NOBLE, TRADE_NONE},
	{"Duque", RUNG_NOBLE, TRADE_NONE},
	{"Obispo", RUNG_NOBLE, TRADE_FAITH}
};

stock bool:Trade_IsValid(trade)
{
	return trade >= 0 && trade < TRADE_COUNT;
}

stock Trade_GetName(trade,dest[],size = sizeof(dest))
{
	if (!Trade_IsValid(trade))
	{
		strcopy(dest,"Sin oficio",size);
		return;
	}

	strcopy(dest,s_TradeDefs[trade][E_TRADE_DEF_NAME],size);
}

stock bool:Occupation_IsValid(occupation)
{
	return occupation >= 0 && occupation < OCCUPATION_COUNT;
}

stock Occupation_GetName(occupation,dest[],size = sizeof(dest))
{
	if (!Occupation_IsValid(occupation))
	{
		strcopy(dest,"Nadie",size);
		return;
	}

	strcopy(dest,s_OccupationDefs[occupation][E_OCCUPATION_DEF_NAME],size);
}

stock Occupation_GetRung(occupation)
{
	return Occupation_IsValid(occupation) ? s_OccupationDefs[occupation][E_OCCUPATION_DEF_RUNG] : -1;
}

stock Occupation_GetTrade(occupation)
{
	return Occupation_IsValid(occupation) ? s_OccupationDefs[occupation][E_OCCUPATION_DEF_TRADE] : TRADE_NONE;
}

stock Occupation_FindByName(const name[])
{
	for (new i = 0; i < OCCUPATION_COUNT; i++)
	{
		if (!strcmp(s_OccupationDefs[i][E_OCCUPATION_DEF_NAME],name,true))
		{
			return i;
		}
	}

	return -1;
}
