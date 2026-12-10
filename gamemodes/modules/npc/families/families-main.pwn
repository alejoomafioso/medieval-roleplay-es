#include <pp-hooks>

hook OnGameModeInit()
{
    new library[20], name[20];
    for (new E_FAMILY_ACT:act = FAMILY_ACT_STAND;act < FAMILY_ACT_COUNT;act++)
    {
        if (Families_GetActivityAnimation(act,library,sizeof(library),name,sizeof(name)))
        {
            AnimPreload_Register(library);
        }
    }
    AnimPreload_Register("INT_OFFICE");
    AnimPreload_Register("BOMBER");
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Adónde van los aldeanos durante el día?","~w~Cada aldeano tiene su propio día. Los artesanos trabajan en su oficio mientras los agricultores salen al campo. Las esposas van a buscar agua al pozo y hilan con los vecinos. Los niños juegan en el green. Casi todo el mundo va a misa el domingo. El sábado los vendedores van al ~y~mercado de Talmberg~w~. La lluvia y la nieve mantienen a la mayoría de ellos en el interior.~n~~n~Para escuchar lo que alguien está haciendo, presiona ~y~Y~w~, elige ~y~Habla con ellos~w~, luego ~y~Trabajar~w~ > ~y~¿Qué estás haciendo?~w~.",false);
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué es el círculo giratorio?","~w~La mayoría de las tardes después de ~y~Ninguna~w~, las esposas de las casas vecinas se sientan junto a la puerta de una casa y hilan juntas. Cada esposa se une cada dos días, en una casa diferente cada vez. En cambio, cuando llueve o nieva, giran en casa.",false);
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Por qué un aldeano está en cama durante el día?","~w~Están enfermos. De vez en cuando, algún aldeano enferma y permanece en cama durante uno o tres días. Alguien de la casa se sienta con ellos en la ~y~Terce~w~, después de ~y~Nones~w~ y antes de las ~y~Vísperas~w~. Si preguntas qué están haciendo, te dirán que están enfermos.",false);

	Help_Register(HELP_SECTION_ROLEPLAY,"¿Quiénes son las familias de los pueblos?","~w~Cada casa tiene una familia. Trabajan de día: en el campo, en el patio, en el bosque, en el mercado o en el hogar. Cuando suena la campana de ~y~Sexta~w~ y ~y~Vísperas~w~ van a casa y comen, y en ~y~Completas~w~ se van a la cama.~n~~n~Camina hacia uno de ellos y presiona ~y~Y~w~ para hablar, pedir trabajo o pedir comer con ellos.");
    new mealHelp[HELP_ANSWER_LEN];
    format(mealHelp,sizeof(mealHelp),"~w~Pregúntale a uno de ellos si puedes comer con ellos antes de que comience la comida. Una casa pobre pide una moneda por el bote, una vez. Si alquilas una habitación en su casa, siempre serás bienvenido.~n~~n~Las comidas comienzan %d minutos después de la Sexta y las Vísperas. Entre después del timbre y párese en un asiento libre. Si aún no te han preguntado, ~y~Y~w~ te pregunta si puedes comer con ellos. Una vez que eres bienvenido, ~y~Y~w~ te sienta. Después de la gracia, presiona ~y~Y~w~ para darle un mordisco. Te hablarán entre bocado y bocado: responde antes de tomar el siguiente. Limpia tu plato y les agradarás más, y te vas ~y~Bien alimentado~w~. Levantarse temprano es de mala educación.",FAMILY_MEAL_WINDOW);
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo como en familia?",mealHelp);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Qué son los recados?","~w~Pregúntale a un aldeano si hay trabajo. Quizás quieran que les traigan leña, pescado o sal, o que les lleven un paquete a alguien que está en otra casa. Te pagan una pequeña moneda y la familia piensa mejor de ti.~n~~n~Las familias a las que les gustas te saludan por tu nombre y te alimentan gratis.",false);
	new answer[HELP_ANSWER_LEN];
	format(answer,sizeof(answer),"~w~Hasta que hayas jugado ~y~%d horas~w~, los recados familiares te pagan el doble. Un recado de 4 pfennig te paga 8.~n~~n~La barra ~y~Salario del recién llegado~w~ al lado del mapa muestra cuánto tiempo le queda. Recibirás un mensaje cuando finalice.",FAMILY_NEWCOMER_MINUTES / 60);
	Help_Register(HELP_SECTION_START,"¿Por qué los mandados me pagan el doble?",answer,true);
	Timer_Start(Families_NewcomerTick,FAMILY_NEWCOMER_TICK_MS);
	Command_Describe("family","Personal: enumere los hogares, lea en cuál se encuentra o cerca, comience o finalice su comida, establezca su favor o sus tiendas, haga sus recados, congele o actualice el lugar donde se encuentra la gente.");
	Command_Describe("days","Personal: muestra cómo es el día de hoy, quién está dónde y por qué, marca a alguien enfermo o cambia de taller.");
	Keys_RegisterContext(KEY_YES,FAMILY_SEAT_KEY_PRIO,"Families_PromptContext");
	SetTimer("Families_Tick",FAMILY_TICK_MS * 2,true);
	SetTimer("Families_MealTimer",FAMILY_TICK_MS,true);
	SetTimer("Families_PromptTick",FAMILY_PROMPT_MS,true);
	Boot_RegisterLoader("Families_LoadOnBoot");
}

hook OnMigrationRun()
{
	Migration_Add("npc_households","CREATE TABLE IF NOT EXISTS households (id INT UNSIGNED NOT NULL PRIMARY KEY, house_key VARCHAR(16) NOT NULL UNIQUE, name VARCHAR(32) NOT NULL, wealth TINYINT NOT NULL DEFAULT 1, trade TINYINT NULL, piety TINYINT NOT NULL DEFAULT 1, stores SMALLINT NOT NULL DEFAULT 100) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("npc_household_members","CREATE TABLE IF NOT EXISTS household_members (id INT UNSIGNED NOT NULL PRIMARY KEY, household_id INT UNSIGNED NOT NULL, actor_id INT UNSIGNED NULL, name VARCHAR(16) NOT NULL, role TINYINT NOT NULL, age_band TINYINT NOT NULL DEFAULT 2, skin SMALLINT NOT NULL DEFAULT 0, persona SMALLINT NOT NULL DEFAULT 0, seat SMALLINT NOT NULL DEFAULT -1, bed SMALLINT NOT NULL DEFAULT -1, married_to_character_id INT UNSIGNED NULL, KEY household (household_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("npc_errand_progress","CREATE TABLE IF NOT EXISTS errand_progress (character_id INT UNSIGNED NOT NULL, errand_key VARCHAR(32) NOT NULL, state TINYINT NOT NULL DEFAULT 0, taken_at INT NOT NULL DEFAULT 0, done_at INT NOT NULL DEFAULT 0, PRIMARY KEY (character_id, errand_key)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Migration_Add("npc_household_favour","CREATE TABLE IF NOT EXISTS household_favour (household_id INT UNSIGNED NOT NULL, character_id INT UNSIGNED NOT NULL, favour SMALLINT NOT NULL DEFAULT 0, last_meal_at INT NOT NULL DEFAULT 0, PRIMARY KEY (household_id, character_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
	Families_AddSkinMigration();
}
