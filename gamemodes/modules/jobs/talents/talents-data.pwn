#define TALENT_KEY_LEN (16)
#define TALENT_NAME_LEN (40)
#define TALENT_ROOT_KEY "campfire"
#define TALENT_MINUTES_PER_POINT (30)
#define TALENT_LEVEL_BASE (2)
#define TALENT_LEVEL_PER_NODE (2)
#define TALENT_LEVEL_MAX (10)
#define TALENT_FIRST_COST (2)
#define TALENT_NODE_MAX (48)
#define TALENT_REVEALS_LEN (48)

enum E_TALENT_NODE_DEF
{
	E_TALENT_NODE_DEF_KEY[TALENT_KEY_LEN],
	E_TALENT_NODE_DEF_NAME[TALENT_NAME_LEN],
	E_TALENT_NODE_DEF_TRADE,
	E_TALENT_NODE_DEF_PARENT[TALENT_KEY_LEN],
	E_TALENT_NODE_DEF_REVEALS[TALENT_REVEALS_LEN],
}

static const s_TalentNodeDefs[][E_TALENT_NODE_DEF] = {
	{"campfire", "Fogata", TRADE_TAVERN, "", ""},
	{"hearth", "Hogar", TRADE_TAVERN, "campfire", ""},
	{"table", "Mesa de servicio", TRADE_TAVERN, "hearth", ""},
	{"smokehouse", "Ahumadero", TRADE_FISHING, "hearth", ""},
	{"well", "Pozo", TRADE_WATER, "campfire", ""},
	{"quern", "Molino de mano", TRADE_BAKER, "campfire", ""},
	{"oven", "Horno", TRADE_BAKER, "quern", ""},
	{"mill", "Muelas de molino", TRADE_MILLER, "quern", ""},
	{"vat", "Cuba", TRADE_BREWER, "hearth", ""},
	{"press", "Prensa", TRADE_BREWER, "vat", ""},
	{"block", "Bloque de cortar", TRADE_WOODCUTTING, "campfire", ""},
	{"clamp", "Carbonera", TRADE_WOODCUTTING, "block", ""},
	{"bench", "Banco de trabajo", TRADE_CARPENTER, "block", ""},
	{"hook", "Gancho para colgar", TRADE_BUTCHER, "block", ""},
	{"loom", "Telar", TRADE_TAILOR, "bench", ""},
	{"frame", "Marco de pergamino", TRADE_SCRIBE, "bench", ""},
	{"desk", "Escritorio del escribano", TRADE_SCRIBE, "frame", ""},
	{"henhouse", "Gallinero", TRADE_FARMING, "bench", ""},
	{"skep", "Colmena de paja", TRADE_BEEKEEPER, "bench", ""},
	{"herbalist", "Mesa de herbolario", TRADE_HERBALIST, "campfire", ""},
	{"churn", "Mantequera", TRADE_HERDSMAN, "bench", ""},
	{"cheese_press", "Prensa de queso", TRADE_HERDSMAN, "churn", ""},
	{"stall", "Puesto en el mercado", TRADE_MERCHANT, "bench", ""},
	{"herald", "Mesa del heraldo", TRADE_MERCHANT, "stall", ""},
	{"forge", "Forja", TRADE_SMITH, "hearth", ""},
	{"anvil", "Yunque", TRADE_SMITH, "forge", ""},
	{"bloomery", "Horno de fundición", TRADE_SMITH, "anvil", ""},
	{"wheel", "Torno de alfarero", TRADE_POTTER, "campfire", ""},
	{"kiln", "Horno cerámico", TRADE_POTTER, "wheel", ""},
	{"altar", "Altar", TRADE_FAITH, "campfire", ""},
	{"eye_wood", "Ojo de leñador", TRADE_WOODCUTTING, "block", "Tronco, tocón, ganancia inesperada"},
	{"eye_herbs", "Ojo de herbolario", TRADE_HERBALIST, "campfire", "Hierbas, arbusto frutal"},
	{"eye_stone", "Ojo de prospector", TRADE_MINING, "campfire", "afloramiento, costura"},
	{"eye_earth", "Ojo de excavador", TRADE_POTTER, "wheel", "Claypit,suelo,bog"},
	{"eye_bees", "Ojo de apicultor", TRADE_BEEKEEPER, "skep", "colmena, enjambre"}
};

