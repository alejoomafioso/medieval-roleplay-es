#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_WORK,"¿Cómo cazo?","~w~Compra una licencia de caza para la temporada al mayordomo de la fortaleza ducal; cazar sin un animal protegido o en temporada de veda es caza furtiva. Derriba la presa con un arco o una lanza. Practique caza menor con ~y~Y~w~; viste a un ciervo, jabalí, lobo u oso donde cayó con un cuchillo (~y~Y~w~ en el cuerpo), o ponle al hombro con ~y~Walk + Y~w~ para el carnicero. Un cuerpo que se deja tendido se pudre al cabo de 15 minutos, y los restos de uno vestido desaparecen 15 minutos después del vendaje.",true);
	Help_Register(HELP_SECTION_WORK,"¿Cómo funcionan las trampas?","~w~Usa una trampa o una trampa de tu bolso para colocarla donde estás, o una pala para cavar un hoyo. Las trampas toman liebres, conejos, zorros y faisanes; una trampa para pies contiene ciervos, jabalíes y lobos, y cualquiera que pise en ella; un foso alberga jabalíes, lobos y osos. El cebo atrae la caza hacia una trampa desde lejos. Saltar o tomar la trampa de otra persona es un robo.",true);
	Help_Register(HELP_SECTION_WORK,"¿Necesito licencia para cortar madera o mina?","~w~Sí. La caza, la tala de árboles y la minería son derechos del conde: compre una licencia para la temporada al mayordomo de la fortaleza ducal. Trabajar sin uno es cazar furtivamente si alguien te ve.",true);
	Help_Register(HELP_SECTION_WORK,"¿Existe recompensa por los lobos?","~w~Sí. El mayordomo de la fortaleza ducal paga la recompensa del condado por cada piel de lobo que entregues.",false);
	Command_Describe("hunt","Personal: información de caza, colocar un cadáver, conceder una licencia, colocar una trampa, limpiar las trampas.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Hunting_PromptContext");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Hunting_TrapContext");
	SetTimer("Hunting_Sweep",HUNTING_SWEEP_MS,true);
	SetTimer("Hunting_PromptTick",HUNTING_PROMPT_MS,true);
	SetTimer("Hunting_TrapTick",HUNTING_TRAP_TICK_MS,true);
	Boot_RegisterLoader("Hunting_LoadOnBoot");
}

hook OnMigrationRun()
{
	Migration_Add("hunting-1-licences","CREATE TABLE IF NOT EXISTS licences (character_id INT UNSIGNED NOT NULL, licence TINYINT NOT NULL, season_index INT NOT NULL, PRIMARY KEY (character_id, licence)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("hunting-2-traps","CREATE TABLE IF NOT EXISTS traps (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind TINYINT NOT NULL, x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, a FLOAT NOT NULL, owner_character_id INT UNSIGNED NOT NULL, armed TINYINT NOT NULL DEFAULT 1, baited TINYINT NOT NULL DEFAULT 0, caught_species TINYINT NOT NULL DEFAULT -1, set_at INT NOT NULL, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

forward Hunting_LoadOnBoot();

public Hunting_LoadOnBoot()
{
	new cleared = 0;

	for (new node = 0;node < WORK_MAX_NODES;node++)
	{
		if (!Work_IsValidNode(node))
		{
			continue;
		}

		new key[WORK_KIND_KEY_LEN];
		Work_GetKindKey(Work_GetTargetKind(WORK_TARGET_NODE,node),key);

		if (!strcmp(key,"kill") || !strcmp(key,"kill_boar") || !strcmp(key,"kill_wolf") || !strcmp(key,"kill_bear"))
		{
			Work_DeleteNode(node);
			cleared++;
		}
	}

	new traps = await Hunting_LoadTraps();
	Log_Info("hunting","%d trampas colocadas, %d muertes antiguas eliminadas",traps,cleared);
	Boot_LoaderDone();
	return 1;
}
