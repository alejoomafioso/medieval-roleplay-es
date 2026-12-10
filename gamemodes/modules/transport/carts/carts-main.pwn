#include <pp-hooks>

hook OnGameModeInit()
{
    AnimPreload_Register("BEACH");
    AnimPreload_Register("INT_OFFICE");
	Help_Register(HELP_SECTION_WORK,"¿Cómo muevo mercancías?","~w~Un ~y~carrito de mano~w~ que tiras a pie: úsalo de tu bolso para dejarlo, presiona ~y~Y~w~ al lado y selecciona Pull it. Se arrastra detrás de ti; camina, no corras. Un ~y~carro de caballos~w~ lo enganchas: sube hasta sus ejes y presiona ~y~Y~w~; bájate para dejarlo en pie.~n~~n~Ambos llevan una carga que abres con ~y~Y~w~. Ciérralo si lo dejas. Tomar el carrito de otra persona es un robo y la gente lo ve.");
	Command_Describe("cart","Personal: genera un carro de cualquier tipo, cuéntalos y elimina el que está cerca de ti.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Carts_PromptContext");
	SetTimer("Carts_Tick",CARTS_TICK_MS,true);
	SetTimer("Carts_PromptTick",500,true);
	Boot_RegisterLoader("Carts_LoadOnBoot");
}

hook OnMigrationRun()
{
	Migration_Add("transport_carts","CREATE TABLE IF NOT EXISTS carts (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, kind TINYINT NOT NULL, owner_character_id INT UNSIGNED NOT NULL DEFAULT 0, container_id INT UNSIGNED NOT NULL DEFAULT 0, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, a FLOAT NOT NULL, locked TINYINT NOT NULL DEFAULT 0, hitched_mount_id INT UNSIGNED NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

forward Carts_LoadOnBoot();

public Carts_LoadOnBoot()
{
	new loaded = await Carts_LoadAll();
	Log_Info("carts","%d carros",loaded);
	Boot_LoaderDone();
	return 1;
}
