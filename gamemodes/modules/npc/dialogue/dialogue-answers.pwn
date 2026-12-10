#define DIALOGUE_VOICE_ANY (-1)
#define DIALOGUE_VOICE_ERRANDS (100)
#define DIALOGUE_VOICE_SHUT (101)
#define DIALOGUE_NEAR_PACES (30.0)

enum E_DIALOGUE_ANSWER
{
    E_DIALOGUE_ANSWER_TOPIC,
    E_DIALOGUE_ANSWER_VOICE,
    E_DIALOGUE_ANSWER_ACTION,
    E_DIALOGUE_ANSWER_TEXT[128],
}

static const s_DialogueAnswers[][E_DIALOGUE_ANSWER] = {
    {DIALOGUE_TOPIC_HELLO, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "Dios te dé buenos días."},
    {DIALOGUE_TOPIC_HELLO, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "Y a ti. ¿Qué te trae por aquí?"},
    {DIALOGUE_TOPIC_HELLO, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "Bien conocido."},
    {DIALOGUE_TOPIC_HELLO, _:ACTOR_ROLE_CHILD, DIALOGUE_ACTION_NONE, "¡Hola! ¿Has llegado lejos?"},
    {DIALOGUE_TOPIC_HELLO, _:ACTOR_ROLE_GUARD, DIALOGUE_ACTION_NONE, "Buen día. Mantén la paz y nos llevaremos bien."},
    {DIALOGUE_TOPIC_HELLO, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "Sigue caminando, a menos que quieras problemas."},

    {DIALOGUE_TOPIC_THANKS, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "No es nada."},
    {DIALOGUE_TOPIC_THANKS, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "No pienses en ello."},
    {DIALOGUE_TOPIC_THANKS, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "De nada."},
    {DIALOGUE_TOPIC_THANKS, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "No me agradezcas. Sólo vete."},

    {DIALOGUE_TOPIC_WORK, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "No tengo nada para ti. Las familias del pueblo a menudo necesitan que les traigan algo, así que pregúnteles."},
    {DIALOGUE_TOPIC_WORK, DIALOGUE_VOICE_ERRANDS, DIALOGUE_ACTION_NONE, "Publico recados de vez en cuando. Presione Y sobre mí y busque Diligencias en la lista."},
    {DIALOGUE_TOPIC_WORK, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "No del tipo que querrías. Avanzar."},

    {DIALOGUE_TOPIC_MEAL, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "Aquí no. Pregúntele a una familia antes de que suene la campana para comer. Algunos te darán de comer por una moneda."},
    {DIALOGUE_TOPIC_MEAL, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "No conmigo. Ve y busca una posada."},

    {DIALOGUE_TOPIC_FAMILY, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "Mi familia vive lejos de aquí. No los veo a menudo."},
    {DIALOGUE_TOPIC_FAMILY, _:ACTOR_ROLE_TRADER, DIALOGUE_ACTION_NONE, "Mi esposa se queda con la casa mientras yo estoy vendiendo."},
    {DIALOGUE_TOPIC_FAMILY, _:ACTOR_ROLE_PRIEST, DIALOGUE_ACTION_NONE, "La Iglesia es mi familia ahora. La parroquia son todos los hijos que tendré."},
    {DIALOGUE_TOPIC_FAMILY, _:ACTOR_ROLE_GAOLER, DIALOGUE_ACTION_NONE, "Mi esposa dice que paso más tiempo con los presos que con ella."},
    {DIALOGUE_TOPIC_FAMILY, _:ACTOR_ROLE_GUARD, DIALOGUE_ACTION_NONE, "Una esposa y dos pequeños. No veo suficientes de ellos en este deber."},
    {DIALOGUE_TOPIC_FAMILY, _:ACTOR_ROLE_COURIER, DIALOGUE_ACTION_NONE, "Están en casa en algún lugar más adelante. Un mensajero nunca está mucho tiempo en casa."},
    {DIALOGUE_TOPIC_FAMILY, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "No es asunto tuyo."},

    {DIALOGUE_TOPIC_NEWS, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "Nada digno de repetirse. El pregonero de Talmberg anuncia cada nuevo aviso."},
    {DIALOGUE_TOPIC_NEWS, _:ACTOR_ROLE_PRIEST, DIALOGUE_ACTION_NONE, "Todos los días se dice misa en la iglesia del monasterio. Ven y escúchalo."},
    {DIALOGUE_TOPIC_NEWS, _:ACTOR_ROLE_CRIER, DIALOGUE_ACTION_NONE, "Llamo cada nuevo aviso en Talmberg. Mantente cerca y escucharás el siguiente."},
    {DIALOGUE_TOPIC_NEWS, _:ACTOR_ROLE_GUARD, DIALOGUE_ACTION_NONE, "Algunos borrachos y algunos ladrones. Los buscados están en lista en el registro de la prisión."},
    {DIALOGUE_TOPIC_NEWS, _:ACTOR_ROLE_COURIER, DIALOGUE_ACTION_NONE, "Llevo noticias ajenas en cartas selladas. No los leo."},
    {DIALOGUE_TOPIC_NEWS, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "La noticia es que tú tienes bolso y yo no."},

    {DIALOGUE_TOPIC_ROADS, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "Los guardias viales vigilan las carreteras principales. Frente a ellos, los bandidos esperan en el bosque."},
    {DIALOGUE_TOPIC_ROADS, _:ACTOR_ROLE_TRADER, DIALOGUE_ACTION_NONE, "Lo suficientemente seguro en la carretera principal. He perdido bienes a manos de bandidos."},
    {DIALOGUE_TOPIC_ROADS, _:ACTOR_ROLE_GUARD, DIALOGUE_ACTION_NONE, "Recorremos las carreteras principales. Mantente en ellos y estarás lo suficientemente seguro."},
    {DIALOGUE_TOPIC_ROADS, _:ACTOR_ROLE_COURIER, DIALOGUE_ACTION_NONE, "Los monto todos los días. Siga por la carretera principal y llegará allí."},
    {DIALOGUE_TOPIC_ROADS, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "Seguro para mí. Menos para ti."},

    {DIALOGUE_TOPIC_THIEVES, DIALOGUE_VOICE_ANY, DIALOGUE_ACTION_NONE, "Quien vea un robo podrá nombrar al ladrón. Los guardias los atan y luego es la cárcel, la picota o una multa."},
    {DIALOGUE_TOPIC_THIEVES, _:ACTOR_ROLE_GAOLER, DIALOGUE_ACTION_NONE, "Terminan en mis celdas bajo la caseta de vigilancia, hambrientos y con frío."},
    {DIALOGUE_TOPIC_THIEVES, _:ACTOR_ROLE_GUARD, DIALOGUE_ACTION_NONE, "Los atamos y los llevamos al registro penitenciario. Entonces es la cárcel, la picota, el cepo o una multa."},
    {DIALOGUE_TOPIC_THIEVES, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "Sólo los que son atrapados son ladrones."},
    {DIALOGUE_TOPIC_THIEVES, _:ACTOR_ROLE_BAILIFF, DIALOGUE_ACTION_NONE, "Un robo que alguien vio pasa a la lista de buscados con una recompensa. La multa se paga en el registro penitenciario."},

    {DIALOGUE_TOPIC_GOODS, _:ACTOR_ROLE_TRADER, DIALOGUE_ACTION_TRADE, "Eche un vistazo a mis productos."},
    {DIALOGUE_TOPIC_GOODS, DIALOGUE_VOICE_SHUT, DIALOGUE_ACTION_NONE, "Mi puesto está cerrado por ahora. Vuelve cuando esté abierto."},
    {DIALOGUE_TOPIC_GOODS, _:ACTOR_ROLE_STABLEHAND, DIALOGUE_ACTION_NONE, "Caballos, cuando el establo los tenga. Presione Y sobre mí para comprar, estabilizar o buscar uno."},
    {DIALOGUE_TOPIC_GOODS, _:ACTOR_ROLE_COURIER, DIALOGUE_ACTION_NONE, "No vendo productos. Llevo cartas. Presiona Y sobre mí para enviar uno."},
    {DIALOGUE_TOPIC_GOODS, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "Nada que te gustaría que te pillaran sosteniendo."},

    {DIALOGUE_TOPIC_PRICE, _:ACTOR_ROLE_TRADER, DIALOGUE_ACTION_TRADE, "Todos los precios están en mi lista. Aquí, mira lo que cuesta cada cosa."},
    {DIALOGUE_TOPIC_PRICE, DIALOGUE_VOICE_SHUT, DIALOGUE_ACTION_NONE, "No puedo venderte nada mientras mi puesto esté cerrado. Vuelve cuando esté abierto."},
    {DIALOGUE_TOPIC_PRICE, _:ACTOR_ROLE_STABLEHAND, DIALOGUE_ACTION_NONE, "Depende del caballo. Presiona Y sobre mí y elige Comprar un caballo para ver los precios."},
    {DIALOGUE_TOPIC_PRICE, _:ACTOR_ROLE_COURIER, DIALOGUE_ACTION_NONE, "Presiona Y sobre mí. El precio de una carta se encuentra en la fila Enviar una carta."},

    {DIALOGUE_TOPIC_TRADE, _:ACTOR_ROLE_TRADER, DIALOGUE_ACTION_TRADE, "Veamos qué tienes."},
    {DIALOGUE_TOPIC_TRADE, DIALOGUE_VOICE_SHUT, DIALOGUE_ACTION_NONE, "Ahora no, mi puesto está cerrado. Vuelve cuando esté abierto."},

    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_FARMER, DIALOGUE_ACTION_NONE, "Creciendo, lentamente. Pregúntame de nuevo en la cosecha y te diré si valió la pena."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_HERDER, DIALOGUE_ACTION_NONE, "Alimentado y contado. Los cuento dos veces al día, porque los lobos no tocan la puerta."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_WIFE, DIALOGUE_ACTION_NONE, "Nos las arreglamos. Siempre hay una boca que alimentar y un suelo que barrer."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_CHILD, DIALOGUE_ACTION_NONE, "Etiqueta y escondiéndose en el heno. Mamá dice que me estoy haciendo demasiado mayor para eso."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_ELDER, DIALOGUE_ACTION_NONE, "Más pequeños y los inviernos más largos. Conocíamos todas las caras en el camino."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_CRAFT, DIALOGUE_ACTION_NONE, "Se necesitan años para aprender y un momento para estropear. Todavía estoy aprendiendo."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_BAKER, DIALOGUE_ACTION_NONE, "Fresco esta mañana. El horno me tiene levantado mucho antes de que suene la campana."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_INNKEEPER, DIALOGUE_ACTION_NONE, "Los viajeros hablan cuando beben. La mayor parte son mentiras, pero las carreteras están muy transitadas."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_MERCHANT, DIALOGUE_ACTION_NONE, "La moneda está apretada. La gente regatea cada centavo este año."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_FORESTER, DIALOGUE_ACTION_NONE, "Jabalíes en los matorrales y cazadores furtivos tras los ciervos del conde. Estoy atento a ambos."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_FISHER, DIALOGUE_ACTION_NONE, "Algunos días el río da y otros no. Hoy cedió un poco."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_CLERK, DIALOGUE_ACTION_NONE, "El conde quiere su parte, como cada año. Las listas están llenas de nombres que aún deben."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_HEALER, DIALOGUE_ACTION_NONE, "Tos y fiebre, como siempre. Mantente abrigado y come bien y estarás fuera de mis manos."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_MILLER, DIALOGUE_ACTION_NONE, "Las piedras giran y el grano sale. Todos se quejan de mi parte, como siempre."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_LABOURER, DIALOGUE_ACTION_NONE, "Largo y duro. El salario apenas cubre el pan, pero es un trabajo honesto."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_SERVANT, DIALOGUE_ACTION_NONE, "Ocupado desde el amanecer hasta el anochecer. Son justos conmigo, en su mayoría."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_VILLAGER, DIALOGUE_ACTION_NONE, "Tranquilo, mayoritariamente. Trabajamos, comemos y vamos a misa."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_TRADER, DIALOGUE_ACTION_NONE, "Lento y arriesgado. Los bandidos esperan en las carreteras principales, por eso nunca las dejo."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_PRIEST, DIALOGUE_ACTION_NONE, "La parroquia está bien. Algunos enfermos para visitar y una boda o dos si Dios es bondadoso."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_CRIER, DIALOGUE_ACTION_NONE, "Lo que sea que el conde y el juez quieran que se sepa. Lo menciono en el momento en que se publica."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_GAOLER, DIALOGUE_ACTION_NONE, "Frío y hambriento. Los prisioneros comen lo que les traen sus amigos, así que haz amigos."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_GUARD, DIALOGUE_ACTION_NONE, "Tranquilo hasta ahora. Cualquiera que rompa la paz pasa a la lista de buscados."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_YARD_MASTER, DIALOGUE_ACTION_NONE, "Duro para los brazos y más duro para el orgullo. Todo el mundo empieza con el bastón de entrenamiento."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_STABLEHAND, DIALOGUE_ACTION_NONE, "Alimentado, regado y arreglado. Un caballo bien cuidado te llevará lejos."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_COURIER, DIALOGUE_ACTION_NONE, "Cartas selladas y no las abro. Lo que contienen queda entre el remitente y el lector."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_BANDIT, DIALOGUE_ACTION_NONE, "Aquí nadie viene a pedir impuestos. Ahora sigue adelante."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_REEVE, DIALOGUE_ACTION_NONE, "El conde gobierna el condado y veo que aquí se cumple su palabra. Los decretos dicen el resto."},
    {DIALOGUE_TOPIC_ROLE, _:ACTOR_ROLE_BAILIFF, DIALOGUE_ACTION_NONE, "El tribunal del conde se reúne cuando debe hacerlo. Se pagan las multas y los culpables van a la cárcel o a la picota."}
};

