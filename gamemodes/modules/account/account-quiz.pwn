#define ACCOUNT_QUIZ_DRAW (8)
#define ACCOUNT_QUIZ_PASS (5)
#define ACCOUNT_QUIZ_OPTIONS (3)
#define ACCOUNT_QUIZ_COOLDOWN_MIN (30)
#define ACCOUNT_QUIZ_CAP_FAILS (3)
#define ACCOUNT_QUIZ_CAP_HOURS (12)
#define ACCOUNT_QUIZ_BANNED (-1)
#define ACCOUNT_QUIZ_APPEAL "discord.gg/X52XVYHz5s"
#define ACCOUNT_QUIZ_TEXT_LEN (144)
#define ACCOUNT_QUIZ_OPTION_LEN (96)

enum E_ACCOUNT_QUIZ
{
	E_ACCOUNT_QUIZ_TEXT[ACCOUNT_QUIZ_TEXT_LEN],
	E_ACCOUNT_QUIZ_OPTION_A[ACCOUNT_QUIZ_OPTION_LEN],
	E_ACCOUNT_QUIZ_OPTION_B[ACCOUNT_QUIZ_OPTION_LEN],
	E_ACCOUNT_QUIZ_OPTION_C[ACCOUNT_QUIZ_OPTION_LEN],
	E_ACCOUNT_QUIZ_ANSWER,
}

