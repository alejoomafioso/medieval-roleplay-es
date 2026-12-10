#include <pp-hooks>

hook OnGameModeInit()
{
	Boot_RegisterLoader("Orders_LoadOnBoot");
	Command_Describe("orders","Personal: enumerar, rodar, caducar o despejar diligencias, establecer buena voluntad, deberes diarios, deberes y garantías.");
	SetTimer("Contracts_Tick",60000,true);
	Help_Register(HELP_SECTION_WORK,"¿Cómo encuentro trabajo cuando no hay nadie más cerca?","~w~El pueblo siempre necesita manos. El ~y~posadero~w~, el ~y~sacerdote~w~, un ~y~maestro de patio~w~, el ~y~alguacil~w~ en Talmberg y el ~y~alguacil~w~ en el puesto de la fortaleza recados al amanecer: acércate y recoge ~y~recados~w~, o lee el ~y~Pestaña Trabajo~w~ de cualquier tablón de anuncios. Tome hasta tres, lleve los bienes a quien lo solicite y el tesoro del condado le pagará aproximadamente las tres cuartas partes de su valor.");
	Help_Register(HELP_SECTION_WORK,"¿Por qué no puedo hacer algunos recados?","~w~Algunos recados solo llegan a manos que quien los dona conoce. Cada recado que les llevas genera ~y~buena voluntad~w~ con ese donante, más por bienes muy por encima de las estrellas solicitadas, y mejores recados abiertos. Seis entregas al día como máximo.",false);
	Help_Register(HELP_SECTION_WORK,"¿Cuáles son los deberes de la temporada?","~w~Cada estación el pueblo pide algo de cada mano: semillas y cercas para el regidor en primavera, heno y hierbas recogidas por la luna en verano, los días de cosecha y el ~y~diezmo~w~ en otoño, leña para la capilla y la cárcel en invierno, y pan para el sacerdote en los días festivos. Pagan un poco del tesoro del condado y ganan buena voluntad; el diezmo es un impuesto y no paga nada. Se pierde uno y el donante recuerda; Si pierdes el diezmo, quedará como una ~y~deuda~w~ que aún puedes pagar.");
	Help_Register(HELP_SECTION_WORK,"¿Cómo le pido bienes a otros jugadores?","~w~En la pestaña ~y~Trabajo~w~ de un tablón de anuncios, selecciona ~y~Publicar un contrato~w~: nombra los productos, cuántos, las estrellas y tu paga. La moneda sale inmediatamente de tu bolso y el tablero la retiene. Quien lo toma entrega en cualquier tablero: la mercancía llega a ti y la moneda a ellos. Si nadie entrega en cuatro días, recuperas tu moneda.");
	Help_Register(HELP_SECTION_START,"¿Dónde puedo ver las tareas que he aceptado?","~w~Abre el panel de tu personaje y haz clic en ~y~Libro mayor > Tus tareas~w~. Allí aparecen tus recados aceptados, paquetes familiares y contratos con su destino, recompensa y tiempo restante. Haga clic en una tarea para obtener detalles o para abandonarla.");
	Help_Register(HELP_SECTION_WORK,"¿Cómo encuentro tareas sugeridas?","~w~Abrir ~y~Libro mayor > Sugerido~w~ para diligencias pendientes dentro de 200 metros, contratos y tareas estacionales. Haga clic en una fila para ver cómo tomarla. Los recados familiares comienzan hablando con el donante con ~y~Y~w~.");
	Help_Register(HELP_SECTION_START,"¿Puedo escribir mis propios objetivos en el libro mayor?","~w~Haz clic en ~y~Tus objetivos > Escribe un objetivo~w~ en el Libro mayor. Puedes quedarte con ocho objetivos, darles una fecha y tacharlos. Los objetivos completados permanecen en Tus objetivos, donde puedes eliminarlos. Las sugerencias que le hayan dado pueden mantenerse como objetivos o descartarse.",false);
	Help_Register(HELP_SECTION_WORK,"¿Puedo convertirme en artesano sin contar?","~w~Aunque el condado no cuenta, el ~y~mayordomo~w~ en la fortaleza ducal otorga una ~y~autorización de artesano~w~ mediante prueba: tres recados de un oficio entregados con tres estrellas o más en una temporada, nivel cinco en el oficio y la tarifa de petición.",false);
	Help_Register(HELP_SECTION_WORK,"¿Hay algo que recoger en el camino?","~w~Sí. Arbustos de bayas, huertos de hierbas, árboles caídos del cielo y terrenos de excavación bordean la carretera de Talmberg al monasterio. Cada uno toma una escena corta y se recarga con el tiempo.",false);
}