static const s_DialogueWeatherAnswers[4][96] = {
    "Seco hoy, gracias a Dios. Buen tiempo para trabajar al aire libre.",
    "Llueve de nuevo. Los caminos estarán embarrados por Vísperas.",
    "Niebla espesa hoy. Manténgase en la carretera o se perderá en ella.",
    "Nieve. Manténgase cerca del fuego siempre que pueda. El frío te entra rápido."
};

static Dialogue_AnswerVoice(actor, topic)
{
    new E_ACTOR_ROLE:role = Actors_GetRole(actor);

    if (topic == DIALOGUE_TOPIC_WORK || topic == DIALOGUE_TOPIC_ERRAND)
    {
        if (role == ACTOR_ROLE_INNKEEPER || role == ACTOR_ROLE_PRIEST || role == ACTOR_ROLE_YARD_MASTER || role == ACTOR_ROLE_REEVE || role == ACTOR_ROLE_BAILIFF || role == ACTOR_ROLE_HERDER)
        {
            return DIALOGUE_VOICE_ERRANDS;
        }
    }
    else if ((topic == DIALOGUE_TOPIC_GOODS || topic == DIALOGUE_TOPIC_PRICE || topic == DIALOGUE_TOPIC_TRADE) && role == ACTOR_ROLE_TRADER)
    {
        if (!Trader_IsValid(Actors_GetOwner(actor)) || !Trader_IsOpen())
        {
            return DIALOGUE_VOICE_SHUT;
        }
    }

    return _:role;
}

