#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo escribo una carta?","~w~Necesitas una ~y~hoja de pergamino~w~, un ~y~tintero~w~ y una ~y~pluma~w~. Párese cerca de la mesa del mensajero y mire hacia ella, luego presione ~y~Y~w~. También puedes usar el pergamino que tienes en tu bolso. Dirija la carta y luego haga clic en una línea para escribirla. Dóblalo cuando hayas terminado.~n~~n~Un ~y~anillo de sello~w~ y ~y~cera~w~ lo sellan, y quien lo abre rompe tu sello. Entrégaselo tú mismo o dáselo a un ~y~mensajero~w~ en la mesa del mensajero en Talmberg o en el pueblo de la iglesia por 3 pfennig. Les llega en una hora, incluso si están fuera.");
	Command_Describe("letter","Personal: consiga un kit de escritura, escriba una carta, haga que todas las cartas del camino lleguen ahora.");
	SetTimer("Letters_CourierTick",LETTERS_COURIER_TICK_MS,true);
	Boot_RegisterLoader("Letters_LoadOnBoot");
}

hook OnMigrationRun()
{
	Migration_Add("letters_writings","CREATE TABLE IF NOT EXISTS writings (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, author_character_id INT UNSIGNED NOT NULL, kind TINYINT NOT NULL DEFAULT 0, title VARCHAR(64) NOT NULL DEFAULT '', body TEXT NOT NULL, sealed_by INT UNSIGNED NULL, seal_broken TINYINT NOT NULL DEFAULT 0, created_at INT NOT NULL DEFAULT 0) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Letters_AddDataMigrations();
	Migration_Add("letters_couriers","CREATE TABLE IF NOT EXISTS couriers (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, letter_writing_id INT UNSIGNED NOT NULL, item SMALLINT NOT NULL, from_character_id INT UNSIGNED NOT NULL DEFAULT 0, from_x FLOAT NOT NULL DEFAULT 0, from_y FLOAT NOT NULL DEFAULT 0, to_character_id INT UNSIGNED NOT NULL, due_at INT NOT NULL, state TINYINT NOT NULL DEFAULT 0, KEY pending (state, due_at)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

static Letters_AddDataMigrations()
{
	new const tables[][] = {"character_items", "container_items", "dropped_items", "claims"};
	new const params[] = {ITEM_LETTER, ITEM_LETTER_SEALED, ITEM_LETTER_OPENED};
	new key[MIGRATION_KEY_LEN], sql[160];

	for (new i = 0;i < sizeof(tables);i++)
	{
		format(key,sizeof(key),"letters-data-%s",tables[i]);
		Inventory_FormatWearToData(sql,tables[i],params,sizeof(params));
		Migration_Add(key,sql);
	}
}

forward Letters_LoadOnBoot();

public Letters_LoadOnBoot()
{
	Letters_PlacePosts();
	Log_Info("letters","%d mesas de mensajería",LETTERS_SEED_POSTS);
	Boot_LoaderDone();
	return 1;
}
