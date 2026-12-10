enum
{
    DIALOGUE_GROUP_GREETING,
    DIALOGUE_GROUP_WORK,
    DIALOGUE_GROUP_FAMILY,
    DIALOGUE_GROUP_VILLAGE,
    DIALOGUE_GROUP_ROLE,
    DIALOGUE_GROUP_COUNT,
}

enum E_DIALOGUE_TOPIC
{
    E_DIALOGUE_TOPIC_GROUP,
    E_DIALOGUE_TOPIC_ID,
    E_DIALOGUE_TOPIC_LINE[CHAT_LINE_MAX],
}

static const s_DialogueTopics[][E_DIALOGUE_TOPIC] = {
    {DIALOGUE_GROUP_GREETING, DIALOGUE_TOPIC_HELLO, "Buen día para ti."},
    {DIALOGUE_GROUP_GREETING, DIALOGUE_TOPIC_NAME, "¿Quién eres?"},
    {DIALOGUE_GROUP_GREETING, DIALOGUE_TOPIC_THANKS, "Gracias."},
    {DIALOGUE_GROUP_WORK, DIALOGUE_TOPIC_WORK, "¿Tienes algún trabajo para mí?"},
    {DIALOGUE_GROUP_WORK, DIALOGUE_TOPIC_PLAN, "¿Qué estás haciendo?"},
    {DIALOGUE_GROUP_FAMILY, DIALOGUE_TOPIC_MEAL, "¿Puedo comer aquí?"},
    {DIALOGUE_GROUP_FAMILY, DIALOGUE_TOPIC_FAMILY, "Cuéntame sobre tu familia."},
    {DIALOGUE_GROUP_VILLAGE, DIALOGUE_TOPIC_NEWS, "¿Alguna novedad en el pueblo?"},
    {DIALOGUE_GROUP_VILLAGE, DIALOGUE_TOPIC_WEATHER, "¿Qué opinas del clima?"},
    {DIALOGUE_GROUP_VILLAGE, DIALOGUE_TOPIC_INN, "¿Dónde está la posada?"},
    {DIALOGUE_GROUP_VILLAGE, DIALOGUE_TOPIC_CHURCH, "¿Dónde está la iglesia?"},
    {DIALOGUE_GROUP_VILLAGE, DIALOGUE_TOPIC_ROADS, "¿Son seguras las carreteras?"},
    {DIALOGUE_GROUP_VILLAGE, DIALOGUE_TOPIC_THIEVES, "¿Qué les pasa a los ladrones aquí?"},
    {DIALOGUE_GROUP_ROLE, DIALOGUE_TOPIC_GOODS, "¿Qué vendes?"},
    {DIALOGUE_GROUP_ROLE, DIALOGUE_TOPIC_PRICE, "¿Cuánto cuesta?"},
    {DIALOGUE_GROUP_ROLE, DIALOGUE_TOPIC_TRADE, "Me gustaría negociar con usted."}
};

static const s_DialogueRoleTopics[ACTOR_ROLE_COUNT][96] = {
    "¿Cómo están las cosechas esta temporada?",
    "¿Cómo son tus animales?",
    "¿Cómo va tu hogar?",
    "¿Qué juegos juegas?",
    "¿Cómo era el pueblo cuando eras joven?",
    "Cuéntame sobre tu oficio.",
    "¿Cómo está el pan hoy?",
    "¿Qué noticias has oído en la posada?",
    "¿Cómo van los negocios en el mercado?",
    "¿Qué está pasando en el bosque?",
    "¿Cómo es la pesca?",
    "¿Qué se habla de impuestos?",
    "¿Cómo están los enfermos en el pueblo?",
    "¿Cómo anda el molino?",
    "¿Cómo es una jornada de trabajo aquí?",
    "¿Cómo es servir a este hogar?",
    "¿Cómo es la vida en el pueblo?",
    "¿Cómo es el comercio por las carreteras?",
    "¿Qué está pasando en la parroquia?",
    "¿Qué novedades has traído?",
    "¿Cómo es la vida en la cárcel?",
    "¿Cómo va el reloj?",
    "¿Cómo es el entrenamiento en el patio?",
    "¿Cómo están los caballos?",
    "¿Qué novedades llevas por las carreteras?",
    "¿Por qué vives aquí?",
    "¿Cómo se gobierna el pueblo?",
    "¿Alguna noticia del tribunal?"
};

#define DIALOGUE_WHERE_MAX (6)

stock Dialogue_GetFamilyTopic(actor, choice)
{
    return Families_GetMemberTopic(Families_GetMemberOfActor(actor), choice);
}

forward bool:Dialogue_TopicShown(actor, topic);

stock bool:Dialogue_IsWhereTarget(actor, target)
{
    new targets[DIALOGUE_WHERE_MAX], count = Days_WhereTargets(Families_GetMemberOfActor(actor), targets);

    for (new i = 0; i < count; i++)
    {
        if (targets[i] == target)
        {
            return true;
        }
    }

    return false;
}

stock Dialogue_GetTopicCount(actor, group)
{
    if (!Actors_IsValid(actor) || group < 0 || group >= DIALOGUE_GROUP_COUNT)
    {
        return 0;
    }

    new count = 0;

    for (new i = 0; i < sizeof(s_DialogueTopics); i++)
    {
        if (s_DialogueTopics[i][E_DIALOGUE_TOPIC_GROUP] == group && Dialogue_TopicShown(actor, s_DialogueTopics[i][E_DIALOGUE_TOPIC_ID]))
        {
            count++;
        }
    }

    if (group == DIALOGUE_GROUP_FAMILY)
    {
        count += Families_GetMemberTopicCount(Families_GetMemberOfActor(actor));
    }
    else if (group == DIALOGUE_GROUP_ROLE)
    {
        count += 1 + Families_GetTradeRowCount(Families_GetVoiceOwner(actor));
    }
    else if (group == DIALOGUE_GROUP_VILLAGE)
    {
        new targets[DIALOGUE_WHERE_MAX];
        count += Days_WhereTargets(Families_GetMemberOfActor(actor), targets);
    }

    return count;
}

