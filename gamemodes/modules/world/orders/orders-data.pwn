#define ORDERS_MAX (60)
#define ORDERS_PER_GIVER (3)
#define ORDERS_LIFE_DAYS (2)
#define ORDERS_TAKEN_MAX (3)
#define ORDERS_DAILY_DELIVERIES (6)
#define ORDERS_PAY_PERCENT (75)
#define ORDERS_REACH (4.0)
#define ORDERS_GOODWILL_MAX (30)
#define ORDERS_GOODWILL_SLOTS (16)
#define ORDERS_TEXT_LEN (96)
#define ORDERS_PANEL_WIDTH (420.0)
#define ORDERS_BOARD_ROWS (9)
#define ORDERS_CONTRACTS_MAX (40)
#define ORDERS_CONTRACT_DAYS (4)
#define ORDERS_CONTRACT_PAY_MAX (2400)
#define ORDERS_CONTRACT_QTY_MAX (40)
#define ORDERS_LEDGER_MAX (8)
#define ORDERS_SUGGEST_MAX (4)
#define ORDERS_LEDGER_LEN (80)
#define ORDERS_TRIAL_NEEDED (3)
#define ORDERS_TRIAL_STARS (3)
#define ORDERS_TRIAL_LEVEL (5)
#define ORDERS_DUTY_GOODWILL (2)
#define ORDERS_DUTY_PAY_PERCENT (25)
#define ORDERS_BONUS_STARS (2)
#define ORDERS_PICK_TAKE (1000)
#define ORDERS_PICK_DELIVER (2000)
#define ORDERS_PICK_DUTY (3000)
#define ORDERS_PICK_CONTRACT (4000)
#define ORDERS_PICK_GOAL (5000)
#define ORDERS_PICK_SUGGEST (6000)
#define ORDERS_PICK_POST (7000)
#define ORDERS_PICK_WRITE (7001)
#define ORDERS_PICK_WARRANT (7002)
#define ORDERS_PICK_NEXT (7003)
#define ORDERS_PICK_PREV (7004)
#define ORDERS_SEASONS_ALL (15)
#define ORDERS_SEASON(%0) (1 << _:(%0))

enum _:E_ORDER_GIVERS
{
	ORDER_GIVER_INNKEEPER,
	ORDER_GIVER_PRIEST,
	ORDER_GIVER_YARD,
	ORDER_GIVER_REEVE,
	ORDER_GIVER_BAILIFF,
	ORDER_GIVER_HERDER,
	ORDER_GIVER_COUNT,
}

new const E_ACTOR_ROLE:g_OrderGiverRoles[ORDER_GIVER_COUNT] = {ACTOR_ROLE_INNKEEPER, ACTOR_ROLE_PRIEST, ACTOR_ROLE_YARD_MASTER, ACTOR_ROLE_REEVE, ACTOR_ROLE_BAILIFF, ACTOR_ROLE_HERDER};
new const g_OrderGiverNames[ORDER_GIVER_COUNT][32] = {"posadero", "sacerdote", "maestro de jardín", "regidor", "alguacil", "pastor"};

new const g_OrderGiverCaps[ORDER_GIVER_COUNT] = {2, 1, 3, 1, 1, 1};

enum E_ORDER_DEF
{
	E_ORDER_DEF_GIVER,
	E_ORDER_DEF_ITEM,
	E_ORDER_DEF_QTY_MIN,
	E_ORDER_DEF_QTY_MAX,
	E_ORDER_DEF_STARS,
	E_ORDER_DEF_SEASONS,
	E_ORDER_DEF_GOODWILL,
	E_ORDER_DEF_TEXT[72],
}

