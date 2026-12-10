#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Qué hago cuando se quema una casa?","~w~Cuando suene la campana, lleva un ~y~cubo~w~ a un abrevadero, un pozo o al río y presiona ~y~Y~w~ para llenarlo, luego ~y~Y~w~ nuevamente junto al fuego para tirar. Los lanzamientos muy juntos de varias personas apagan el fuego mucho más rápido. No te quedes en las llamas y sal de una casa llena de humo.",true);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Qué pasa con una casa quemada?","~w~Una casa abandonada ardiendo es destruida: nadie puede entrar, lo que había en sus cofres se pierde y los puestos de trabajo en ella se detienen. Cualquiera puede pagar a los carpinteros de su puerta, un florín al condado, y al amanecer siguiente ya está en pie.",false);
	Command_Describe("fire","Personal: enumerar los incendios y encender uno, apagarlo, destripar o reconstruir un edificio, calentarlo.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_SCENE,"Fire_PromptContext");
	SetTimer("Fire_Tick",FIRE_TICK_MS,true);
	SetTimer("Fire_PromptTick",FIRE_PROMPT_MS,true);
	Boot_RegisterLoader("Fire_LoadOnBoot","Notices_LoadOnBoot");
}

hook OnMigrationRun()
{
	Migration_Add("fire-1-buildings","CREATE TABLE IF NOT EXISTS buildings (id INT UNSIGNED NOT NULL AUTO_INCREMENT, building_key VARCHAR(16) NOT NULL, county_id INT NULL, x FLOAT NOT NULL DEFAULT 0, y FLOAT NOT NULL DEFAULT 0, z FLOAT NOT NULL DEFAULT 0, radius FLOAT NOT NULL DEFAULT 0, flammable TINYINT NOT NULL DEFAULT 1, state TINYINT NOT NULL DEFAULT 0, burned_at INT NOT NULL DEFAULT 0, rebuild_paid TINYINT NOT NULL DEFAULT 0, workplace_id INT NULL, home_id INT NULL, PRIMARY KEY (id), UNIQUE KEY building_key (building_key)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("fire-2-fires","CREATE TABLE IF NOT EXISTS fires (id INT UNSIGNED NOT NULL AUTO_INCREMENT, building_key VARCHAR(16) NULL, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, intensity TINYINT NOT NULL, started_at INT NOT NULL, cause TINYINT NOT NULL, arsonist INT UNSIGNED NOT NULL DEFAULT 0, ended_at INT NOT NULL DEFAULT 0, outcome TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

forward Fire_LoadOnBoot();

public Fire_LoadOnBoot()
{
	new gutted = await Fire_Load();
	Log_Info("fire","%d edificios pueden arder, %d destripar",FIRE_SEED_BUILDINGS,gutted);
	Boot_LoaderDone();
	return 1;
}
