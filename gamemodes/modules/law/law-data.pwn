#define LAW_COUNTY (1)
#define LAW_WITNESS_DAY (30.0)
#define LAW_WITNESS_DARK (12.0)
#define LAW_EYE_Z (0.7)
#define LAW_DAY_SECONDS (86400)
#define LAW_BOUNTY_FACTOR (2)
#define LAW_BOUNTY_CAP (4800)
#define LAW_REPEAT_SECONDS (300)
#define LAW_DESCRIPTION_LEN (96)
#define LAW_NAME_LEN (32)
#define LAW_VERB_LEN (40)
#define LAW_TICK_MS (1000)
#define LAW_PROMPT_MS (500)
#define LAW_SAVE_SECONDS (30)
#define LAW_REACH (2.0)
#define LAW_GAOL_OFFLINE_PERCENT (50)
#define LAW_CRIER_KIND "law"
#define LAW_PANEL_WIDTH (260.0)
#define LAW_FLOG_HEALTH (30.0)
#define LAW_FLOG_FLOOR (15.0)

#define GAOL_WORLD (7090)
#define GAOL_INTERIOR (1)

#define LAW_DEVICE_PILLORY (0)
#define LAW_DEVICE_STOCKS (1)

enum
{
	LAW_CRIME_MURDER,
	LAW_CRIME_ASSAULT,
	LAW_CRIME_THEFT,
	LAW_CRIME_POACHING,
	LAW_CRIME_POISONING,
	LAW_CRIME_DECREE,
	LAW_CRIME_TRESPASS,
	LAW_CRIME_FREEING,
	LAW_CRIME_BRIBERY,
	LAW_CRIME_ESCAPE,
	LAW_CRIME_ARSON,
	LAW_CRIME_DARKNESS,
	LAW_CRIME_TOLL,
	LAW_CRIME_COUNT,
}

enum
{
	LAW_SENTENCE_NONE,
	LAW_SENTENCE_FINE,
	LAW_SENTENCE_PILLORY,
	LAW_SENTENCE_STOCKS,
	LAW_SENTENCE_GAOL,
	LAW_SENTENCE_FLOG,
	LAW_SENTENCE_BRAND,
	LAW_SENTENCE_BANISH,
	LAW_SENTENCE_EXECUTE,
	LAW_SENTENCE_COUNT,
}

enum
{
	LAW_RANK_NONE,
	LAW_RANK_WATCHMAN,
	LAW_RANK_GUARD,
	LAW_RANK_SERGEANT,
	LAW_RANK_COUNT,
}

enum E_LAW_CRIME_DEF
{
	E_LAW_CRIME_DEF_NAME[LAW_NAME_LEN],
	E_LAW_CRIME_DEF_VERB[LAW_VERB_LEN],
	E_LAW_CRIME_DEF_FINE,
	bool:E_LAW_CRIME_DEF_SERIOUS,
	E_LAW_CRIME_DEF_WANTED_DAYS,
	E_LAW_CRIME_DEF_SENTENCE,
	E_LAW_CRIME_DEF_MINUTES,
}

new const g_LawCrimeDefs[LAW_CRIME_COUNT][E_LAW_CRIME_DEF] = {
	{"asesinato", "matar a alguien", 1200, true, 7, LAW_SENTENCE_GAOL, 120},
	{"agresión", "agredir a alguien", 120, false, 3, LAW_SENTENCE_PILLORY, 20},
	{"robo", "robar", 60, false, 3, LAW_SENTENCE_STOCKS, 20},
	{"caza furtiva", "cazar furtivamente", 48, false, 3, LAW_SENTENCE_FINE, 0},
	{"envenenamiento", "envenenar a alguien", 960, true, 7, LAW_SENTENCE_GAOL, 90},
	{"quebrantamiento de decreto", "romper un decreto", 24, false, 3, LAW_SENTENCE_FINE, 0},
	{"allanamiento", "allanar una propiedad", 24, false, 3, LAW_SENTENCE_FINE, 0},
	{"liberación de prisionero", "liberar a un prisionero", 240, false, 3, LAW_SENTENCE_GAOL, 30},
	{"soborno", "ofrecer un soborno", 120, false, 3, LAW_SENTENCE_STOCKS, 15},
	{"fuga", "escapar de la cárcel", 240, true, 7, LAW_SENTENCE_GAOL, 60},
	{"incendio provocado", "prender fuego", 480, true, 7, LAW_SENTENCE_GAOL, 90},
	{"toque de queda", "caminar por las calles sin luz", 12, false, 0, LAW_SENTENCE_FINE, 0},
	{"evasión de peajes", "pasar el peaje sin pagar", 12, false, 3, LAW_SENTENCE_FINE, 0}
};

new const g_LawSentenceNames[LAW_SENTENCE_COUNT][16] = {
	"ninguno",
	"multa",
	"picota",
	"cepo",
	"cárcel",
	"azotes",
	"marcado",
	"destierro",
	"ejecución"
};

new const g_LawRankNames[LAW_RANK_COUNT][16] = {
	"ninguno",
	"vigilante",
	"guardia",
	"sargento"
};

forward bool:Law_IsGuard(playerid);
forward bool:Law_IsWanted(playerid);
forward bool:Law_IsBound(playerid);
forward bool:Law_IsServing(playerid);
forward bool:Pillory_Lock(playerid,device,bool:isStocks);
forward bool:Gaol_Lock(playerid);
forward bool:Pillory_IsLocked(playerid);
forward bool:Gaol_IsLocked(playerid);
forward bool:Law_LockServing(playerid);