new const g_OrderDefs[][E_ORDER_DEF] = {
	{ORDER_GIVER_INNKEEPER, ITEM_BREAD, 4, 8, 1, ORDERS_SEASONS_ALL, 0, "%d panes para la mesa común"},
	{ORDER_GIVER_INNKEEPER, ITEM_FIREWOOD, 4, 8, 1, ORDERS_SEASONS_ALL, 0, "%d haces de leña para el hogar"},
	{ORDER_GIVER_INNKEEPER, ITEM_CABBAGE, 3, 6, 1, ORDERS_SEASON(SEASON_SUMMER) | ORDERS_SEASON(SEASON_AUTUMN), 0, "%d coles para el potaje"},
	{ORDER_GIVER_INNKEEPER, ITEM_ONION, 3, 6, 1, ORDERS_SEASON(SEASON_SUMMER) | ORDERS_SEASON(SEASON_AUTUMN), 0, "%d cebollas para el guiso"},
	{ORDER_GIVER_INNKEEPER, ITEM_TURNIP, 3, 6, 1, ORDERS_SEASON(SEASON_AUTUMN) | ORDERS_SEASON(SEASON_WINTER), 0, "%d nabos para la cazuela"},
	{ORDER_GIVER_INNKEEPER, ITEM_FISH, 3, 5, 1, ORDERS_SEASONS_ALL & ~ORDERS_SEASON(SEASON_WINTER), 0, "%d pescar para un día de ayuno"},
	{ORDER_GIVER_INNKEEPER, ITEM_EGGS, 4, 8, 1, ORDERS_SEASON(SEASON_SPRING) | ORDERS_SEASON(SEASON_SUMMER), 0, "%d huevos para la cocina"},
	{ORDER_GIVER_INNKEEPER, ITEM_MEAT_PORK, 2, 4, 2, ORDERS_SEASONS_ALL, 2, "%d cortes de carne de cerdo, dos estrellas o mejor"},
	{ORDER_GIVER_INNKEEPER, ITEM_CHEESE, 2, 3, 2, ORDERS_SEASONS_ALL, 3, "%d quesos para viajeros"},
	{ORDER_GIVER_INNKEEPER, ITEM_BARREL_ALE, 1, 1, 3, ORDERS_SEASONS_ALL, 6, "un barril de buena cerveza"},
	{ORDER_GIVER_PRIEST, ITEM_CANDLE, 3, 6, 1, ORDERS_SEASONS_ALL, 0, "%d velas para el altar"},
	{ORDER_GIVER_PRIEST, ITEM_WAX, 2, 4, 1, ORDERS_SEASONS_ALL, 0, "%d tortas de cera para el velero"},
	{ORDER_GIVER_PRIEST, ITEM_HERBS, 2, 5, 1, ORDERS_SEASONS_ALL & ~ORDERS_SEASON(SEASON_WINTER), 0, "%d ramos de hierbas para la enfermería"},
	{ORDER_GIVER_PRIEST, ITEM_BREAD, 2, 4, 1, ORDERS_SEASONS_ALL, 0, "%d panes para los pobres"},
	{ORDER_GIVER_PRIEST, ITEM_HONEY, 1, 2, 2, ORDERS_SEASON(SEASON_SUMMER) | ORDERS_SEASON(SEASON_AUTUMN), 2, "%d tarros de miel para los hermanos"},
	{ORDER_GIVER_PRIEST, ITEM_CANDLE_WAX, 2, 4, 2, ORDERS_SEASONS_ALL, 3, "%d velas de cera de abejas para el altar mayor"},
	{ORDER_GIVER_YARD, ITEM_CHARCOAL, 6, 10, 2, ORDERS_SEASONS_ALL, 0, "%d sacos de carbón, dos estrellas o mejor"},
	{ORDER_GIVER_YARD, ITEM_IRON_ORE, 4, 8, 1, ORDERS_SEASONS_ALL, 0, "%d cestas de mineral de hierro"},
	{ORDER_GIVER_YARD, ITEM_CLAY, 4, 8, 1, ORDERS_SEASONS_ALL & ~ORDERS_SEASON(SEASON_WINTER), 0, "%d cargas de arcilla"},
	{ORDER_GIVER_YARD, ITEM_PLANK, 4, 8, 1, ORDERS_SEASONS_ALL, 0, "%d tablones para los bancos"},
	{ORDER_GIVER_YARD, ITEM_HIDE_COW, 1, 3, 1, ORDERS_SEASONS_ALL, 0, "%d pieles de vaca para el curtidor"},
	{ORDER_GIVER_YARD, ITEM_LEATHER, 1, 2, 2, ORDERS_SEASONS_ALL, 3, "%d piezas de cuero, dos estrellas o mejor"},
	{ORDER_GIVER_YARD, ITEM_IRON_BAR, 1, 3, 3, ORDERS_SEASONS_ALL, 5, "%d barras de hierro, tres estrellas o mejor"},
	{ORDER_GIVER_REEVE, ITEM_SEED, 3, 6, 1, ORDERS_SEASON(SEASON_SPRING), 0, "%d bolsas de semilla de maíz para las tiras"},
	{ORDER_GIVER_REEVE, ITEM_PLANK, 3, 6, 1, ORDERS_SEASONS_ALL, 0, "%d tablones para reparar las vallas"},
	{ORDER_GIVER_REEVE, ITEM_ROPE, 1, 3, 1, ORDERS_SEASONS_ALL, 0, "%d tramos de cuerda para el pozo"},
	{ORDER_GIVER_REEVE, ITEM_STONE_BLOCK, 3, 6, 1, ORDERS_SEASON(SEASON_SPRING) | ORDERS_SEASON(SEASON_SUMMER), 0, "%d bloques de piedra para reparar el pozo"},
	{ORDER_GIVER_REEVE, ITEM_STRAW, 4, 8, 1, ORDERS_SEASON(SEASON_SUMMER) | ORDERS_SEASON(SEASON_AUTUMN), 0, "%d manojos de paja para los espantapájaros"},
	{ORDER_GIVER_REEVE, ITEM_WHEAT, 4, 8, 1, ORDERS_SEASON(SEASON_AUTUMN), 0, "%d sacos de trigo para el granero de la heredad"},
	{ORDER_GIVER_BAILIFF, ITEM_RYE, 4, 8, 1, ORDERS_SEASON(SEASON_AUTUMN) | ORDERS_SEASON(SEASON_WINTER), 0, "%d sacos de centeno para el castillo"},
	{ORDER_GIVER_BAILIFF, ITEM_LOG_SOFTWOOD, 4, 8, 1, ORDERS_SEASONS_ALL, 0, "%d troncos para las obras del castillo"},
	{ORDER_GIVER_BAILIFF, ITEM_LOG_OAK, 2, 4, 2, ORDERS_SEASONS_ALL, 2, "%d troncos de roble, dos estrellas o mejor"},
	{ORDER_GIVER_BAILIFF, ITEM_STONE_BLOCK, 4, 8, 1, ORDERS_SEASONS_ALL, 0, "%d bloques de piedra para el camino"},
	{ORDER_GIVER_BAILIFF, ITEM_CHARCOAL, 4, 8, 1, ORDERS_SEASON(SEASON_WINTER), 0, "%d sacos de carbón para la sala de guardia"},
	{ORDER_GIVER_BAILIFF, ITEM_SALT, 2, 4, 1, ORDERS_SEASON(SEASON_AUTUMN) | ORDERS_SEASON(SEASON_WINTER), 0, "%d medidas de sal para la despensa"},
	{ORDER_GIVER_BAILIFF, ITEM_CURED_MEAT, 2, 4, 2, ORDERS_SEASON(SEASON_WINTER), 2, "%d guarniciones de carne curada para la guarnición"},
	{ORDER_GIVER_HERDER, ITEM_HAY, 4, 8, 1, ORDERS_SEASONS_ALL & ~ORDERS_SEASON(SEASON_SPRING), 0, "%d fardos de heno para el rebaño"},
	{ORDER_GIVER_HERDER, ITEM_OATS_FEED, 2, 4, 1, ORDERS_SEASON(SEASON_WINTER), 0, "%d sacos de avena forrajera"}
};