hook OnMigrationRun()
{
	Migration_Add("orders_v1","CREATE TABLE IF NOT EXISTS orders (id INT AUTO_INCREMENT PRIMARY KEY, giver_key VARCHAR(32) NOT NULL, def INT NOT NULL, item INT NOT NULL, qty INT NOT NULL, min_stars TINYINT NOT NULL DEFAULT 1, pay INT NOT NULL, posted_day INT NOT NULL, expires_day INT NOT NULL, taken_by INT NULL, KEY (giver_key), KEY (taken_by))");
	Migration_Add("order_goodwill_v1","CREATE TABLE IF NOT EXISTS order_goodwill (character_id INT NOT NULL, giver_key VARCHAR(32) NOT NULL, goodwill INT NOT NULL DEFAULT 0, PRIMARY KEY (character_id, giver_key))");
	Migration_Add("order_daily_v1","CREATE TABLE IF NOT EXISTS order_daily (character_id INT NOT NULL PRIMARY KEY, day INT NOT NULL, count INT NOT NULL DEFAULT 0)");
	Migration_Add("order_duty_marks_v1","CREATE TABLE IF NOT EXISTS order_duty_marks (character_id INT NOT NULL, season_key INT NOT NULL, duty INT NOT NULL, state TINYINT NOT NULL, PRIMARY KEY (character_id, season_key, duty))");
	Migration_Add("order_contracts_v1","CREATE TABLE IF NOT EXISTS order_contracts (id INT AUTO_INCREMENT PRIMARY KEY, poster_id INT NOT NULL, poster_name VARCHAR(32) NOT NULL, item INT NOT NULL, qty INT NOT NULL, min_stars TINYINT NOT NULL DEFAULT 1, pay INT NOT NULL, expires_at INT NOT NULL, taken_by INT NULL, KEY (poster_id))");
	Migration_Add("order_trials_v1","CREATE TABLE IF NOT EXISTS order_trials (character_id INT NOT NULL, trade INT NOT NULL, season_key INT NOT NULL, count INT NOT NULL DEFAULT 0, PRIMARY KEY (character_id, trade, season_key))");
	Migration_Add("order_warrants_v1","CREATE TABLE IF NOT EXISTS order_warrants (character_id INT NOT NULL, trade INT NOT NULL, granted_by VARCHAR(16) NOT NULL, granted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY (character_id, trade))");
	Migration_Add("ledger_goals_v1","CREATE TABLE IF NOT EXISTS ledger_goals (id INT AUTO_INCREMENT PRIMARY KEY, character_id INT NOT NULL, kind TINYINT NOT NULL DEFAULT 0, text VARCHAR(80) NOT NULL, due_day INT NULL, done TINYINT NOT NULL DEFAULT 0, KEY (character_id))");
}

hook Character_OnLoaded(playerid,characterid)
{
	Orders_LoadCharacter(playerid,characterid);
}

hook Character_OnUnloaded(playerid)
{
	Orders_ResetPlayer(playerid);
	Orders_ResetDuties(playerid);
	Orders_ResetSteward(playerid);
	Ledger_Reset(playerid);
}

hook OnPlayerConnect(playerid)
{
	Orders_ResetPlayer(playerid);
	Orders_ResetDuties(playerid);
	Orders_ResetSteward(playerid);
	Ledger_Reset(playerid);
}

hook Calendar_OnDay(day,month,year)
{
	#pragma unused day, month, year
	SetTimer("Orders_DayDeferred",0,false);
}

hook Calendar_OnSeason(season)
{
	SetTimerEx("Orders_SeasonDeferred",0,false,"ddd",Orders_SeasonKey() - 1,(season + _:SEASON_COUNT - 1) % _:SEASON_COUNT,season);
}

hook Tutorial_OnFinished(playerid)
{
	SetTimerEx("Orders_TutorialTipDeferred",0,false,"dd",playerid,Account_GetToken(playerid));
}