static Dialogue_CountRows(topic, voice)
{
    new count = 0;

    for (new i = 0; i < sizeof(s_DialogueAnswers); i++)
    {
        if (s_DialogueAnswers[i][E_DIALOGUE_ANSWER_TOPIC] == topic && s_DialogueAnswers[i][E_DIALOGUE_ANSWER_VOICE] == voice)
        {
            count++;
        }
    }

    return count;
}

static Dialogue_FindRow(topic, voice, variant)
{
    for (new i = 0; i < sizeof(s_DialogueAnswers); i++)
    {
        if (s_DialogueAnswers[i][E_DIALOGUE_ANSWER_TOPIC] == topic && s_DialogueAnswers[i][E_DIALOGUE_ANSWER_VOICE] == voice && variant-- == 0)
        {
            return i;
        }
    }

    return -1;
}

static Dialogue_RowVoice(actor, topic)
{
    new voice = Dialogue_AnswerVoice(actor, topic);
    return Dialogue_CountRows(topic, voice) > 0 ? voice : DIALOGUE_VOICE_ANY;
}

static bool:Dialogue_OutdoorPos(actor, &Float:x, &Float:y)
{
    new Float:z;

    if (Actors_GetWorld(actor) == 0 && Actors_GetPos(actor, x, y, z))
    {
        return true;
    }

    new member = Families_GetMemberOfActor(actor);

    if (member == -1)
    {
        return false;
    }

    new house = Families_GetHouse(Families_GetMemberFamily(member));
    x = g_HouseDefs[house][E_HOUSE_DEF_DOOR][0];
    y = g_HouseDefs[house][E_HOUSE_DEF_DOOR][1];
    return true;
}

