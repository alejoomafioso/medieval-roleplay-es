#include <pp-hooks>

hook OnMigrationRun()
{
	Migration_Add("economy-1-coin-ledger", "CREATE TABLE IF NOT EXISTS coin_ledger (id INT UNSIGNED NOT NULL AUTO_INCREMENT, at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, county_id INT NULL, kind TINYINT NOT NULL, source VARCHAR(24) NOT NULL DEFAULT '', amount INT NOT NULL, from_character_id INT UNSIGNED NULL, to_character_id INT UNSIGNED NULL, container_id INT UNSIGNED NULL, PRIMARY KEY (id), KEY idx_at (at)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

hook OnGameModeInit()
{
    new answer[HELP_ANSWER_LEN];
    format(answer,sizeof(answer),"~w~El dinero se lleva en forma de monedas en el bolso o en el monedero. Un groschen vale %d pfennig. Un florín vale %d pfennig. Las tiendas aceptan pagos y dan cambio automáticamente. Para pagarle a otro jugador, párate frente a frente y presiona ~y~Caminar + Y (Alt izquierda + Y)~w~. Agregue moneda en el panel de comercio y ambos elijan ~y~Aceptar~w~.",Item_CoinWorth(COIN_GROSCHEN),Item_CoinWorth(COIN_GULDEN));
    Help_Register(HELP_SECTION_START,"¿Cómo funcionan el dinero y las monedas?",answer,true);
}