static const s_AccountQuizPool[][E_ACCOUNT_QUIZ] = {
	{"¿Qué significa \"en personaje\" (EP)?", "Lo que tu personaje dice y hace en el mundo.", "Todo lo que escribas en el chat.", "Hablando del juego con tus amigos.", 0},
	{"Debes hacer una pregunta rápida fuera del personaje durante una escena. ¿A qué te dedicas?", "Pregúntalo en personaje y espera que lo entiendan.", "Pregúntalo brevemente con /b, el chat FP local", "Detén la escena para una larga charla al respecto.", 1},
	{"Tu personaje dice \"ya vuelvo, mi comida está aquí\" en el chat normal. ¿Qué hay de malo en eso?", "Nada, todos lo entienden.", "La comida no llegaba así en el siglo XII, así que digamos \"pan\"", "Es una conversación fuera del personaje en el chat del personaje, pertenece a /b", 2},
	{"Otro personaje insulta al tuyo en una escena y te pica como jugador. ¿Qué es mejor?", "Insultar al jugador nuevamente en /b", "Manténgalo en su carácter y pregúntele al staff si realmente cruza la línea.", "Deja el servidor sin decir palabra.", 1},
	{"Un amigo te cuenta en Discord dónde se esconde otro personaje. ¿A qué te dedicas?", "Ve allí, es una ventaja gratuita.", "Actúa como si no lo supieras, porque tu personaje no lo sabe.", "Dile a todos en el área", 1},
	{"Conoces a un extraño cuyo nombre tu personaje nunca escuchó. ¿Cómo puedes llamarlos?", "Su verdadero nombre, lo sabes por Discord", "Cómo los llamaría tu personaje, como \"el hombre alto\"", "Su nombre de cuenta", 1},
	{"Miras la transmisión de un amigo y ves dónde está un personaje rival. ¿Puede tu personaje actuar en consecuencia?", "Sí, es sólo información", "Sí, pero sólo de noche.", "No, tu personaje no tiene forma de saberlo.", 2},
	{"En /b, un jugador menciona que su personaje lleva el bolso lleno. ¿Puede tu personaje robarles por ello?", "No, tu personaje nunca lo escuchó.", "Sí, ellos mismos lo dijeron.", "Sí, si esperas una hora primero.", 0},
	{"Tu primer personaje sabe dónde está escondido un alijo. ¿Puede tu segundo personaje ir y tomarlo?", "Sí, es la misma cuenta.", "No, son dos personas diferentes que no comparten nada.", "Sí, si tomas sólo la mitad.", 1},
	{"Otro jugador lanza una espada hacia tu personaje. ¿Qué es justo?", "Digamos que tu personaje esquiva y devuelve el golpe en una línea.", "Describe cómo reacciona tu personaje y deja que el otro jugador responda.", "Di que la espada se rompe sobre tu personaje.", 1},
	{"¿Cuál de estos es un juego de poder?", "Escribir que tu personaje tropieza con una raíz", "Escribiendo \"/yo lo ata y le quita el bolso\" de una vez", "Preguntarle al otro jugador cómo reacciona su personaje.", 1},
	{"Un jugador se queda quieto y no responde, y su nombre aparece (fuera). ¿Puedes robarles?", "Sí, deberían haberse desconectado.", "No, no pueden reaccionar, así que no hay juego de roles.", "Sí, si lo escribes con /me", 1},
	{"¿Qué línea /me impone un resultado a otro jugador?", "Yo balanceo su garrote hacia el brazo del hombre.", "/Yo alcanza el bolso del hombre.", "Yo apuñalo al hombre y cae muerto.", 2},
	{"Tu personaje golpea a un extraño que pasa sin motivo alguno. ¿Qué es eso?", "Bien, es un mundo peligroso.", "Atacar sin motivo de juego de rol, lo cual no está permitido.", "Buen juego de rol, comienza una historia.", 1},
	{"Acabas de comprar una espada nueva y quieres probarla. ¿Qué está bien?", "Golpea al primer jugador que encuentres.", "Golpea a alguien que está lejos, para que nadie se moleste.", "Entrenar con alguien que estuvo de acuerdo.", 2},
	{"¿Cuándo puede tu personaje matar a otro personaje?", "Siempre que estés aburrido", "Cuando hay un motivo de juego de rol y el otro jugador podría reaccionar", "Siempre que te insulten una vez", 1},
	{"Tu personaje murió para siempre y crees que fue injusto. ¿Qué puedes hacer?", "Crea un nuevo personaje y véngate.", "Apelar al staff y esperar su respuesta.", "Ignora las reglas por una semana.", 1},
	{"Tu personaje ha capturado a un ladrón y quiere que lo ahorquen. ¿Qué se necesita?", "Un motivo de juego de rol y una escena en la que el otro jugador puede participar.", "Nada, los cautivos no tienen voz y voto.", "Un amigo para decir que está bien en Discord", 0},
	{"Tu personaje fue asesinado y se despierta en la capilla. ¿Podrán volver corriendo directamente hacia el asesino en busca de venganza?", "Sí, se acuerdan de todo.", "Sí, pero sólo con amigos.", "No, trátalo como un nuevo comienzo y no te apresures a volver a esa pelea.", 2},
	{"Un hombre pone un cuchillo en la garganta de tu personaje y quiere su bolso. ¿Qué haría tu personaje?", "Contraataca, te despertarás en la capilla de todos modos.", "Ten miedo y haz lo que haría tu personaje para seguir con vida.", "Ignoralo y sigue hablando.", 1},
	{"Tres guardias armados rodean a tu personaje desarmado. ¿Qué es un buen juego de roles?", "Saca tu cuchillo y cárgalos a todos.", "Cerrar sesión antes de que puedan actuar", "Juega con el miedo y habla, cede o intenta escabullirte", 2},
	{"¿Cómo debería tratar tu personaje una amenaza mortal?", "Como una persona real que teme por su vida.", "Sin cuidados, la muerte cuesta poco", "Ríete de ello y sigue caminando", 0},
	{"Estás a punto de ser arrestado. ¿Está bien alejarse del teclado para evitarlo?", "Sí, nadie puede detener a un jugador que está fuera", "No, irse a esquivar el juego de rol va en contra de las reglas.", "Sí, si lo dices primero en Discord", 1},
	{"Debes dejar el teclado durante veinte minutos. ¿Qué es mejor?", "Deja a tu personaje parado en el mercado.", "Pídele a alguien que observe tu personaje.", "Cierra sesión o ve primero a tu propia habitación", 2},
	{"Estás perdiendo una pelea. ¿Está bien desconectarse?", "Sí, salva tu personaje.", "No, salir para escapar de una pelea o un arresto va contra las reglas.", "Sí, si te vuelves a conectar rápidamente", 1},
	{"Tu personaje está atado por bandidos y realmente tienes que irte. ¿Qué es mejor?", "Simplemente déjalo, es sólo un juego.", "Dígalo en /b y pida terminar la escena de manera justa.", "Finge que tu personaje escapó y cierra la sesión.", 1},
	{"¿Cuál de estas puede decir tu personaje en una taberna?", "\"Enviar un mensajero cuando llegue la cosecha.\"", "\"Te enviaremos un mensaje de texto cuando llegue la cosecha.\"", "\"Déjame consultar el mapa en mi teléfono.\"", 0},
	{"¿Qué idea no existe para un granjero del año 1200?", "Pagar el diezmo a la iglesia", "Votar por un alcalde en una elección", "Cambiar una vaca por grano", 1},
	{"A tu personaje se le pregunta dónde aprendió a leer. ¿Qué encaja con el entorno?", "\"En el colegio, como todos.\"", "\"Un monje me enseñó las letras cuando era niño.\"", "\"Vi videos en línea.\"", 1},
	{"Tu personaje necesita comunicarse con un amigo en otra aldea. ¿Cómo lo hacen?", "Envíales un mensaje rápido a su teléfono", "Envíeles un correo electrónico antes de la cena.", "Escribe una carta o ve allí en persona.", 2},
	{"¿Cuál de estos nombres encaja con un personaje aquí?", "Inés Weber", "xXSlayerXx", "Jayden McRich", 0},
	{"Tu personaje cae enfermo. ¿Qué encaja con el entorno?", "Hierbas, descanso y oración.", "Pastillas de la farmacia", "Un viaje al hospital en coche.", 0},
	{"Quieres que una escena se vuelva íntima. ¿Qué viene primero?", "Hacerlo antes de que puedan objetar", "Preguntarle al otro jugador si está de acuerdo con ello.", "Nada, siempre se permite el juego de roles.", 1},
	{"El otro jugador dice que no se siente cómodo con el rumbo de la escena. ¿A qué te dedicas?", "Detente y lleva la escena a otro lugar", "Termínalo, ya casi había terminado.", "Pregúntales de nuevo en un minuto.", 0},
	{"Quieres representar algo cruel, como una tortura, con otro personaje. ¿Qué viene primero?", "Nada, es un juego de rol.", "Preguntarle al otro jugador si está de acuerdo con ello.", "Hacerlo rápido para que termine antes", 1},
	{"¿Qué línea /me está bien escrita?", "/yo se levanta la capucha y mira hacia otro lado.", "/yo estoy tan cansado jajaja", "/yo gana la pelea.", 0},
	{"¿Para qué sirve /hacer?", "Hablar fuera de lugar", "Decir algo en voz alta", "Describir lo que otros pueden ver, como \"La puerta está cerrada desde dentro.\"", 2},
	{"Encuentras un lugar donde puedes atravesar una pared y entrar a la casa de alguien. ¿A qué te dedicas?", "Úsalo, la casa está abierta.", "Repórtalo al staff y déjalo en paz.", "Cuéntaselo a tus amigos", 1},
	{"Un miembro del staff le pide que detenga una escena. ¿A qué te dedicas?", "Deténgase y hable con el staff después si no está de acuerdo.", "Sigue adelante, es tu escena.", "Discutir en el chat hasta que se rindan.", 0},
	{"Otro jugador infringe las reglas en tu contra. ¿Qué es mejor?", "Rompe una regla para que esté parejo", "Gritalo en el chat", "Sigue jugando y luego repórtalo al staff.", 2},
	{"Tienes prisa. ¿Está bien galopar con su caballo por el concurrido mercado?", "Sí, se moverán", "No, juega como un verdadero jinete entre la multitud.", "Si, si gritas primero", 1},
	{"¿Tu personaje puede resultar herido mientras tu nombre aparece (fuera)?", "si, siempre", "No, pero escaparse de una escena todavía va contra las reglas.", "Solo por personal", 1}
};

