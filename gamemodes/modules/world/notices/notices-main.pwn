#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Dónde escucho las noticias?","~w~El ~y~pregonero~w~ en el mercado de Talmberg anuncia cada nuevo aviso, y los ~y~tablones de anuncios~w~ en el mercado, en la iglesia del pueblo y en la caseta de vigilancia los mantienen colgados durante unos días. Párate frente a un tablero y presiona ~y~Y~w~.~n~~n~Los avisos se clasifican en Reino, Iglesia, Jugadores y Eventos. Cualquiera puede fijar uno bajo Jugadores por 2 pfennig. Permanece activo durante tres días.");
	Command_Describe("notice","Personal: fije un aviso de reino, iglesia o evento en cada tablero, enumerelos, elimine uno, abra un tablero.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Notices_PromptContext");
	SetTimer("Notices_CryTick",NOTICES_CRY_MS,true);
	SetTimer("Notices_PromptTick",500,true);
	Boot_RegisterLoader("Notices_LoadOnBoot");
}

hook OnMigrationRun()
{
	Migration_Add("notices_notices","CREATE TABLE IF NOT EXISTS notices (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, county_id INT NULL, tab TINYINT NOT NULL, author_character_id INT UNSIGNED NULL, title VARCHAR(48) NOT NULL DEFAULT '', text VARCHAR(256) NOT NULL, starts_at INT NULL, expires_at INT NOT NULL, fee_paid INT NOT NULL DEFAULT 0, announced_count TINYINT NOT NULL DEFAULT 0, created_at INT NOT NULL DEFAULT 0, KEY live (expires_at)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

forward Notices_LoadOnBoot();

public Notices_LoadOnBoot()
{
	new count = await Notices_Load();
	Notices_RefreshBoards();
	Notices_PlaceCrier();
	Log_Info("notices","%d avisos en %d tableros",count,NOTICE_SEED_BOARDS);
	Boot_LoaderDone();
	return 1;
}
