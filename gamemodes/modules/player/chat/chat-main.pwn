#include <pp-hooks>

hook OnGameModeInit()
{
    new answer[HELP_ANSWER_LEN];
    format(answer,sizeof(answer),"~w~Usa ~y~/me <acción>~w~ para lo que hace tu personaje, como /me quitarse el barro de las botas. Utilice ~y~/do <descripción>~w~ para algo que otros puedan ver. Ambos llegan a personas a un radio de %d metros. Dé tiempo a los demás jugadores para responder antes de describir un resultado que los involucre.",floatround(CHAT_RANGE_ACTION));
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo describo acciones y escenas?",answer,true);
    format(answer,sizeof(answer),"~w~Escribe normalmente para hablar con las personas cercanas. Usa ~y~/s <text>~w~ para gritar dentro de %d metros. Usa ~y~/w <id o nombre> <texto>~w~ para susurrarle a un jugador dentro de %d metros. Otros que están cerca ven que murmuras, pero no leen tu susurro. Las identificaciones de los jugadores aparecen al lado de sus nombres.",floatround(CHAT_RANGE_SHOUT),floatround(CHAT_RANGE_WHISPER));
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo grito o susurro?",answer,false);
    format(answer,sizeof(answer),"~w~Utiliza ~y~/b <text>~w~ para chatear fuera de lo común dentro de %d metros. Utilice ~y~/pm <id o nombre> <mensaje>~w~ para enviar un mensaje privado fuera de lo común a un jugador en línea. Utilice ~y~/re <mensaje>~w~ para responder a la última persona que le envió un mensaje privado.",floatround(CHAT_RANGE_SAY));
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo hablo fuera de lugar?",answer,false);
    format(answer,sizeof(answer),"~w~Utiliza ~y~/doing <descripción>~w~ para poner una breve descripción debajo de tu etiqueta con tu nombre. Tiene una duración de %d minutos. Escriba ~y~/doing~w~ solo para borrarlo antes.",NAMETAG_DOING_MS / 60000);
    Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo muestro lo que está haciendo mi personaje?",answer,false);
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo aprende la gente mi nombre?","~w~Nadie sabe tu nombre hasta que tú se lo dices. Párate cerca de alguien y presiona ~y~H~w~ para presentarte. Hasta que lo hagas, simplemente verán a un extraño.~n~~n~La gente de otras tierras puede hablar un idioma que no conoces. Si lo hacen, verás sus palabras revueltas. Todo el mundo entiende ~y~Común~w~.");
	Help_Register(HELP_SECTION_ROLEPLAY,"¿Cómo debería jugar aquí?","~w~Este es un reino ficticio del año 1200. Aquí todos interpretan a personas de esa época.~n~~n~~y~Habla y actúa según el punto.~w~ Deja las palabras, ideas y chistes modernos fuera de lugar. ~y~Solo conoce lo que sabe tu personaje.~w~ Lo que aprendes fuera del juego se queda afuera. ~y~Dales a los demás espacio para responder.~w~ Nunca fuerces un resultado a otro jugador. ~y~Tus elecciones importan.~w~ La fe, la posición, la casa y tu nombre cuentan.~n~~n~Entran conversaciones fuera de lo común ~y~/b~w~. Sea breve. Utilice ~y~/me~w~ y ~y~/do~w~ para describir lo que hace y lo que ven los demás.");
	Command_Describe("me","Representar algo (20 m).","","Hablando");
	Command_Describe("melow","Representar algo en silencio (5 m).","","Hablando");
	Command_Describe("ame","Una acción sólo sobre tu cabeza, no en el chat.","","Hablando");
	Command_Describe("my","Una acción posesiva: Las manos de Name tiemblan.","","Hablando");
	Command_Describe("amy","Como /my, solo sobre tu cabeza.","","Hablando");
	Command_Describe("do","Describe algo a tu alrededor (20 m).","","Hablando");
	Command_Describe("doing","Una línea bajo tu nombre durante 5 minutos. Se borra sola.","","Hablando");
	Command_Describe("to","Habla con gente por id, como /to 3,7 Buenos días.","","Hablando");
	Command_Describe("lowto","Habla en voz baja con gente por id (5 m).","","Hablando");
	Command_Describe("lowerto","Habla muy bajito con gente por id (5 m).","","Hablando");
	Command_Describe("s","Grita para que te oiga la gente a 40 m.","","Hablando");
	Command_Describe("shout","Grita para que te oiga la gente a 40 m.","","Hablando");
	Command_Describe("shoutto","Grita a gente por id.","","Hablando");
	Command_Describe("w","Susurra a una persona a menos de 3 m.","","Hablando");
	Command_Describe("whisper","Susurra a una persona a menos de 3 m.","","Hablando");
	Command_Describe("addwhisper","Añade o quita a alguien de tu grupo de susurros.","","Hablando");
	Command_Describe("gw","Susurra a todos en tu grupo de susurros a menos de 3 m.","","Hablando");
	Command_Describe("groupwhisper","Susurra a todos en tu grupo de susurros a menos de 3 m.","","Hablando");
	Command_Describe("b","Fuera de personaje, cerca (20 m).","","Fuera de personaje");
	Command_Describe("blow","Fuera de personaje, en voz baja (5 m).","","Fuera de personaje");
	Command_Describe("blower","Fuera de personaje, muy bajito (5 m).","","Fuera de personaje");
	Command_Describe("pm","Un mensaje privado fuera de personaje.","","Fuera de personaje");
	Command_Describe("re","Responde al último mensaje privado que recibiste.","","Fuera de personaje");
	Command_Describe("dod","Un /do privado a una persona, esté donde esté.","","Hablando");
	AnimPreload_Register("GANGS");
	Log_Info("chat","decir %.0fm, gritar %.0fm, susurrar %.0fm",CHAT_RANGE_SAY,CHAT_RANGE_SHOUT,CHAT_RANGE_WHISPER);
}