static Dialogue_Compass(Float:fromX, Float:fromY, Float:toX, Float:toY, dest[], size = sizeof(dest))
{
    static const names[8][12] = {"norte", "noreste", "este", "sureste", "sur", "suroeste", "oeste", "noroeste"};
    new Float:angle = atan2(toX - fromX, toY - fromY);

    if (angle < 0.0)
    {
        angle += 360.0;
    }

    strcopy(dest, names[floatround(angle / 45.0, floatround_round) % 8], size);
}

static Dialogue_FormatWay(Float:fromX, Float:fromY, Float:toX, Float:toY, const place[], const near[], dest[], size = sizeof(dest))
{
    new Float:distance = VectorSize(toX - fromX, toY - fromY, 0.0), name[48];
    strcopy(name, place);
    name[0] = toupper(name[0]);

    if (distance < DIALOGUE_NEAR_PACES)
    {
        format(dest, size, near, place);
        return;
    }

    new way[12];
    Dialogue_Compass(fromX, fromY, toX, toY, way);
    format(dest, size, "%s está a %s de aquí, a unos %d pasos.", name, way, (floatround(distance) + 5) / 10 * 10);
}

static Dialogue_FormatInn(actor, dest[], size = sizeof(dest))
{
    new Float:fromX, Float:fromY;

    if (!Dialogue_OutdoorPos(actor, fromX, fromY))
    {
        strcopy(dest, "No puedo señalar el camino desde aquí. Sal y pregúntale a cualquiera en la calle.", size);
        return;
    }

    new best = -1, Float:bestDistance = 99999.0;

    for (new member = 0; member < FAMILY_SEED_MEMBERS; member++)
    {
        new other = Families_GetMemberActor(member);

        if (other == -1 || Actors_GetRole(other) != ACTOR_ROLE_INNKEEPER)
        {
            continue;
        }

        new house = Families_GetHouse(Families_GetMemberFamily(member));
        new Float:distance = VectorSize(g_HouseDefs[house][E_HOUSE_DEF_DOOR][0] - fromX, g_HouseDefs[house][E_HOUSE_DEF_DOOR][1] - fromY, 0.0);

        if (distance < bestDistance)
        {
            bestDistance = distance;
            best = house;
        }
    }

    if (best == -1)
    {
        strcopy(dest, "No podría decírtelo. No voy a beber.", size);
        return;
    }

    Dialogue_FormatWay(fromX, fromY, g_HouseDefs[best][E_HOUSE_DEF_DOOR][0], g_HouseDefs[best][E_HOUSE_DEF_DOOR][1], g_HouseDefs[best][E_HOUSE_DEF_NAME], "Estás en eso. Este es %s.", dest, size);
}

