#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo consigo un caballo?","~w~Cómpralo al ~y~comerciante de caballos~w~ en el patio de caballos de Talmberg o en el establo exterior, o domestica a uno salvaje en los prados: camina lentamente con un ~y~ cabestro y una cuerda~w~ y presiona ~y~Y~w~. Los ~y~comerciantes~w~ del mercado venden el cabestro y la cuerda. También necesitas uno para guiar un caballo que aún no te es devoto. Puedes quedarte con dos caballos.",true);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo cuido a mi caballo?","~w~Espera y presiona ~y~Y~w~. Aliméntalo con ~y~avena o heno~w~, riégalo en un abrevadero o en un arroyo, cepillalo con ~y~paja~w~, cállalo con ~y~herraduras~w~ de herrero y ponle una ~y~manta~w~ en invierno. Un caballo hambriento no galopará por mucho tiempo. Uno muere de hambre.",true);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo llamo a mi caballo?","~w~Mantén presionado ~y~F~w~ sin ningún caballo cerca. Viene de más lejos cuanto más confía en ti. La confianza crece cuando lo montas, lo alimentas y lo cuidas todos los días.",true);
	Help_Register(HELP_SECTION_WORK,"¿Qué hace un establo?","~w~Habla con el guardián. Un caballo de establo está a salvo de los ladrones y del invierno: 2 pfennig al día, 5 con pienso. Paga cuando lo recojas; después de diez días sin pagar, se vende. Los cuidadores también tratan enfermedades, castran sementales, leen la sangre de un caballo y arreglan las coberturas.",false);
	Help_Register(HELP_SECTION_WORK,"¿Cómo crío caballos?","~w~Lleva una yegua en temporada a un cuidador de establos en primavera o verano y reserva una cobertura con un semental en el semental allí. Ella da a luz once días después; el potro la sigue y crece diez días después. Los potros toman sus rasgos de ambos padres.",false);
	Help_Register(HELP_SECTION_WORK,"¿Cuáles son los rasgos de un caballo?","~w~Velocidad, resistencia, salud y temperamento, cada uno en tres pasos. Los caballos pueden ocultar un rasgo más débil que transmiten a sus potros. Un guardián puede leer la sangre oculta pagando una tarifa.",false);
	Command_Describe("horses","Personal: dar o domesticar caballos de prueba, establecer vínculos, necesidades y edades, parir, matar, volver a enrollar al comerciante.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Horses_CarePromptContext");
	SetTimer("Horses_RideTick",1000,true);
	SetTimer("Horses_CareTick",500,true);
	SetTimer("Horses_HudTick",1000,true);
	SetTimer("Horses_SaveTick",HORSES_SAVE_MS,true);
	Boot_RegisterLoader("Horses_LoadOnBoot");
}

hook OnMigrationRun()
{
	Migration_Add("horses-1-horses","CREATE TABLE IF NOT EXISTS horses (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, name VARCHAR(24) NOT NULL DEFAULT '', owner_character_id INT UNSIGNED NULL, type TINYINT NOT NULL DEFAULT 0, sex TINYINT NOT NULL DEFAULT 0, breed TINYINT NOT NULL DEFAULT 0, sire_id INT UNSIGNED NULL, dam_id INT UNSIGNED NULL, inbred TINYINT NOT NULL DEFAULT 0, born_day INT NOT NULL DEFAULT 0, genes CHAR(20) NOT NULL DEFAULT '', proven SMALLINT NOT NULL DEFAULT 0, revealed TINYINT NOT NULL DEFAULT 0, bond TINYINT NOT NULL DEFAULT 0, hunger FLOAT NOT NULL DEFAULT 100, thirst FLOAT NOT NULL DEFAULT 100, condition_pct FLOAT NOT NULL DEFAULT 80, shoes_wear INT NOT NULL DEFAULT -1, needs_at INT NOT NULL DEFAULT 0, bond_day INT NOT NULL DEFAULT 0, gain_ride TINYINT NOT NULL DEFAULT 0, gain_feed TINYINT NOT NULL DEFAULT 0, groomed TINYINT NOT NULL DEFAULT 0, called TINYINT NOT NULL DEFAULT 0, forced TINYINT NOT NULL DEFAULT 0, touched_day INT NOT NULL DEFAULT 0, status TINYINT NOT NULL DEFAULT 0, location_kind TINYINT NOT NULL DEFAULT 0, stable_id INT UNSIGNED NULL, stabled_day INT NOT NULL DEFAULT 0, feed_included TINYINT NOT NULL DEFAULT 0, hold_until INT NOT NULL DEFAULT 0, saddlebag_container_id INT UNSIGNED NULL, x FLOAT NOT NULL DEFAULT 0, y FLOAT NOT NULL DEFAULT 0, z FLOAT NOT NULL DEFAULT 0, a FLOAT NOT NULL DEFAULT 0, in_foal_by INT UNSIGNED NULL, covered_day INT NOT NULL DEFAULT 0, due_day INT NOT NULL DEFAULT 0, foal_genes CHAR(20) NOT NULL DEFAULT '', foal_inbred TINYINT NOT NULL DEFAULT 0, foal_sire_breed TINYINT NOT NULL DEFAULT 0, covered_season INT NOT NULL DEFAULT 0, covers TINYINT NOT NULL DEFAULT 0, covers_season INT NOT NULL DEFAULT 0, stud_fee INT NOT NULL DEFAULT -1, lame_until INT NOT NULL DEFAULT 0, sick_until INT NOT NULL DEFAULT 0, last_ridden INT NOT NULL DEFAULT 0, lend_character_id INT UNSIGNED NOT NULL DEFAULT 0, lend_until INT NOT NULL DEFAULT 0, blanket TINYINT NOT NULL DEFAULT 0, created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, KEY idx_owner (owner_character_id, status), KEY idx_stable (stable_id, location_kind)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("horses-2-stables","CREATE TABLE IF NOT EXISTS horse_stables (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, name VARCHAR(64) NOT NULL, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, capacity TINYINT NOT NULL DEFAULT 12, fee_pfennig INT NOT NULL DEFAULT 2, keeper_character_id INT UNSIGNED NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("horses-4-stables-name","ALTER TABLE horse_stables MODIFY name VARCHAR(64) NOT NULL");
	Migration_Add("horses-3-events","CREATE TABLE IF NOT EXISTS horse_events (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, horse_id INT UNSIGNED NOT NULL, at INT NOT NULL, kind TINYINT NOT NULL, actor_character_id INT UNSIGNED NULL, note VARCHAR(48) NOT NULL DEFAULT '', KEY idx_horse (horse_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

forward Horses_LoadOnBoot();

public Horses_LoadOnBoot()
{
	await Horses_LoadStables();
	Horses_PlaceKeepers();
	new wild = Horses_SpawnAllWild();
	Horses_DailySweep();
	Log_Info("horses","%d establos, %d caballos salvajes en %d prados",HORSE_SEED_STABLES,wild,HORSE_SEED_MEADOWS);
	Boot_LoaderDone();
	return 1;
}

hook OnGameModeExit()
{
	Horses_FlushDirty();
}
