#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo consigo una casa?","~w~Las familias de los pueblos alquilan habitaciones. Vaya al ~y~registro del condado~w~ en la casa del secretario del juez en Talmberg y pregúntele al mayordomo. Una habitación cuesta el alquiler de una temporada por adelantado.~n~~n~Tu habitación tiene un ~y~cofre~w~ y una cama, y la puerta de la casa se abre para ti por la noche. Puedes compartirlo con otra persona y equiparlo con tus propias sillas, cofres y barriles.");
	Help_Register(HELP_SECTION_SURVIVAL,"¿Por qué está tan oscuro por dentro?","~w~Por la noche se apaga el hogar y la casa queda a oscuras a menos que se encienda una ~y~vela~w~. Colócate donde pertenece una vela y presiona ~y~Y~w~ para encender una, o lleva tu propia luz.",false);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Qué pasa si no pago el alquiler?","~w~Cuando se agotan tus temporadas pagas, o no regresas durante tres semanas, la habitación regresa al condado. Todo lo que hay en tu cofre y tus muebles te espera debajo de ~y~Reclamaciones~w~ en tu bolso.",false);
	Command_Describe("house","Personal: listar casas y habitaciones, ir a una casa, encender su hogar, conceder o liberar una habitación.");
	Character_RegisterBusyCheck("Houses_BusyCheck");
	Boot_RegisterLoader("Houses_LoadOnBoot");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Houses_PromptContext");
    Keys_RegisterContext(KEY_YES,HOUSE_EXIT_KEY_PRIO,"Houses_ExitContext");
	AnimPreload_Register("INT_HOUSE");
	Houses_FindRegister();
	SetTimer("Houses_PromptTick",HOUSE_PROMPT_MS,true);
	SetTimer("Houses_DarkTick",2000,true);
	SetTimer("Houses_Tick",HOUSE_TICK_MS,true);
}

hook OnMigrationRun()
{
	Migration_Add("houses-1-holds", "CREATE TABLE IF NOT EXISTS home_holds (id INT UNSIGNED NOT NULL AUTO_INCREMENT, room_key VARCHAR(48) NOT NULL, character_id INT UNSIGNED NOT NULL, co_character_id INT UNSIGNED NOT NULL DEFAULT 0, since INT NOT NULL, paid_until INT NOT NULL, active_at INT NOT NULL, chest_id INT UNSIGNED NOT NULL DEFAULT 0, PRIMARY KEY (id), UNIQUE KEY uq_room (room_key), KEY idx_character (character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("houses-2-furniture", "CREATE TABLE IF NOT EXISTS home_furniture (id INT UNSIGNED NOT NULL AUTO_INCREMENT, room_key VARCHAR(48) NOT NULL, item INT NOT NULL, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, rx FLOAT NOT NULL, ry FLOAT NOT NULL, rz FLOAT NOT NULL, PRIMARY KEY (id), KEY idx_room (room_key)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