static Dialogue_FormatChurch(actor, dest[], size = sizeof(dest))
{
    new Float:fromX, Float:fromY, Float:x, Float:y, Float:z, Float:a;

    if (!Dialogue_OutdoorPos(actor, fromX, fromY))
    {
        strcopy(dest, "No puedo señalar el camino desde aquí. Sal y busca la iglesia del monasterio.", size);
        return;
    }

    Faith_GetPriestSpot(0, x, y, z, a);
    Dialogue_FormatWay(fromX, fromY, x, y, "la iglesia del monasterio", "Estás en esto. Este es %s.", dest, size);
}

static Dialogue_FormatName(actor, dest[], size = sizeof(dest))
{
    if (Actors_GetRole(actor) == ACTOR_ROLE_BANDIT)
    {
        strcopy(dest, "Los nombres son para amigos. Tú no eres uno.", size);
        return;
    }

    new first[ACTORS_NAME_LEN], title[ACTORS_TITLE_LEN];
    Actors_GetFirstName(actor, first);
    Actors_GetTitle(actor, title);

    if (title[0] == EOS)
    {
        strcopy(title, g_ActorRoleNames[Actors_GetRole(actor)]);
    }

    title[0] = tolower(title[0]);
    format(dest, size, "Soy %s. El %s, si lo preguntas.", first, title);
}