enum E_ORDER_DUTY_DEF
{
	E_ORDER_DUTY_DEF_SEASON,
	E_ORDER_DUTY_DEF_GIVER,
	E_ORDER_DUTY_DEF_ITEM,
	E_ORDER_DUTY_DEF_QTY,
	bool:E_ORDER_DUTY_DEF_FULL_MOON,
	bool:E_ORDER_DUTY_DEF_OWED,
	bool:E_ORDER_DUTY_DEF_FEAST,
	E_ORDER_DUTY_DEF_TEXT[72],
}

new const g_OrderDutyDefs[][E_ORDER_DUTY_DEF] = {
	{_:SEASON_SPRING, ORDER_GIVER_REEVE, ITEM_SEED, 4, false, false, false, "maíz de siembra para sembrar las franjas del dominio"},
	{_:SEASON_SPRING, ORDER_GIVER_REEVE, ITEM_PLANK, 4, false, false, false, "tablones para las vallas de heredad"},
	{_:SEASON_SUMMER, ORDER_GIVER_HERDER, ITEM_HAY, 6, false, false, false, "heno para el rebaño común"},
	{_:SEASON_SUMMER, ORDER_GIVER_PRIEST, ITEM_HERBS, 3, true, false, false, "Hierbas recogidas bajo la luna llena."},
	{_:SEASON_AUTUMN, ORDER_GIVER_REEVE, ITEM_WHEAT, 6, false, false, false, "tus días en la cosecha de heredad"},
	{_:SEASON_AUTUMN, ORDER_GIVER_PRIEST, ITEM_WHEAT, 2, false, true, false, "el diezmo de tu cosecha"},
	{_:SEASON_WINTER, ORDER_GIVER_PRIEST, ITEM_FIREWOOD, 6, false, false, false, "leña para la capilla"},
	{_:SEASON_WINTER, ORDER_GIVER_BAILIFF, ITEM_FIREWOOD, 4, false, false, false, "leña para la cárcel"},
	{_:SEASON_WINTER, ORDER_GIVER_BAILIFF, ITEM_CURED_MEAT, 2, false, false, false, "comida preparada para el castillo"},
	{-1, ORDER_GIVER_PRIEST, ITEM_BREAD, 2, false, false, true, "pan para la fiesta"}
};

