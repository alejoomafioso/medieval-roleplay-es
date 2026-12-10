#define REALM_COUNTY (1)
#define REALM_VACANT_DAYS (7)
#define REALM_LEVY_COIN_PERCENT (20)
#define REALM_LEVY_GRAIN_PERCENT (10)
#define REALM_VILLAGES (3)
#define REALM_KEY_LEN (32)
#define REALM_DECREES_MAX (24)
#define REALM_DECREE_TEXT (144)

enum
{
	REALM_POLICY_SALES_TAX,
	REALM_POLICY_STRIP_RENT,
	REALM_POLICY_TITHE,
	REALM_POLICY_PETITION_CRAFT,
	REALM_POLICY_PETITION_HIGH,
	REALM_POLICY_STALL_FEE,
	REALM_POLICY_MULTURE,
	REALM_POLICY_LICENCE,
	REALM_POLICY_LAND_TAX,
	REALM_POLICY_WOLF_BOUNTY,
	REALM_POLICY_CURFEW,
	REALM_POLICY_LIGHT_LAW,
	REALM_POLICY_FINE_SCALE,
	REALM_POLICY_PILLORY_MINUTES,
	REALM_POLICY_WEAPONS,
	REALM_POLICY_SUMPTUARY,
	REALM_POLICY_TOLL,
	REALM_POLICY_BANISHMENT,
	REALM_POLICY_PROTECTED,
	REALM_POLICY_CLOSED_SEASONS,
	REALM_POLICY_COUNT,
}

enum
{
	REALM_GROUP_MONEY,
	REALM_GROUP_RIGHTS,
	REALM_GROUP_LAW,
	REALM_GROUP_SOCIETY,
	REALM_GROUP_COUNT,
}

enum E_REALM_POLICY_DEF
{
	E_RP_KEY[REALM_KEY_LEN],
	E_RP_NAME[64],
	E_RP_GROUP,
	E_RP_DEFAULT,
	E_RP_MIN,
	E_RP_MAX,
	E_RP_STEP,
	E_RP_UNIT[20],
}

new const g_RealmPolicyDefs[REALM_POLICY_COUNT][E_REALM_POLICY_DEF] = {
	{"sales_tax", "Impuesto sobre las ventas en caja registradora", REALM_GROUP_MONEY, 10, 0, 25, 1, "por ciento"},
	{"strip_rent", "Alquiler de una franja de tierra", REALM_GROUP_MONEY, 72, 0, 240, 12, "pfennig"},
	{"tithe", "Diezmo de la cosecha", REALM_GROUP_MONEY, 10, 0, 20, 1, "por ciento"},
	{"petition_craft", "Cuota de petición, artesano", REALM_GROUP_MONEY, 12, 0, 60, 6, "pfennig"},
	{"petition_high", "Tasa de petición, peldaños más altos", REALM_GROUP_MONEY, 60, 0, 240, 12, "pfennig"},
	{"stall_fee", "Puesto de mercado al día", REALM_GROUP_MONEY, 24, 0, 120, 6, "pfennig"},
	{"multure", "Multura del molino", REALM_GROUP_MONEY, 62, 0, 125, 31, "por mil"},
	{"licence", "Licencia por temporada (caza, madera, mina)", REALM_GROUP_RIGHTS, 120, 0, 480, 12, "pfennig"},
	{"land_tax", "Impuesto territorial al año sobre casas en propiedad", REALM_GROUP_MONEY, 240, 0, 1200, 24, "pfennig"},
	{"wolf_bounty", "Recompensa por piel de lobo", REALM_GROUP_RIGHTS, 6, 0, 48, 1, "pfennig"},
	{"curfew", "Toque de queda nocturno", REALM_GROUP_SOCIETY, 0, 0, 1, 1, "off/on"},
	{"light_law", "Ley de la luz: llevar luz por la noche", REALM_GROUP_SOCIETY, 0, 0, 1, 1, "off/on"},
	{"fine_scale", "Escala de multas sobre la base", REALM_GROUP_LAW, 100, 50, 300, 10, "por ciento"},
	{"pillory_minutes", "Duración en la picota", REALM_GROUP_LAW, 15, 5, 60, 5, "minutos"},
	{"weapons", "Armas en la ciudad", REALM_GROUP_SOCIETY, 0, 0, 2, 1, "open/sheathed/none"},
	{"sumptuary", "Tintes y pieles sólo para la nobleza.", REALM_GROUP_SOCIETY, 0, 0, 1, 1, "off/on"},
	{"toll", "Peaje de carretera", REALM_GROUP_MONEY, 1, 0, 12, 1, "pfennig"},
	{"banishment", "Destierro por delitos graves", REALM_GROUP_LAW, 0, 0, 1, 1, "off/on"},
	{"protected", "Especies y árboles protegidos", REALM_GROUP_RIGHTS, 0, 0, 255, 1, "marcas"},
	{"closed_seasons", "Temporadas de veda de caza", REALM_GROUP_RIGHTS, 0, 0, 15, 1, "flags"}
};

enum
{
	REALM_DECREE_FEAST,
	REALM_DECREE_CLOSED_SEASON,
	REALM_DECREE_BOUNTY,
	REALM_DECREE_BAN,
	REALM_DECREE_CALL_TO_ARMS,
	REALM_DECREE_KINDS,
}

new const g_RealmDecreeNames[REALM_DECREE_KINDS][32] = {"Un día de fiesta", "Una temporada cerrada", "Una recompensa", "Una prohibición", "Una llamada a las armas"};

new const g_RealmVillageKeys[REALM_VILLAGES][16] = {"talmberg", "church", "guardhouse"};
new const g_RealmVillageNames[REALM_VILLAGES][48] = {"Talmberg", "el pueblo de la iglesia", "la aldea de la caseta de vigilancia"};
new const Float:g_RealmVillagePos[REALM_VILLAGES][3] = {{1007.0, -3403.5, 65.67}, {1005.0, -3155.0, 34.0}, {716.8, -3189.0, 22.7}};