static Dialogue_WeatherKind()
{
    new weather = Calendar_GetWeather();

    if (Weather_IsSnowing())
    {
        return 3;
    }

    if (weather == 8 || weather == 16)
    {
        return 1;
    }

    return weather == 9 ? 2 : 0;
}

static Dialogue_VoiceSlot(topic, variant)
{
    switch (topic)
    {
        case DIALOGUE_TOPIC_HELLO: return _:FAMILY_VOICE_HELLO;
        case DIALOGUE_TOPIC_THANKS: return _:FAMILY_VOICE_THANKS;
        case DIALOGUE_TOPIC_NAME: return _:FAMILY_VOICE_NAME;
        case DIALOGUE_TOPIC_FAMILY: return variant == 0 ? (_:FAMILY_VOICE_FAMILY1) : (_:FAMILY_VOICE_FAMILY2);
        case DIALOGUE_TOPIC_NEWS: return _:FAMILY_VOICE_NEWS;
        case DIALOGUE_TOPIC_WEATHER: return _:FAMILY_VOICE_DRY + Dialogue_WeatherKind();
        case DIALOGUE_TOPIC_ROADS: return _:FAMILY_VOICE_ROADS;
        case DIALOGUE_TOPIC_THIEVES: return _:FAMILY_VOICE_THIEVES;
        case DIALOGUE_TOPIC_ROLE: return _:FAMILY_VOICE_ROLE;
        case DIALOGUE_TOPIC_WORK, DIALOGUE_TOPIC_ERRAND: return _:FAMILY_VOICE_WORK;
        case DIALOGUE_TOPIC_MEAL: return _:FAMILY_VOICE_MEAL;
    }

    return -1;
}

forward Monks_GetFee(step);

static Dialogue_FillFee(text[], const token[], value, size = sizeof(text))
{
    new at = strfind(text, token);

    if (at == -1)
    {
        return;
    }

    new number[12];
    valstr(number, value);
    strdel(text, at, at + strlen(token));
    strins(text, number, at, size);
}

static Dialogue_FillFees(text[], size = sizeof(text))
{
    if (strfind(text, "{fee_") == -1)
    {
        return;
    }

    Dialogue_FillFee(text, "{fee_examine}", Monks_GetFee(0), size);
    Dialogue_FillFee(text, "{fee_bandage}", Monks_GetFee(1), size);
    Dialogue_FillFee(text, "{fee_clean}", Monks_GetFee(2), size);
    Dialogue_FillFee(text, "{fee_splint}", Monks_GetFee(3), size);
    Dialogue_FillFee(text, "{fee_remedy}", Monks_GetFee(4), size);
    Dialogue_FillFee(text, "{fee_lance}", Monks_GetFee(5), size);
    Dialogue_FillFee(text, "{fee_stitch}", Monks_GetFee(6), size);
    Dialogue_FillFee(text, "{fee_set}", Monks_GetFee(7), size);
}