static s_AccountQuizDrawn[MAX_PLAYERS][ACCOUNT_QUIZ_DRAW];
static s_AccountQuizOrder[MAX_PLAYERS][ACCOUNT_QUIZ_DRAW][ACCOUNT_QUIZ_OPTIONS];
static s_AccountQuizGiven[MAX_PLAYERS][ACCOUNT_QUIZ_DRAW];

static Account_QuizOptionText(question,option,dest[],size)
{
	switch (option)
	{
		case 0: strcopy(dest,s_AccountQuizPool[question][E_ACCOUNT_QUIZ_OPTION_A],size);
		case 1: strcopy(dest,s_AccountQuizPool[question][E_ACCOUNT_QUIZ_OPTION_B],size);
		default: strcopy(dest,s_AccountQuizPool[question][E_ACCOUNT_QUIZ_OPTION_C],size);
	}
}

static bool:Account_QuizValidIndex(index)
{
	return index >= 0 && index < ACCOUNT_QUIZ_DRAW;
}

Account_QuizDraw(playerid)
{
	new pool[sizeof(s_AccountQuizPool)], count = sizeof(s_AccountQuizPool);

	for (new i = 0;i < count;i++)
	{
		pool[i] = i;
	}

	for (new i = 0;i < ACCOUNT_QUIZ_DRAW;i++)
	{
		new pick = i + random(count - i), swap = pool[i];
		pool[i] = pool[pick];
		pool[pick] = swap;
		s_AccountQuizDrawn[playerid][i] = pool[i];
		s_AccountQuizGiven[playerid][i] = -1;

		for (new option = 0;option < ACCOUNT_QUIZ_OPTIONS;option++)
		{
			s_AccountQuizOrder[playerid][i][option] = option;
		}

		for (new option = ACCOUNT_QUIZ_OPTIONS - 1;option > 0;option--)
		{
			new other = random(option + 1), held = s_AccountQuizOrder[playerid][i][option];
			s_AccountQuizOrder[playerid][i][option] = s_AccountQuizOrder[playerid][i][other];
			s_AccountQuizOrder[playerid][i][other] = held;
		}
	}
}

