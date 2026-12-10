#define TUTORIAL_GUI_DONE_MS (10000)
#define TUTORIAL_BRIEF_WIDTH (360.0)
#define TUTORIAL_BRIEF_DELAY_MS (400)
#define TUTORIAL_BRIEF_CONTINUE (1)
#define TUTORIAL_BRIEF_READ_SECONDS (5)
#define TUTORIAL_STEP_CHARS (38)

enum E_TUTORIAL_BRIEF
{
	E_TUTORIAL_BRIEF_TITLE[32],
	E_TUTORIAL_BRIEF_ROWS,
	E_TUTORIAL_BRIEF_BODY[800],
}

static const s_TutorialText[E_TUTORIAL_STEP][256] = {
	"",
	"Camina hasta el estante de armas. El marcador rojo muestra el camino.",
	"Has cogido un palo. Presione N para abrir su bolso.",
	"Esto es todo lo que tienes. Haga clic en el palo, luego haga clic en Llevarlo.",
	"Presiona Y para dibujar tu club.",
	"Gira una vez en cada dirección. Mantenga presionado hacia adelante, atrás, izquierda o derecha y haga clic izquierdo. Bloques de clic derecho.",
	"Presione Y nuevamente para guardarlo.",
	"El club se queda en la isla. Con las manos vacías, presiona Y para levantar los puños.",
	"Empujar (clic izquierdo), luego lanzar un gancho (mantener presionado hacia la izquierda o hacia la derecha y hacer clic izquierdo) y una patada (mantener hacia atrás y hacer clic izquierdo).",
	"Ahora esquiva. Mantenga presionado Sprint (Espacio) y presione hacia atrás para alejarse, luego manténgalo presionado y presione hacia la izquierda o hacia la derecha para rodar hacia un lado.",
	"Nadie aquí sabe tu nombre todavía. Pulsa H para presentarte a las personas que te rodean.",
	"Camine hasta el fogón junto a las tiendas. Siga el marcador rojo.",
	"Es hora de encender tu propio fuego. Presione N para abrir su bolso, luego haga clic en Elaboración.",
	"La fogata ya está preparada para ti. Haga clic en Construirlo. Ya tienes sus materiales.",
	"Arrastra las flechas para mover el fuego y luego haz clic en el icono de guardar. Presione ESC para cancelar.",
	"Párese frente a su fogata y presione Y. Haga clic en Trabajar aquí y luego en Asar pescado para cocinar el pescado en su bolsa.",
	"Presiona Sprint + Caminar (Espacio + Alt izquierda) para mirar a tu personaje, o haz clic en Personaje en tu bolso.",
	"Tu burro está en los establos, junto al marcador rojo. Párese junto a él y presione F para subir.",
	"Sube la colina hasta el marcador rojo. El tutorial finaliza cuando lo alcanzas.",
	"Ese es el final del tutorial. Te han dado un odre de agua. Bebe de él en tu bolso (N) cuando tengas sed."
};