static bool:Dialogue_Voice(owner, slot, dest[], size = sizeof(dest))
{
    if (!Families_FormatVoice(owner, slot, dest, size))
    {
        return false;
    }

    Dialogue_FillFees(dest, size);
    return true;
}

stock bool:Dialogue_TopicShown(actor, topic)
{
    if (topic != DIALOGUE_TOPIC_GOODS && topic != DIALOGUE_TOPIC_PRICE && topic != DIALOGUE_TOPIC_TRADE)
    {
        return true;
    }

    if (Families_GetVoiceOwner(actor) != -1)
    {
        return false;
    }

    return Dialogue_CountRows(topic, _:Actors_GetRole(actor)) > 0;
}

static bool:Dialogue_IsMemberTopic(member, topic)
{
    for (new choice = 0, count = Families_GetMemberTopicCount(member); choice < count; choice++)
    {
        if (Families_GetMemberTopic(member, choice) == topic)
        {
            return true;
        }
    }

    return false;
}

stock Dialogue_GetAnswerCount(actor, topic, extra)
{
    if (topic == DIALOGUE_TOPIC_ERRAND)
    {
        topic = DIALOGUE_TOPIC_WORK;
    }

    if (!Actors_IsValid(actor) || topic < 0 || topic >= DIALOGUE_TOPIC_COUNT)
    {
        return 0;
    }

    new member = Families_GetMemberOfActor(actor), owner = Families_GetVoiceOwner(actor);

    if (topic == DIALOGUE_TOPIC_TABLE)
    {
        return member != -1 && Dialogue_IsMemberTopic(member, extra) ? 1 : 0;
    }

    if (topic == DIALOGUE_TOPIC_TRADEROW)
    {
        return owner != -1 && Families_GetTradeRowMember(extra) == owner ? 1 : 0;
    }

    if (topic == DIALOGUE_TOPIC_WHERE)
    {
        return Dialogue_IsWhereTarget(actor, extra) ? 1 : 0;
    }

    if (topic == DIALOGUE_TOPIC_NAME || topic == DIALOGUE_TOPIC_WEATHER || topic == DIALOGUE_TOPIC_INN || topic == DIALOGUE_TOPIC_CHURCH)
    {
        return 1;
    }

    if (topic == DIALOGUE_TOPIC_PLAN)
    {
        return 1;
    }

    if (member != -1)
    {
        switch (topic)
        {
            case DIALOGUE_TOPIC_WORK, DIALOGUE_TOPIC_ERRAND, DIALOGUE_TOPIC_MEAL, DIALOGUE_TOPIC_NEWS: return 1;
            case DIALOGUE_TOPIC_FAMILY: return 2;
        }
    }

    if (owner != -1)
    {
        if (topic == DIALOGUE_TOPIC_FAMILY)
        {
            return Families_HasVoice(owner, _:FAMILY_VOICE_FAMILY1) && Families_HasVoice(owner, _:FAMILY_VOICE_FAMILY2) ? 2 : 0;
        }

        if (Families_HasVoice(owner, Dialogue_VoiceSlot(topic, 0)))
        {
            return 1;
        }
    }

    return Dialogue_CountRows(topic, Dialogue_RowVoice(actor, topic));
}

