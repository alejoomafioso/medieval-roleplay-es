#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_START,"¿Cómo me comunico con el personal?","~w~Abre ~y~/help~w~ y elige ~y~Pregunta al personal~w~. Di lo que está mal, fuera de lo normal y menciona la identificación del otro jugador si se trata de alguien. Un miembro del personal le responde en el chat y puede acudir a usted.",true);
	Command_Describe("staff","Personal: el panel del personal: quién está, informes, acciones sobre un jugador.");
	Command_Describe("reports","Personal: abrir informes, reclamar, contestar, visitar y cerrar.");
	Command_Describe("a","Personal: charla del personal.");
	Command_Describe("duty","Personal: dentro o fuera de servicio.");
	Command_Describe("spec","Personal: observar a un jugador; otra vez para parar.");
	Command_Describe("inspect","Personal: ficha de un personaje: cuerpo, necesidades, bolso, habilidades, fe, casa, ley, historial.");
	Command_Describe("warn","Personal: una advertencia en el historial de un jugador.");
	Command_Describe("warnings","Personal: las advertencias de un jugador.");
	Command_Describe("goto","Personal: acudir a un jugador.");
	Command_Describe("gethere","Administrador: tráete un jugador.");
	Command_Describe("heal","Admin: restaura la salud, limpia heridas y sangrado, reanima y restablece las necesidades. /heal [jugador]; por defecto, a ti mismo.");
	Command_Describe("revive","Admin: ayuda a levantarse a un jugador derribado. /revive [jugador]; por defecto, a ti mismo.");
	Command_Describe("unstick","Personal: cierra paneles, acciones, combate y montura; vuelve al suelo. /unstick [jugador]; por defecto, a ti mismo.");
	Command_Describe("tp","Personal: /tp <x> <y> <z> [interior] [mundo]. Si omites interior y mundo, se conservan los actuales.");
	Command_Describe("kick","Administrador: expulsar a un jugador.");
	Command_Describe("ban","Administrador: prohibir una cuenta y su dirección; más de una semana necesita un segundo miembro del personal.");
	Command_Describe("unban","Administrador: levante las prohibiciones en una cuenta.");
	Command_Describe("jail","Administrador: Cárcel OOC por algunos minutos.");
	Command_Describe("unjail","Administrador: dejar salir a un jugador de la cárcel OOC.");
	Command_Describe("freeze","Administrador: mantenga quieto a un jugador.");
	Command_Describe("unfreeze","Administrador: deja que un jugador retenido se mueva.");
	Command_Describe("logs","Administrador: el registro del personal.");
	Command_Describe("crier","Maestro de tradiciones: publica un aviso en la pestaña Eventos para el pregonero.");
	Command_Describe("setstaff","Gestión: establece el nivel del personal de un jugador, o da o toma el rol de maestro de tradición o equipo de facción.");
	Command_Describe("giveitem","Gestión: dar un artículo.");
	Command_Describe("givecoin","Gestión: dar moneda.");
	Command_Describe("shutdown","Gestión: reinicie el servidor después de unos minutos, advirtiendo a todos.");
	Command_Describe("seat","Equipo de facción: sentar o destituir al duque, al conde o a un regente (regla de dos personas).");
	SetTimer("Staff_JailTick",STAFF_JAIL_TICK_MS,true);
}

hook OnMigrationRun()
{
	Migration_Add("staff-1-roles","CREATE TABLE IF NOT EXISTS staff_roles (account_id INT UNSIGNED NOT NULL, role TINYINT NOT NULL, granted_by INT UNSIGNED NOT NULL DEFAULT 0, granted_at INT NOT NULL, PRIMARY KEY (account_id, role)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("staff-2-tickets","CREATE TABLE IF NOT EXISTS tickets (id INT UNSIGNED NOT NULL AUTO_INCREMENT, reporter_account_id INT UNSIGNED NOT NULL, target_account_id INT UNSIGNED NULL, text VARCHAR(256) NOT NULL, state TINYINT NOT NULL DEFAULT 0, claimed_by INT UNSIGNED NULL, created_at INT NOT NULL, closed_at INT NULL, PRIMARY KEY (id), KEY state (state)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("staff-3-actions","CREATE TABLE IF NOT EXISTS staff_actions (id INT UNSIGNED NOT NULL AUTO_INCREMENT, staff_account_id INT UNSIGNED NOT NULL DEFAULT 0, action VARCHAR(32) NOT NULL, target VARCHAR(64) NOT NULL, detail VARCHAR(256) NOT NULL DEFAULT '', at INT NOT NULL, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("staff-4-warnings","CREATE TABLE IF NOT EXISTS warnings (id INT UNSIGNED NOT NULL AUTO_INCREMENT, account_id INT UNSIGNED NOT NULL, staff_account_id INT UNSIGNED NOT NULL DEFAULT 0, reason VARCHAR(144) NOT NULL, at INT NOT NULL, PRIMARY KEY (id), KEY account_id (account_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("staff-5-bans","CREATE TABLE IF NOT EXISTS bans (id INT UNSIGNED NOT NULL AUTO_INCREMENT, account_id INT UNSIGNED NULL, ip VARCHAR(45) NULL, until INT NOT NULL DEFAULT 0, reason VARCHAR(144) NOT NULL, staff_account_id INT UNSIGNED NOT NULL DEFAULT 0, at INT NOT NULL, lifted TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (id), KEY account_id (account_id), KEY ip (ip)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("staff-6-jail","CREATE TABLE IF NOT EXISTS staff_jail (account_id INT UNSIGNED NOT NULL, until INT NOT NULL, reason VARCHAR(144) NOT NULL, staff_account_id INT UNSIGNED NOT NULL DEFAULT 0, PRIMARY KEY (account_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("staff-7-actions-target","ALTER TABLE staff_actions MODIFY target VARCHAR(192) NOT NULL");
}