stock Talent_GetNodeCount()
{
	return sizeof(s_TalentNodeDefs);
}

stock bool:Talent_IsValidNode(node)
{
	return node >= 0 && node < sizeof(s_TalentNodeDefs);
}

stock Talent_FindNode(const key[])
{
	for (new i = 0;i < sizeof(s_TalentNodeDefs);i++)
	{
		if (strcmp(s_TalentNodeDefs[i][E_TALENT_NODE_DEF_KEY],key) == 0)
		{
			return i;
		}
	}

	return -1;
}

stock Talent_GetNodeKey(node,dest[],size = sizeof(dest))
{
	dest[0] = EOS;

	if (Talent_IsValidNode(node))
	{
		strcopy(dest,s_TalentNodeDefs[node][E_TALENT_NODE_DEF_KEY],size);
	}
}

stock Talent_GetNodeName(node,dest[],size = sizeof(dest))
{
	dest[0] = EOS;

	if (Talent_IsValidNode(node))
	{
		strcopy(dest,s_TalentNodeDefs[node][E_TALENT_NODE_DEF_NAME],size);
	}
}

stock Talent_GetNodeTrade(node)
{
	return Talent_IsValidNode(node) ? s_TalentNodeDefs[node][E_TALENT_NODE_DEF_TRADE] : TRADE_NONE;
}

stock bool:Talent_IsStationNode(node)
{
	return Talent_IsValidNode(node) && s_TalentNodeDefs[node][E_TALENT_NODE_DEF_REVEALS][0] == EOS;
}

stock Talent_GetStationNodeCount()
{
	new count = 0;

	for (new i = 0;i < sizeof(s_TalentNodeDefs);i++)
	{
		if (s_TalentNodeDefs[i][E_TALENT_NODE_DEF_REVEALS][0] == EOS)
		{
			count++;
		}
	}

	return count;
}

stock Talent_GetNodeReveals(node,dest[],size = sizeof(dest))
{
	dest[0] = EOS;

	if (Talent_IsValidNode(node))
	{
		strcopy(dest,s_TalentNodeDefs[node][E_TALENT_NODE_DEF_REVEALS],size);
	}
}

stock bool:Talent_NodeReveals(node,const kind[])
{
	if (!Talent_IsValidNode(node) || kind[0] == EOS)
	{
		return false;
	}

	new length = strlen(kind), position = -1;

	while ((position = strfind(s_TalentNodeDefs[node][E_TALENT_NODE_DEF_REVEALS],kind,false,position + 1)) != -1)
	{
		new after = s_TalentNodeDefs[node][E_TALENT_NODE_DEF_REVEALS][position + length];

		if ((position == 0 || s_TalentNodeDefs[node][E_TALENT_NODE_DEF_REVEALS][position - 1] == ',') && (after == EOS || after == ','))
		{
			return true;
		}
	}

	return false;
}

stock bool:Talent_IsKindHidden(const kind[])
{
	for (new i = 0;i < sizeof(s_TalentNodeDefs);i++)
	{
		if (Talent_NodeReveals(i,kind))
		{
			return true;
		}
	}

	return false;
}

stock Talent_GetNodeParent(node)
{
	return Talent_IsValidNode(node) && s_TalentNodeDefs[node][E_TALENT_NODE_DEF_PARENT][0] != EOS ? Talent_FindNode(s_TalentNodeDefs[node][E_TALENT_NODE_DEF_PARENT]) : -1;
}

stock bool:Talent_IsFreeNode(node)
{
	return Talent_IsValidNode(node) && strcmp(s_TalentNodeDefs[node][E_TALENT_NODE_DEF_KEY],TALENT_ROOT_KEY) == 0;
}
