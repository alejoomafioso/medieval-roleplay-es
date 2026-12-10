#include <pp-hooks>

hook OnGameModeInit()
{
    Help_Register(HELP_SECTION_START,"¿Cómo abro y uso mi bolso?","~w~Presiona ~y~N~w~ mientras estás a pie y fuera de combate para abrir tu bolso. Haga clic en un elemento para ver sus acciones. La comida tiene ~y~Comer~w~, las bebidas tienen ~y~Beber~w~, Otras acciones incluyen ~y~Usar~w~, ~y~Llevarlo~w~ y ~y~Atarlo~w~. Elija ~y~Examinar~w~ para leer los detalles del elemento. Presione ~y~ESC~w~ para cerrar el panel.",true);
    Help_Register(HELP_SECTION_START,"¿Cómo dejo y recojo artículos?","~w~Abre tu bolsa con ~y~N~w~, haz clic en un elemento y elige ~y~Soltar~w~ para dejarlo en el suelo. Párese junto a un objeto caído y presione ~y~Caminar (Alt izquierda)~w~ para recogerlo. Necesitarás espacio en tu bolso.",false);
    Help_Register(HELP_SECTION_START,"¿Cómo pongo cosas en un contenedor?","~w~Abre tu bolsa con ~y~N~w~, haz clic en un contenedor y elige ~y~Abrir~w~. Haga clic en un artículo del interior para llevarlo a su bolso. Elige ~y~Pon algo en~w~, luego haz clic en un artículo en tu bolso para guardarlo. Las cestas contienen productos y las nasas contienen pescado y cebo. Un contenedor necesita un espacio libre y debe aceptar el artículo.",false);
	SetTimer("Inventory_FreshTick",INVENTORY_FRESH_TICK_MS,true);
	Item_SetPerishable(ITEM_FISH,ITEM_FISH_FRESH_SECONDS,ITEM_SPOILED_FISH);
	Item_SetPerishable(ITEM_FISH_RARE,ITEM_FISH_FRESH_SECONDS,ITEM_SPOILED_FISH);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo le doy algo a otro jugador?","~w~Párate junto a ellos, abre tu ~y~bolsa (N)~w~ y haz clic en el elemento. Si alguien está al alcance de la mano, verá ~y~Dar~w~ junto a Usar y soltar. Elígelo y luego elige quién se lo queda.~n~~n~Un artículo aparece a la vez, con sus estrellas y su frescura. Si su bolsa está llena, te la quedas.",true);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo miro más de cerca un artículo?","~w~Abre tu ~y~bolsa (N)~w~, haz clic en un elemento y selecciona ~y~Examinar~w~. Verás qué tipo de cosa es, su calidad en estrellas, cuánto vale y qué tan fresca o gastada está.",false);
	Keys_RegisterContext(KEY_NO,KEYS_PRIO_MENU,"Inventory_KeyContext");
	Keys_RegisterContext(KEY_WALK,KEYS_PRIO_WORLD,"Drop_KeyContext");
	Boot_RegisterLoader("Drop_LoadOnBoot");
	Inventory_AddMenuButton("Reclamaciones","Claims_OpenMenuDeferred");
}

hook Models_OnRegister()
{
	for (new tier = 0;tier < COIN_TIER_COUNT;tier++)
	{
		Models_AddObject(g_CoinDefs[tier][E_COIN_DEF_MODEL],g_CoinDefs[tier][E_COIN_DEF_DFF],ITEM_COIN_TXD);
	}

	Models_AddObject(ITEM_WATER_SKIN_MODEL,ITEM_WATER_SKIN_DFF,ITEM_WATER_SKIN_TXD);
}