static const s_TutorialBriefs[TUTORIAL_BRIEF_COUNT][E_TUTORIAL_BRIEF] = {
	{"el cruce", 7, "~w~Esta isla es el tutorial. Cubre los conceptos básicos y toma unos minutos.~n~~n~Tu paso actual siempre está en el ~y~cuadro debajo de tu HUD~w~. Un ~y~marcador rojo~w~ muestra adónde ir. En la cima de la colina, el tutorial termina y te llevarán al lugar donde comienza tu personaje."},
	{"brazos", 7, "~w~Ahora tienes el garrote. Presiona ~y~Y~w~ para dibujarlo y nuevamente para guardarlo.~n~~n~La dirección que mantengas presionada decide el swing. Mantén presionado ~y~adelante~w~, ~y~atrás~w~, ~y~izquierda~w~ o ~y~derecha~w~ y ~y~clic izquierdo~w~ para girar en esa dirección. ~y~Clic derecho~w~ bloques."},
	{"puños", 12, "~w~El ~y~club~w~ permanece en la isla. Nadie sale del tutorial con un arma.~n~~n~Tus ~y~puños~w~ siempre están contigo. Sin nada en tus manos, presiona ~y~Y~w~ para levantarlas. ~y~Clic izquierdo~w~ para empujar, mantén presionado ~y~hacia adelante~w~ y haz clic izquierdo para golpear, mantén presionado ~y~izquierda o derecha~w~ para enganchar y mantén presionado ~y~atrás~w~ para dar una patada. ~y~Clic derecho~w~ bloques. Mantén ~y~Correr (Espacio)~w~ con la espalda o un costado para esquivar.~n~~n~Una ~y~patada~w~ derriba a la gente. Los puños pueden noquear a alguien pero nunca matarlo."},
	{"Nombres y lenguas", 7, "~w~Nadie sabe tu nombre hasta que tú se lo dices. Párate cerca de alguien y presiona ~y~H~w~ para presentarte. Hasta que lo hagas, simplemente verán a un extraño.~n~~n~La gente de otras tierras puede hablar un idioma que no conoces. Si lo hacen, verás sus palabras revueltas. Todo el mundo entiende ~y~Común~w~."},
	{"Comida y calidez", 7, "~w~Necesitas ~y~comida~w~, ~y~bebida~w~ y ~y~calor~w~. Las ~y~barras en la parte inferior derecha~w~ muestran cómo lo estás haciendo. Las noches de invierno son frías. Usa ropa abrigada o quédate cerca del fuego.~n~~n~Durante tu primera hora de juego, ~y~el calor del recién llegado~w~ mantiene el frío a raya. La ~y~barra al lado del mapa~w~ muestra cuánto tiempo le queda."},
	{"haciendo cosas", 6, "~w~Haces cosas en ~y~estaciones~w~. Abre ~y~Creación~w~ en tu bolsa para ver cuáles puedes construir y qué necesitan.~n~~n~Las nuevas estaciones cuestan ~y~puntos de talento~w~. Ganas uno por cada media hora que juegas. Las estaciones funcionan con ~y~combustible~w~. Si se acaba, la estación se quema y sólo recuperas la mitad de sus materiales."},
	{"trabajo", 4, "~w~Trabajar en una estación se hace a mano. Presione las teclas ~y~ que muestra ~w~, en orden y a tiempo. Si lo haces bien, obtendrás mejores productos y aumentará tu nivel ~y~comercio~w~."},
	{"una comida", 8, "~w~El pescado crudo debe cocinarse antes de poder comerlo. ~y~La comida cocinada~w~ te llena más.~n~~n~Come de tu ~y~bolsa (N)~w~ cuando tu ~y~barra de comida~w~ esté baja. Si se vacía, pierdes salud.~n~~n~A continuación, mira a tu ~y~personaje~w~ con ~y~Correr + Caminar~w~ (Espacio + Alt izquierda)."},
	{"El camino por delante", 6, "~w~El reino tiene pueblos, un castillo y un monasterio. Es posible que otros jugadores necesiten lo que tú puedes hacer.~n~~n~Tu ~y~burro~w~ está en los establos. Presione ~y~F~w~ junto a él para activarlo o desactivarlo. Móntalo con tus teclas de movimiento. El tutorial termina en la cima de la colina."},
	{"Por donde empezar", 10, "~w~A partir de ahora, nadie te dirá qué hacer a continuación. Estos te ayudarán a encontrar tu lugar.~n~~n~La mayoría de las ~y~familias del pueblo~w~ alimentan a un huésped de forma gratuita. Presiona ~y~Y~w~ en uno de ellos antes de que suene el mediodía o la campana de la tarde (Sexto o Vísperas) y pide comer con ellos. Elige ~y~Pregunta si hay trabajo~w~ para un ~y~recado~w~ que pague monedas. Durante tus primeras ~y~2 horas~w~ de juego, los recados pagan el doble.~n~~n~~y~Bohuslav~w~, el comerciante del mercado de Talmberg, compra lo que recolectas. También vende cuerdas, pergaminos y un cabestro para caballo. Por un pfennig te llena el odre de agua. Los ~y~tablones de anuncios~w~ del mercado y de la aldea de la iglesia enumeran trabajos remunerados y noticias."},
	{"Juego de rol histórico", 12, "~w~Este es un reino ficticio del año 1200. Aquí todos interpretan a personas de esa época.~n~~n~~y~Habla y actúa según el punto.~w~ Deja las palabras, ideas y chistes modernos fuera de lugar. ~y~Solo conoce lo que sabe tu personaje.~w~ Lo que aprendes fuera del juego se queda afuera. ~y~Dales a los demás espacio para responder.~w~ Nunca fuerces un resultado a otro jugador. ~y~Tus elecciones importan.~w~ La fe, la posición, la casa y tu nombre cuentan.~n~~n~Entran conversaciones fuera del personaje ~y~/b~w~. Mar breve. Utilice ~y~/me~w~ y ~y~/do~w~ para describir lo que hace y lo que ven los demás."}
};

