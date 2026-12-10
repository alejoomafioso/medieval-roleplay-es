#include <pp-hooks>

hook OnGameModeInit()
{
	new answer[HELP_ANSWER_LEN];
	format(answer,sizeof(answer),"~w~Lleva tus productos a un ~y~comerciante~w~ y presiona ~y~Y~w~ junto a ellos. Un comerciante compra casi cualquier cosa por aproximadamente %d%% de su valor, más por mejores estrellas. También venden hierro, sal, especias, semillas, cuerdas, pergaminos, odres de agua y algunos dados especiales por aproximadamente %d%% de su valor. El ~y~cabezal y la cuerda~w~ que necesitas para domar o guiar a un caballo también están en su estante. También llenarán tu ~y~odre de agua~w~ por %d pfennig.~n~~n~Los comerciantes cierran por la noche. Un comerciante tiene una cantidad limitada de monedas cada día. Los jugadores que compran y venden por sí mismos normalmente te darán un mejor trato.",TRADER_BUY_PERCENT,TRADER_SELL_PERCENT,TRADER_FILL_FEE);
	Help_Register(HELP_SECTION_WORK,"¿Cómo vendo lo que hago?",answer);
	Command_Describe("trader","Personal: colocar, remover o listar a los comerciantes.");
	Boot_RegisterLoader("Trader_LoadOnBoot");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Trader_KeyContext");
	SetTimer("Trader_PromptTick",TRADER_PROMPT_MS,true);
}

hook OnMigrationRun()
{
	Migration_Add("trader-1-traders", "CREATE TABLE IF NOT EXISTS traders (id INT UNSIGNED NOT NULL AUTO_INCREMENT, name VARCHAR(24) NOT NULL, skin INT NOT NULL, purse INT NOT NULL DEFAULT 0, purse_day INT NOT NULL DEFAULT 0, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, a FLOAT NOT NULL, world INT NOT NULL DEFAULT 0, interior INT NOT NULL DEFAULT 0, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