hook OnMigrationRun()
{
	Migration_Add("inventory-1-character-items", "CREATE TABLE IF NOT EXISTS character_items (id INT UNSIGNED NOT NULL AUTO_INCREMENT, character_id INT UNSIGNED NOT NULL, kind TINYINT NOT NULL, param INT NOT NULL, amount TINYINT NOT NULL DEFAULT 1, PRIMARY KEY (id), KEY idx_character (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("inventory-2-dropped-items", "CREATE TABLE IF NOT EXISTS dropped_items (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind TINYINT NOT NULL, param INT NOT NULL, amount TINYINT NOT NULL DEFAULT 1, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, world INT NOT NULL DEFAULT 0, dropped_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("inventory-3-items-stars", "ALTER TABLE character_items ADD COLUMN IF NOT EXISTS stars TINYINT NOT NULL DEFAULT 1, MODIFY amount SMALLINT NOT NULL DEFAULT 1");
	Migration_Add("inventory-4-drops-stars", "ALTER TABLE dropped_items ADD COLUMN IF NOT EXISTS stars TINYINT NOT NULL DEFAULT 1, MODIFY amount SMALLINT NOT NULL DEFAULT 1");
	Migration_Add("inventory-5-containers", "CREATE TABLE IF NOT EXISTS containers (id INT UNSIGNED NOT NULL AUTO_INCREMENT, owner_type TINYINT NOT NULL, owner_id INT NOT NULL DEFAULT 0, slots TINYINT NOT NULL, label VARCHAR(32) NOT NULL DEFAULT '', PRIMARY KEY (id), KEY idx_owner (owner_type, owner_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("inventory-6-container-items", "CREATE TABLE IF NOT EXISTS container_items (id INT UNSIGNED NOT NULL AUTO_INCREMENT, container_id INT UNSIGNED NOT NULL, kind TINYINT NOT NULL, param INT NOT NULL, amount SMALLINT NOT NULL DEFAULT 1, stars TINYINT NOT NULL DEFAULT 1, PRIMARY KEY (id), KEY idx_container (container_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("inventory-7-claims", "CREATE TABLE IF NOT EXISTS claims (id INT UNSIGNED NOT NULL AUTO_INCREMENT, character_id INT UNSIGNED NOT NULL, kind TINYINT NOT NULL, param INT NOT NULL, amount SMALLINT NOT NULL DEFAULT 1, stars TINYINT NOT NULL DEFAULT 1, reason VARCHAR(32) NOT NULL DEFAULT '', expires_at DATETIME NOT NULL, PRIMARY KEY (id), KEY idx_character (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("inventory-8-items-used", "ALTER TABLE character_items ADD COLUMN IF NOT EXISTS used TINYINT NOT NULL DEFAULT 0");
	Migration_Add("inventory-9-items-fresh-wear", "ALTER TABLE character_items ADD COLUMN IF NOT EXISTS fresh_at INT UNSIGNED NOT NULL DEFAULT 0, ADD COLUMN IF NOT EXISTS wear TINYINT UNSIGNED NOT NULL DEFAULT 0");
	Migration_Add("inventory-10-containers-fresh-wear", "ALTER TABLE container_items ADD COLUMN IF NOT EXISTS fresh_at INT UNSIGNED NOT NULL DEFAULT 0, ADD COLUMN IF NOT EXISTS wear TINYINT UNSIGNED NOT NULL DEFAULT 0");
	Migration_Add("inventory-11-drops-fresh-wear", "ALTER TABLE dropped_items ADD COLUMN IF NOT EXISTS fresh_at INT UNSIGNED NOT NULL DEFAULT 0, ADD COLUMN IF NOT EXISTS wear TINYINT UNSIGNED NOT NULL DEFAULT 0");
	Migration_Add("inventory-12-claims-fresh-wear", "ALTER TABLE claims ADD COLUMN IF NOT EXISTS fresh_at INT UNSIGNED NOT NULL DEFAULT 0, ADD COLUMN IF NOT EXISTS wear TINYINT UNSIGNED NOT NULL DEFAULT 0");
	Migration_Add("inventory-13-containers-label", "ALTER TABLE containers MODIFY label VARCHAR(64) NOT NULL DEFAULT ''");
	Migration_Add("inventory-14-items-data", "ALTER TABLE character_items ADD COLUMN IF NOT EXISTS data INT UNSIGNED NOT NULL DEFAULT 0");
	Migration_Add("inventory-15-containers-data", "ALTER TABLE container_items ADD COLUMN IF NOT EXISTS data INT UNSIGNED NOT NULL DEFAULT 0");
	Migration_Add("inventory-16-drops-data", "ALTER TABLE dropped_items ADD COLUMN IF NOT EXISTS data INT UNSIGNED NOT NULL DEFAULT 0");
	Migration_Add("inventory-17-claims-data", "ALTER TABLE claims ADD COLUMN IF NOT EXISTS data INT UNSIGNED NOT NULL DEFAULT 0");
	Migration_Add("inventory-18-drops-interior", "ALTER TABLE dropped_items ADD COLUMN IF NOT EXISTS interior INT NOT NULL DEFAULT -1");
}