Account_QuizGetText(playerid,index,dest[],size = sizeof(dest))
{
	if (!Account_QuizValidIndex(index))
	{
		dest[0] = EOS;
		return;
	}

	strcopy(dest,s_AccountQuizPool[s_AccountQuizDrawn[playerid][index]][E_ACCOUNT_QUIZ_TEXT],size);
}

Account_QuizGetOption(playerid,index,slot,dest[],size = sizeof(dest))
{
	if (!Account_QuizValidIndex(index) || slot < 0 || slot >= ACCOUNT_QUIZ_OPTIONS)
	{
		dest[0] = EOS;
		return -1;
	}

	new option = s_AccountQuizOrder[playerid][index][slot];
	Account_QuizOptionText(s_AccountQuizDrawn[playerid][index],option,dest,size);
	return option;
}

bool:Account_QuizSetAnswer(playerid,index,option)
{
	if (!Account_QuizValidIndex(index) || option < 0 || option >= ACCOUNT_QUIZ_OPTIONS)
	{
		return false;
	}

	s_AccountQuizGiven[playerid][index] = option;
	return true;
}

stock Account_GetQuizAnswer(playerid,index)
{
	if (!Util_IsValidPlayer(playerid) || !Account_QuizValidIndex(index))
	{
		return -1;
	}

	return s_AccountQuizPool[s_AccountQuizDrawn[playerid][index]][E_ACCOUNT_QUIZ_ANSWER];
}

