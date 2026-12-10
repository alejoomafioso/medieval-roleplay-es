#include <pp-hooks>

hook OnGameModeInit()
{
	Command_Describe("loremaster","Más o menos el rango de maestro del saber.","","herramientas del personal");
	Command_Describe("quizreset","Deje que un nombre vuelva a realizar el cuestionario de juego de roles y elimine la prohibición del cuestionario en su dirección.","","herramientas del personal");

	new answer[HELP_ANSWER_LEN];
	format(answer,sizeof(answer),"~w~Cada cuenta nueva realiza una breve prueba sobre el juego de roles aquí antes de crearla. Obtienes ~y~%d preguntas~w~ extraídas al azar y necesitas ~y~%d~w~ correctamente. Si no apruebas, puedes volver a intentarlo después de ~y~%d minutos~w~. Fallar los tiempos de %d dentro de las horas %d te prohibirá. Puedes apelar en nuestro Discord en ~y~%s~w~.",ACCOUNT_QUIZ_DRAW,ACCOUNT_QUIZ_PASS,ACCOUNT_QUIZ_COOLDOWN_MIN,ACCOUNT_QUIZ_CAP_FAILS,ACCOUNT_QUIZ_CAP_HOURS,ACCOUNT_QUIZ_APPEAL);
	Help_Register(HELP_SECTION_START,"¿Qué es el cuestionario de juego de roles?",answer,false);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué significa dentro y fuera del personaje?","~w~~y~En el personaje~w~ (EP) es lo que tu personaje dice y hace en el mundo. ~y~Fuera de personaje~w~ (FP) eres tú, el jugador. Mantenga la conversación FP breve y colóquela en ~y~/b~w~, el chat FP local.",true);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué es el metajuego?","~w~Usar algo que tu personaje no podría saber. Lo que lees en Discord, viste en una transmisión o escuchaste en ~y~/b~w~ permanece fuera del juego. Tu personaje solo sabe lo que vio y escuchó en el mundo.",true);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué son los juegos de poder?","~w~Forzar un resultado a alguien, o hacer lo que tu personaje no podía hacer. Escribe lo que tu personaje ~y~intenta~w~ y dale al otro jugador la oportunidad de reaccionar antes de representar lo que sucede.",true);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué significa jugar al miedo?","~w~Tu personaje quiere vivir. Con una espada en la garganta o superados en número, tienen miedo. Habla, cede o intenta escabullirte, como lo haría una persona real.",true);
	bcrypt_set_thread_limit(2);
}

hook OnMigrationRun()
{
	Migration_Add("account-1-accounts", "CREATE TABLE IF NOT EXISTS accounts (id INT UNSIGNED NOT NULL AUTO_INCREMENT, name VARCHAR(20) NOT NULL, password_hash CHAR(60) NOT NULL, email VARCHAR(120) NULL, admin_level TINYINT NOT NULL DEFAULT 0, registered_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, last_login_at DATETIME NULL, last_ip VARCHAR(45) NULL, banned_until DATETIME NULL, ban_reason VARCHAR(128) NULL, PRIMARY KEY (id), UNIQUE KEY idx_name (name)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("account-2-auth-log", "CREATE TABLE IF NOT EXISTS account_auth_log (id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT, account_id INT UNSIGNED NULL, username VARCHAR(20) NOT NULL, event_type VARCHAR(32) NOT NULL, ip VARCHAR(45) NOT NULL, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY (id), KEY idx_account (account_id), KEY idx_created (created_at)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("account-3-loremaster", "ALTER TABLE accounts ADD COLUMN IF NOT EXISTS loremaster TINYINT(1) NOT NULL DEFAULT 0");
	Migration_Add("account-4-whitelist", "ALTER TABLE accounts ADD COLUMN IF NOT EXISTS whitelist TINYINT NOT NULL DEFAULT 1");
	Migration_Add("account-5-quiz-attempts", "CREATE TABLE IF NOT EXISTS account_quiz_attempts (id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT, account_id INT UNSIGNED NULL, name VARCHAR(20) NOT NULL, ip VARCHAR(45) NOT NULL, score TINYINT NOT NULL, asked TINYINT NOT NULL, passed TINYINT(1) NOT NULL, cleared TINYINT(1) NOT NULL DEFAULT 0, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY (id), KEY idx_name (name, created_at), KEY idx_ip (ip, created_at)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