stock Dialogue_GetTopicId(actor, group, choice, &extra = -1)
{
    extra = -1;

    if (choice < 0 || choice >= Dialogue_GetTopicCount(actor, group))
    {
        return -1;
    }

    for (new i = 0; i < sizeof(s_DialogueTopics); i++)
    {
        if (s_DialogueTopics[i][E_DIALOGUE_TOPIC_GROUP] == group && Dialogue_TopicShown(actor, s_DialogueTopics[i][E_DIALOGUE_TOPIC_ID]) && choice-- == 0)
        {
            return s_DialogueTopics[i][E_DIALOGUE_TOPIC_ID];
        }
    }

    if (group == DIALOGUE_GROUP_ROLE)
    {
        if (choice == 0)
        {
            return DIALOGUE_TOPIC_ROLE;
        }

        extra = Families_GetMemberTradeRow(Families_GetVoiceOwner(actor), choice - 1);
        return extra == -1 ? -1 : DIALOGUE_TOPIC_TRADEROW;
    }

    if (group == DIALOGUE_GROUP_VILLAGE)
    {
        new targets[DIALOGUE_WHERE_MAX];

        if (choice >= Days_WhereTargets(Families_GetMemberOfActor(actor), targets))
        {
            return -1;
        }

        extra = targets[choice];
        return DIALOGUE_TOPIC_WHERE;
    }

    extra = Dialogue_GetFamilyTopic(actor, choice);
    return extra == -1 ? -1 : DIALOGUE_TOPIC_TABLE;
}

stock bool:Dialogue_FormatTopicLine(actor, topic, extra, destination[], size = sizeof(destination))
{
    destination[0] = EOS;

    if (!Actors_IsValid(actor))
    {
        return false;
    }

    if (topic == DIALOGUE_TOPIC_ROLE)
    {
        strcopy(destination, s_DialogueRoleTopics[Actors_GetRole(actor)], size);
        return true;
    }

    if (topic == DIALOGUE_TOPIC_TRADEROW)
    {
        return Families_GetTradeRowMember(extra) == Families_GetVoiceOwner(actor) && Families_FormatTradeQuestion(extra, destination, size);
    }

    if (topic == DIALOGUE_TOPIC_WHERE)
    {
        if (!Dialogue_IsWhereTarget(actor, extra))
        {
            return false;
        }

        new name[36];
        Days_GetTemplateName(extra, name);

        for (new i = 0; name[i] != EOS; i++)
        {
            name[i] = tolower(name[i]);
        }

        format(destination, size, "¿Dónde puedo encontrar el %s?", name);
        return true;
    }

    if (topic == DIALOGUE_TOPIC_TABLE)
    {
        new member = Families_GetMemberOfActor(actor);

        if (member == -1 || extra < 0 || extra >= FAMILY_SEED_TOPICS)
        {
            return false;
        }

        new topicText[CHAT_LINE_MAX];
        Families_FormatTopic(Families_GetMemberFamily(member), extra, topicText);
        format(destination, size, "Dijiste '%s'. ¿Por qué?", topicText);
        return true;
    }

    for (new i = 0; i < sizeof(s_DialogueTopics); i++)
    {
        if (s_DialogueTopics[i][E_DIALOGUE_TOPIC_ID] == topic)
        {
            strcopy(destination, s_DialogueTopics[i][E_DIALOGUE_TOPIC_LINE], size);
            return true;
        }
    }

    return false;
}

stock bool:Dialogue_GetTopicLine(actor, group, choice, destination[], size = sizeof(destination))
{
    new extra, topic = Dialogue_GetTopicId(actor, group, choice, extra);

    if (topic == -1)
    {
        destination[0] = EOS;
        return false;
    }

    return Dialogue_FormatTopicLine(actor, topic, extra, destination, size);
}

stock bool:Dialogue_CanChoose(playerid)
{
    if (!Session_IsPlaying(playerid))
    {
        return false;
    }

    new actor = Dialogue_GetActor(playerid);

    if (!Actors_IsPlaced(actor) || !Actors_IsOpen(actor) || Actors_GetWorld(actor) != GetPlayerVirtualWorld(playerid))
    {
        return false;
    }

    new Float:positionX, Float:positionY, Float:positionZ;
    Actors_GetPos(actor, positionX, positionY, positionZ);
    return IsPlayerInRangeOfPoint(playerid, DIALOGUE_REACH * 1.5, positionX, positionY, positionZ);
}

stock bool:Dialogue_ChooseTopic(playerid, group, choice)
{
    new line[CHAT_LINE_MAX], actor = Dialogue_GetActor(playerid), extra, topic = Dialogue_GetTopicId(actor, group, choice, extra);

    if (!Dialogue_CanChoose(playerid) || topic == -1 || !Dialogue_FormatTopicLine(actor, topic, extra, line))
    {
        return false;
    }

    if (!Dialogue_IsReady(playerid))
    {
        Gui_Notify(playerid, "Dales un momento para responder.");
        return false;
    }

    Chat_Speak(playerid, CHAT_SAY, line);
    return bool:Dialogue_Hear(playerid, topic, extra, line);
}