Account_QuizScore(playerid)
{
	new score = 0;

	for (new i = 0;i < ACCOUNT_QUIZ_DRAW;i++)
	{
		if (s_AccountQuizGiven[playerid][i] == Account_GetQuizAnswer(playerid,i))
		{
			score++;
		}
	}

	return score;
}

Account_QuizDescribeWait(seconds,dest[],size = sizeof(dest))
{
	if (seconds >= 3600)
	{
		new hours = (seconds + 3599) / 3600;
		format(dest,size,hours == 1 ? ("%d hora") : ("%d horas"),hours);
		return;
	}

	new minutes = max(1,(seconds + 59) / 60);
	format(dest,size,minutes == 1 ? ("%d minuto") : ("%d minutos"),minutes);
}

forward Task:Account_QuizWaitFor(const name[],const ip[]);

#pragma warning push
#pragma warning disable 204
async Task:Account_QuizWaitFor(const name[],const ip[])
{
	await mysql_aquery_s(g_Mysql,str_format("SELECT COUNT(*) AS fails, IFNULL(TIMESTAMPDIFF(SECOND, MAX(created_at), NOW()), 0) AS since FROM account_quiz_attempts WHERE passed = 0 AND cleared = 0 AND (name = '%e' OR ip = '%e') AND created_at > NOW() - INTERVAL %d HOUR",name,ip,ACCOUNT_QUIZ_CAP_HOURS));

	if (mysql_errno(g_Mysql) != 0 || cache_num_rows() == 0)
	{
		return async 0;
	}

	new fails, since;
	cache_get_value_name_int(0,"fails",fails);
	cache_get_value_name_int(0,"since",since);

	if (fails == 0)
	{
		return async 0;
	}

	if (fails >= ACCOUNT_QUIZ_CAP_FAILS)
	{
		return async ACCOUNT_QUIZ_BANNED;
	}

	return async max(0,ACCOUNT_QUIZ_COOLDOWN_MIN * 60 - since);
}
#pragma warning pop

forward Task:Account_QuizLog(accountid,const name[],const ip[],score,bool:passed);

#pragma warning push
#pragma warning disable 204
async Task:Account_QuizLog(accountid,const name[],const ip[],score,bool:passed)
{
	new held[ACCOUNT_USERNAME_MAX + 1], heldIp[17];
	strcopy(held,name);
	strcopy(heldIp,ip);
	await mysql_aquery_s(g_Mysql,str_format("INSERT INTO account_quiz_attempts (account_id, name, ip, score, asked, passed) VALUES (NULLIF(%d, 0), '%e', '%e', %d, %d, %d)",accountid,name,ip,score,ACCOUNT_QUIZ_DRAW,passed ? 1 : 0));

	if (passed)
	{
		await mysql_aquery_s(g_Mysql,str_format("UPDATE account_quiz_attempts SET cleared = 1 WHERE passed = 0 AND cleared = 0 AND (name = '%e' OR ip = '%e')",held,heldIp));
	}

	return async 1;
}
#pragma warning pop

forward Task:Account_QuizClear(const name[]);

#pragma warning push
#pragma warning disable 204
async Task:Account_QuizClear(const name[])
{
	await mysql_aquery_s(g_Mysql,str_format("UPDATE account_quiz_attempts SET cleared = 1 WHERE passed = 0 AND cleared = 0 AND (name = '%e' OR ip IN (SELECT ip FROM (SELECT DISTINCT ip FROM account_quiz_attempts WHERE name = '%e') AS tried))",name,name));
	return async (mysql_errno(g_Mysql) == 0 ? cache_affected_rows() : -1);
}
#pragma warning pop