stock Dialogue_FormatAnswer(actor, topic, extra, dest[], size = sizeof(dest), variant = -1)
{
    if (topic == DIALOGUE_TOPIC_ERRAND)
    {
        topic = DIALOGUE_TOPIC_WORK;
    }

    dest[0] = EOS;
    new count = Dialogue_GetAnswerCount(actor, topic, extra);

    if (count == 0)
    {
        return -1;
    }

    if (variant < 0 || variant >= count)
    {
        variant = random(count);
    }

    new member = Families_GetMemberOfActor(actor), owner = Families_GetVoiceOwner(actor);

    switch (topic)
    {
        case DIALOGUE_TOPIC_TABLE:
        {
            Families_FormatTopicAnswer(extra, dest, size);
            return DIALOGUE_ACTION_NONE;
        }
        case DIALOGUE_TOPIC_TRADEROW:
        {
            Families_FormatTradeAnswer(extra, dest, size);
            Dialogue_FillFees(dest, size);
            return Families_GetTradeRowAction(extra);
        }
        case DIALOGUE_TOPIC_WHERE:
        {
            new where[128];
            Days_FormatWhere(extra, where);
            format(dest, size, "%s? %s", g_FamilyMemberDefs[extra][E_FAMILY_MEMBER_DEF_NAME], where);
            return DIALOGUE_ACTION_NONE;
        }
        case DIALOGUE_TOPIC_NAME:
        {
            if (owner == -1 || !Dialogue_Voice(owner, Dialogue_VoiceSlot(topic, variant), dest, size))
            {
                Dialogue_FormatName(actor, dest, size);
            }

            return DIALOGUE_ACTION_NONE;
        }
        case DIALOGUE_TOPIC_WEATHER:
        {
            if (owner == -1 || !Dialogue_Voice(owner, Dialogue_VoiceSlot(topic, variant), dest, size))
            {
                strcopy(dest, s_DialogueWeatherAnswers[Dialogue_WeatherKind()], size);
            }

            return DIALOGUE_ACTION_NONE;
        }
        case DIALOGUE_TOPIC_INN:
        {
            Dialogue_FormatInn(actor, dest, size);
            return DIALOGUE_ACTION_NONE;
        }
        case DIALOGUE_TOPIC_CHURCH:
        {
            Dialogue_FormatChurch(actor, dest, size);
            return DIALOGUE_ACTION_NONE;
        }
    }

    if (topic == DIALOGUE_TOPIC_PLAN)
    {
        if (member != -1)
        {
            Days_FormatPlanAnswer(member,dest,size);
        }
        else if (owner == -1 || !Dialogue_Voice(owner, _:FAMILY_VOICE_PLAN, dest, size))
        {
            strcopy(dest,"Me ocupo de mi trabajo habitual.",size);
        }
        return DIALOGUE_ACTION_NONE;
    }

    if (member != -1)
    {
        switch (topic)
        {
            case DIALOGUE_TOPIC_WORK, DIALOGUE_TOPIC_ERRAND: return DIALOGUE_ACTION_WORK;
            case DIALOGUE_TOPIC_MEAL: return DIALOGUE_ACTION_MEAL;
            case DIALOGUE_TOPIC_FAMILY:
            {
                if (!Dialogue_Voice(member, Dialogue_VoiceSlot(topic, variant), dest, size))
                {
                    Families_FormatTalkAnswer(Families_GetMemberFamily(member), variant, dest, size);
                }

                return DIALOGUE_ACTION_NONE;
            }
            case DIALOGUE_TOPIC_NEWS:
            {
                if (!Dialogue_Voice(member, Dialogue_VoiceSlot(topic, variant), dest, size))
                {
                    Families_FormatTalkAnswer(Families_GetMemberFamily(member), 2, dest, size);
                }

                return DIALOGUE_ACTION_NONE;
            }
        }
    }

    if (owner != -1 && Dialogue_Voice(owner, Dialogue_VoiceSlot(topic, variant), dest, size))
    {
        return DIALOGUE_ACTION_NONE;
    }

    new row = Dialogue_FindRow(topic, Dialogue_RowVoice(actor, topic), variant);

    if (row == -1)
    {
        return -1;
    }

    strcopy(dest, s_DialogueAnswers[row][E_DIALOGUE_ANSWER_TEXT], size);
    return s_DialogueAnswers[row][E_DIALOGUE_ANSWER_ACTION];
}