enum _:E_ORDER_DUTY_STATES
{
	ORDER_DUTY_OPEN,
	ORDER_DUTY_DONE,
	ORDER_DUTY_MISSED,
	ORDER_DUTY_OWED,
	ORDER_DUTY_PAID_LATE,
}

enum _:E_ORDER_RESULTS
{
	ORDER_OK,
	ORDER_GONE,
	ORDER_TAKEN,
	ORDER_TOO_MANY,
	ORDER_GOODWILL,
	ORDER_NOT_YOURS,
	ORDER_MISSING_GOODS,
	ORDER_TOO_FAR,
	ORDER_DAILY_CAP,
	ORDER_PURSE,
	ORDER_GIVER_DEAD,
	ORDER_NOT_NOW,
	ORDER_DONE_ALREADY,
	ORDER_NO_COIN,
	ORDER_NO_BOARD,
	ORDER_BAD_INPUT,
}

new const g_OrderResultTexts[][72] = {
	"",
	"Ese orden ya no existe.",
	"Alguien más ha tomado esa orden.",
	"Ya llevas tres pedidos. Entregue o deje uno primero.",
	"Todavía no te conocen lo suficiente para eso.",
	"Esa no es tu orden.",
	"¿No tienes suficiente en las estrellas?",
	"Entrégaselo en persona: acude a ellos.",
	"Son suficientes entregas para un día. Vuelve mañana.",
	"El condado no puede pagar eso en este momento.",
	"No pueden quitarte nada ahora.",
	"Eso no se te pide ahora.",
	"Ya lo has hecho esta temporada.",
	"No tienes la moneda para eso.",
	"Hazlo en un tablón de anuncios.",
	"Eso no se puede publicar tal como está escrito."
};

enum _:E_CONTRACT_STATES
{
	CONTRACT_OPEN,
	CONTRACT_TAKEN,
	CONTRACT_DONE,
	CONTRACT_CANCELLED,
}