static s_TutorialGuiToken[MAX_PLAYERS];
static s_TutorialGuiBriefed[MAX_PLAYERS];
static s_TutorialGuiInfobox[MAX_PLAYERS];

TutorialGui_ShowStep(playerid,E_TUTORIAL_STEP:step)
{
	if (step <= TUTORIAL_NONE || step > TUTORIAL_DONE)
	{
		return;
	}

	s_TutorialGuiInfobox[playerid] = Infobox_Show(playerid,step == TUTORIAL_DONE ? ("estas listo") : ("Empezando"),s_TutorialText[step]);
	Kit_BounceNotice(playerid);

	if (step == TUTORIAL_DONE)
	{
		SetTimerEx("TutorialGui_HideDeferred",TUTORIAL_GUI_DONE_MS,false,"dd",playerid,++s_TutorialGuiToken[playerid]);
	}
	else
	{
		s_TutorialGuiToken[playerid]++;
	}
}

stock TutorialGui_ShowText(playerid,const text[],bool:isBouncing = true)
{
	s_TutorialGuiInfobox[playerid] = Infobox_Show(playerid,"Empezando",text,max(INFOBOX_ROWS,(strlen(text) + TUTORIAL_STEP_CHARS - 1) / TUTORIAL_STEP_CHARS));

	if (isBouncing)
	{
		Kit_BounceNotice(playerid);
	}

	s_TutorialGuiToken[playerid]++;
}

stock bool:TutorialGui_GetBriefing(brief,title[],body[],titleSize = sizeof(title),bodySize = sizeof(body))
{
	if (brief < 0 || brief >= TUTORIAL_BRIEF_COUNT)
	{
		return false;
	}

	strcopy(title,s_TutorialBriefs[brief][E_TUTORIAL_BRIEF_TITLE],titleSize);
	strcopy(body,s_TutorialBriefs[brief][E_TUTORIAL_BRIEF_BODY],bodySize);
	return true;
}

stock bool:TutorialGui_IsStepShown(playerid)
{
	return Util_IsValidPlayer(playerid) && s_TutorialGuiInfobox[playerid] != 0 && Infobox_IsShown(playerid,s_TutorialGuiInfobox[playerid]);
}

TutorialGui_ResetBriefings(playerid)
{
	s_TutorialGuiBriefed[playerid] = 0;
}

stock TutorialGui_WasBriefed(playerid,brief)
{
	return brief >= 0 && brief < TUTORIAL_BRIEF_COUNT && (s_TutorialGuiBriefed[playerid] & (1 << brief)) != 0;
}

bool:TutorialGui_ShowBriefing(playerid,brief)
{
	if (brief < 0 || brief >= TUTORIAL_BRIEF_COUNT || (s_TutorialGuiBriefed[playerid] & (1 << brief)))
	{
		return false;
	}

	s_TutorialGuiBriefed[playerid] |= 1 << brief;

	Infobox_Hide(playerid,s_TutorialGuiInfobox[playerid]);
	SetTimerEx("TutorialGui_BriefingDeferred",TUTORIAL_BRIEF_DELAY_MS,false,"dd",playerid,brief);
	return true;
}

forward TutorialGui_BriefingDeferred(playerid,brief);

