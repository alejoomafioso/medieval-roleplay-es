forward Table_LoadOnBoot();

public Table_LoadOnBoot()
{
	yield 1;

	new refunded = await Table_RefundOpenGames();
	new placed = await Table_LoadRegulars();
	Log_Info("games","%d apuestas reembolsadas de juegos no terminados, %d regulares sentados",refunded,placed);
	Boot_LoaderDone();
}

#include <pp-hooks>

hook OnGameModeInit()
{
	new answer[HELP_ANSWER_LEN];
	format(answer,sizeof(answer),"~w~Lleva un juego de ~y~dados~w~, abre tu bolso y presiona ~y~Juegos~w~. Elige con quién jugar entre las personas que están a tu lado, la apuesta y el puntaje a alcanzar.~n~~n~Todos ponen la apuesta en el bote. El servidor lo retiene hasta que termina el juego y el ganador se lo lleva todo. Si te alejas, bajas o cierras sesión durante un juego, pierdes tu apuesta.~n~~n~A alguien que te rechaza %d veces no se le puede volver a pedir durante %d minutos.",TABLE_REFUSALS_MAX,TABLE_REFUSAL_SECONDS / 60);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo desafío a alguien a jugar a los dados?",answer);
	format(answer,sizeof(answer),"~w~Sí. Párate junto a un ~y~normal~w~ en una taberna y presiona ~y~Y~w~, luego elige dados o Lansquenet. Los clientes habituales traen sus propios dados y cartas y apuestan de su propio bolso.~n~~n~Un cliente habitual cuyo bolso se agota se acabó el día. Una vez que hayas ganado %d pfennig de los habituales en un día, no volverán a jugar contigo hasta el día siguiente.",TABLE_REGULAR_WIN_CAP);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Puedo jugar contra los habituales de la taberna?",answer);
	Command_Describe("regular","Personal: colocar, eliminar o enumerar a los habituales de la taberna que juegan a los dados.");
	Boot_RegisterLoader("Table_LoadOnBoot");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Table_RegularContext");
	Inventory_AddMenuButton("Juegos","Table_OpenGamesDeferred");
	SetTimer("Table_Tick",TABLE_TICK_MS,true);
	SetTimer("Table_RegularPromptTick",TABLE_REGULAR_PROMPT_MS,true);
}

hook OnMigrationRun()
{
	Migration_Add("games-1-played", "CREATE TABLE IF NOT EXISTS games_played (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind TINYINT UNSIGNED NOT NULL, stake INT NOT NULL DEFAULT 0, pot INT NOT NULL DEFAULT 0, with_regular TINYINT NOT NULL DEFAULT 0, opened_at INT UNSIGNED NOT NULL DEFAULT 0, started_at INT UNSIGNED NULL, ended_at INT UNSIGNED NULL, winner_character_id INT UNSIGNED NULL, winner_regular_id INT UNSIGNED NULL, refunded TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (id), KEY ended (ended_at)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("games-2-seats", "CREATE TABLE IF NOT EXISTS games_seats (game_id INT UNSIGNED NOT NULL, seat TINYINT UNSIGNED NOT NULL, character_id INT UNSIGNED NULL, regular_id INT UNSIGNED NULL, stake INT NOT NULL DEFAULT 0, result INT NOT NULL DEFAULT 0, left_reason TINYINT NULL, PRIMARY KEY (game_id, seat), KEY character_id (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("games-3-regulars", "CREATE TABLE IF NOT EXISTS games_regulars (id INT UNSIGNED NOT NULL AUTO_INCREMENT, name VARCHAR(24) NOT NULL, skin INT NOT NULL, style TINYINT NOT NULL DEFAULT 1, purse INT NOT NULL DEFAULT 0, purse_day INT NOT NULL DEFAULT 0, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, a FLOAT NOT NULL, spot_x FLOAT NOT NULL, spot_y FLOAT NOT NULL, spot_z FLOAT NOT NULL, world INT NOT NULL DEFAULT 0, interior INT NOT NULL DEFAULT 0, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
