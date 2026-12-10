#include <pp-hooks>

hook OnGameModeInit()
{
    new answer[HELP_ANSWER_LEN];
    format(answer,sizeof(answer),"~w~Presiona ~y~Caminar + N (Alt + N izquierda)~w~, elige ~y~Acuéstate~w~ y haz clic en ~y~Dormir~w~. Quédate quieto durante %d segundos para dormir en el suelo. Dormir alivia la fatiga, pero el suelo te deja menos descansado que una cama. Al moverse se detiene la animación.",FATIGUE_ROUGH_AFTER_MS / 1000);
    Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo duermo?",answer,true);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Por qué estoy cansado?","~w~El día te desgasta, más por la noche, en la silla y en el trabajo pesado. Cansado, tienes un poco menos de resistencia y manos más torpes en el trabajo; Agotado, un poco menos otra vez y puede que te pille un resfriado. Nunca te impide hacer nada.",true);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo descanso?","~w~Sentarse, sentarse junto al ~y~fuego~w~, sentarse en la posada o comer: cada uno lo facilita. Acuéstate en una ~y~cama~w~ y dormirás y despertarás descansado; lo mejor es tu propia cama, lo peor el suelo desnudo y peor aún el frío. Estar fuera una hora o más cuenta como una noche de sueño.",true);
	Command_Describe("fatigue","Personal: su cansancio, gorra y bandas de trabajo; /fatigue <0-100> lo establece.");
	SetTimer("Fatigue_Tick",1000,true);
	SetTimer("Fatigue_SaveTick",300000,true);
}

hook OnMigrationRun()
{
	Migration_Add("fatigue-1","CREATE TABLE IF NOT EXISTS character_fatigue (character_id INT UNSIGNED NOT NULL PRIMARY KEY, fatigue FLOAT NOT NULL DEFAULT 0, updated_at INT NOT NULL DEFAULT 0) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