public TutorialGui_BriefingDeferred(playerid,brief)
{
	yield 1;

	if (!IsPlayerConnected(playerid) || !Session_IsPlaying(playerid))
	{
		return;
	}

	if (Work_IsWorking(playerid))
	{
		TutorialGui_ShowStep(playerid,Tutorial_GetStep(playerid));
		return;
	}

	new epoch = Gui_BeginFlow(playerid), wait = TUTORIAL_BRIEF_READ_SECONDS, label[24], Float:x, Float:y, Float:width, Float:bodyHeight = float(s_TutorialBriefs[brief][E_TUTORIAL_BRIEF_ROWS]) * KIT_ROW;

	if (brief == TUTORIAL_BRIEF_NEEDS)
	{
		Hud_SetAttention(playerid,true);
	}

	for (;;)
	{
		Kit_Begin(playerid,KIT_LAYER_SCREEN,s_TutorialBriefs[brief][E_TUTORIAL_BRIEF_TITLE]);
		Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,TUTORIAL_BRIEF_WIDTH,bodyHeight + KIT_ROW + 16.0,s_TutorialBriefs[brief][E_TUTORIAL_BRIEF_TITLE],x,y,width);
		Kit_AddText(playerid,x,y,s_TutorialBriefs[brief][E_TUTORIAL_BRIEF_BODY],KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);

		if (wait > 0)
		{
			format(label,sizeof(label),"Continuar en %d",wait);
			Kit_AddButton(playerid,x + width / 2.0 - 45.0,y + bodyHeight + 8.0,90.0,label,KIT_NONE,KIT_COLOUR_MUTED);
		}
		else
		{
			Kit_AddButton(playerid,x + width / 2.0 - 45.0,y + bodyHeight + 8.0,90.0,"Continuar",TUTORIAL_BRIEF_CONTINUE,KIT_COLOUR_ACCENT);
			Kit_AddHighlight(playerid,s_TutorialBriefs[brief][E_TUTORIAL_BRIEF_TITLE],TUTORIAL_BRIEF_CONTINUE);
		}

		new Task:shown = Kit_Present(playerid);

		if (wait > 0)
		{
			Kit_ArmAfter(playerid,1000);
		}

		new pick = await shown;

		if (!Gui_IsFlowCurrent(playerid,epoch))
		{
			break;
		}

		if (pick == KIT_ARMED)
		{
			wait--;
			continue;
		}

		if (wait <= 0)
		{
			break;
		}
	}

	if (brief == TUTORIAL_BRIEF_NEEDS)
	{
		Hud_SetAttention(playerid,false);
	}

	if (Gui_IsFlowCurrent(playerid,epoch))
	{
		Kit_Close(playerid);
	}

	if (!IsPlayerConnected(playerid))
	{
		return;
	}

	switch (brief)
	{
		case TUTORIAL_BRIEF_NEXT:
		{
			TutorialGui_ShowBriefing(playerid,TUTORIAL_BRIEF_HISTORY);
			return;
		}
		case TUTORIAL_BRIEF_HISTORY:
		{
			Tutorial_EndWelcome(playerid);
			return;
		}
		default: {}
	}

	if (!Tutorial_IsActive(playerid))
	{
		return;
	}

	TutorialGui_ShowStep(playerid,Tutorial_GetStep(playerid));

	switch (brief)
	{
		case TUTORIAL_BRIEF_CRAFTING: SetTimerEx("Craft_OpenDeferred",0,false,"d",playerid);
		case TUTORIAL_BRIEF_WORK: Tutorial_OnWorkBriefed(playerid);
		default: {}
	}
}

forward TutorialGui_HideDeferred(playerid,token);

public TutorialGui_HideDeferred(playerid,token)
{
	if (IsPlayerConnected(playerid) && s_TutorialGuiToken[playerid] == token)
	{
		Infobox_Hide(playerid,s_TutorialGuiInfobox[playerid]);
	}

	return 1;
}

#include <pp-hooks>

hook OnPlayerConnect(playerid)
{
	s_TutorialGuiToken[playerid]++;
	s_TutorialGuiBriefed[playerid] = 0;
}

hook Session_OnStateChanged(playerid,E_SESSION_STATE:from,E_SESSION_STATE:to)
{
	#pragma unused to

	if (from == SESSION_PLAYING)
	{
		s_TutorialGuiToken[playerid]++;
		Infobox_Hide(playerid,s_TutorialGuiInfobox[playerid]);
	}
}
