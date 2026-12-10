stock Emotes_RegisterHelp()
{
    for (new category = 0;category < Emotes_GetCategoryCount();category++)
    {
        new name[24], question[HELP_QUESTION_LEN], answer[HELP_ANSWER_LEN] = "Escriba un comando y un número de variante listado, o use /animations para elegir. Muévete, presiona Sprint o escribe /sa para detenerte.";
        Emotes_GetCategoryName(category,name);
        format(question,sizeof(question),"¿Qué comandos están en %s?",name);

        new count = Emotes_GetCategoryEntries(category);

        for (new slot = 0;slot < count;slot++)
        {
            new emote = Emotes_GetCategoryEntry(category,slot), command[EMOTE_COMMAND_LEN], variants[EMOTE_VARIANTS_LEN];
            Emotes_GetCommand(emote,command);
            Emotes_FormatVariants(command,variants);

            if (slot != 0)
            {
                strcat(answer,", ");
            }

            if (Emotes_GetCommandEntries(command) > 1)
            {
                strcat(answer,sprintf("/%s [%s]",command,variants));
            }
            else
            {
                strcat(answer,sprintf("/%s",command));
            }
        }

        strcat(answer,".");
        Help_Register(HELP_SECTION_ROLEPLAY,question,answer,false);
    }

    for (new emote = 0;emote < Emotes_Count();emote++)
    {
        new command[EMOTE_COMMAND_LEN], name[EMOTE_NAME_LEN], variants[EMOTE_VARIANTS_LEN], description[COMMANDS_TEXT_LEN];
        Emotes_GetCommand(emote,command);

        if (Emotes_GetCommandEntry(command,0) != emote)
        {
            continue;
        }

        Emotes_GetName(emote,name);
        Emotes_FormatVariants(command,variants);

        if (!strcmp(command,"kiss"))
        {
            strcopy(description,"Las variantes de beso 1 a 6 desempeñan una pose en solitario. /kiss 7 le pide un abrazo y un beso a la persona más cercana a la que estás frente a ti.");
        }
        else if (Emotes_GetCommandEntries(command) > 1)
        {
            format(description,sizeof(description),"Juega un gesto. Variantes: %s. Muévete, presiona Sprint o escribe /sa para detenerte.",variants);
        }
        else
        {
            format(description,sizeof(description),"Reproducir %s. Muévete, presiona Sprint o escribe /sa para detenerte.",name);
        }

        Command_Describe(command,description,"","Animaciones");
    }

    new pairs[HELP_ANSWER_LEN] = "Los comandos emparejados le preguntan a la persona más cercana a la que te enfrentas. Responden con Caminar + N.";

    for (new kind = 0;kind < EMOTE_PAIR_COUNT;kind++)
    {
        new command[EMOTE_COMMAND_LEN];
        Emotes_GetPairCommand(kind,command);

        if (kind != 0)
        {
            strcat(pairs,", ");
        }

        if (Emotes_GetCommandEntries(command) > 1)
        {
            strcat(pairs,sprintf("/%s %d",command,Emotes_GetPairVariant(kind)));
        }
        else
        {
            strcat(pairs,sprintf("/%s",command));
            new describe[144];
            format(describe,sizeof(describe),"%s con la persona más cercana a la que te encuentres. Utiliza las reglas de consentimiento del menú de gestos.",g_EmotePairDefs[kind][E_EP_NAME]);
            Command_Describe(command,describe,"","Animaciones");
        }
    }

    strcat(pairs,". Para transportarlo se necesita alguien que esté caído o atado.");
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué comandos funcionan con otra persona?",pairs,false);
    Command_Describe("stopanim","Detén tu gesto actual o animación emparejada.","","Animaciones");
    Command_Describe("sa","Detén tu gesto actual o animación emparejada. Abreviatura de /stopanim.","","Animaciones");
}

#include <pp-hooks>

hook OnGameModeInit()
{
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo me siento, me inclino o me arrodillo?","~w~Presiona ~y~Caminar + N (Alt + N izquierda)~w~ o escribe ~y~/animations~w~ para abrir Emotes. Elige ~y~Sentado~w~, ~y~Inclinado~w~ o ~y~Arrodíllate y ora~w~, luego haz clic en una animación. Elija una variante numerada si el comando tiene varias. Muévete o presiona ~y~Caminar + N (Alt izquierda + N)~w~ nuevamente para detenerte. En una categoría, elija ~y~Fijar favoritos~w~ y haga clic en una animación para agregarla a la parte superior del menú.",false);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo me siento, saludo o bailo?","~w~Presiona ~y~Caminar + N (Alt + N izquierda)~w~ o escribe ~y~/animations~w~ para los gestos: sentarte, acostarte, inclinarte, arrodillarte y orar, gestos, saludos, inactivos, trabajo, baile y música. Se reproduce un gesto donde estás parado hasta que te mueves o presionas las teclas nuevamente. Fija tus favoritos en la parte superior.",true);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo le doy la mano, abrazo o bailo con alguien?","~w~Presiona ~y~Caminar + N (Alt + N izquierda)~w~ o escribe ~y~/animations~w~ para abrir Emotes. Elige ~y~Con otra persona~w~. Se les pregunta primero y responden con ~y~Walk + N~w~. Puedes cargar a alguien que esté caído o atado, o darle a un amigo un hombro en el que apoyarse.",false);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo reproduzco música?","~w~Usa un ~y~laúd~w~, ~y~flauta~w~ o ~y~tambor~w~ de tu bolso. Las personas cercanas a usted pueden darle propina; una posada guarda un pequeño bolso para un músico que toca en la habitación.",false);
	Command_Describe("animations","Abre el menú de gestos para sentarte, saludar, bailar o elegir otra animación.","","Hablando");
	Command_Describe("anims","Abre el menú de gestos. Abreviatura de /animations.","","Hablando");
    Emotes_RegisterHelp();
	Command_Describe("emote","Personal: juega un gesto por número.");
	Keys_RegisterContext(KEY_YES,KEYS_PRIO_MENU,"Perform_PromptContext");
	SetTimer("Emotes_PairTick",200,true);
	SetTimer("Perform_Tick",1000,true);

	for (new i = 0;i < sizeof(g_EmoteLibs);i++)
	{
		AnimPreload_Register(g_EmoteLibs[i]);
	}

	Perform_LendAnimsToPresets();
}

new const g_EmoteCutRows[] = {216, 217, 218, 403, 404};

stock Emotes_CutMigrationSql(bool:shift,characterid,dest[],size = sizeof(dest))
{
	new part[96];

	if (!shift)
	{
		strcopy(dest,"DELETE FROM character_emote_slots WHERE emote IN (",size);

		for (new i = 0;i < sizeof(g_EmoteCutRows);i++)
		{
			format(part,sizeof(part),"%s%d",i > 0 ? (", ") : (""),g_EmoteCutRows[i]);
			strcat(dest,part,size);
		}

		strcat(dest,")",size);
	}
	else
	{
		strcopy(dest,"UPDATE character_emote_slots SET emote = emote - (",size);

		for (new i = 0;i < sizeof(g_EmoteCutRows);i++)
		{
			format(part,sizeof(part),"%s(emote > %d)",i > 0 ? (" + ") : (""),g_EmoteCutRows[i]);
			strcat(dest,part,size);
		}

		format(part,sizeof(part),") WHERE emote > %d",g_EmoteCutRows[0]);
		strcat(dest,part,size);
	}

	if (characterid > 0)
	{
		format(part,sizeof(part)," AND character_id = %d",characterid);
		strcat(dest,part,size);
	}
}

hook OnMigrationRun()
{
	Migration_Add("emotes-1-slots","CREATE TABLE IF NOT EXISTS character_emote_slots (character_id INT UNSIGNED NOT NULL, slot TINYINT NOT NULL, emote SMALLINT NOT NULL, PRIMARY KEY (character_id, slot)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("emotes-2-poses-removed","DELETE FROM character_emote_slots WHERE emote BETWEEN 107 AND 110");
	Migration_Add("emotes-3-poses-closed-up","UPDATE character_emote_slots SET emote = emote - 4 WHERE emote > 110");
	new sql[320];
	Emotes_CutMigrationSql(false,0,sql);
	Migration_Add("emotes-4-private-and-squat-removed",sql);
	Emotes_CutMigrationSql(true,0,sql);
	Migration_Add("emotes-5-private-and-squat-closed-up",sql);
}
