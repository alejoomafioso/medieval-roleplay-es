#define AILMENT_NAME_LEN (32)
#define AILMENT_CUE_LEN (120)
#define AILMENT_MAX_STAGES (5)
#define AILMENT_MAX_ACTIVE (6)
#define AILMENT_SEVERITY_MAX (100)
#define AILMENT_SEVERITY_LETHAL (50)
#define AILMENT_SEVERITY_STEP (15)
#define AILMENT_CARE_RECEDE (4)
#define AILMENT_REST_CARE (2)
#define AILMENT_TREAT_SEVERITY (15)
#define AILMENT_WOUND_DAMAGE (15.0)
#define AILMENT_WOUND_INFECTS (60)
#define AILMENT_SPREAD_RANGE (3.0)
#define AILMENT_SPREAD_PERCENT (10)
#define AILMENT_TURNS_CHRONIC (0)

enum
{
	AILMENT_CHILLS = 0,
	AILMENT_FROSTBITE,
	AILMENT_HEATSTROKE,
	AILMENT_FLUX,
	AILMENT_STING,
	AILMENT_WOUND,
	AILMENT_BROKEN_BONE,
	AILMENT_DUST_LUNG,
	AILMENT_ALCOHOLISM,
	AILMENT_COLD,
	AILMENT_FEVER,
	AILMENT_AGUE,
	AILMENT_ROTTEN_TEETH,
	AILMENT_GANGRENE,
	AILMENT_SCURVY,
	AILMENT_PLAGUE,
	AILMENT_POX,
	AILMENT_MELANCHOLY,
	AILMENT_MADNESS,
	AILMENT_OPIATE,
	AILMENT_COUNT,
}

enum
{
	MARK_NONE = 0,
	MARK_SCAR,
	MARK_LOST_FINGERS,
	MARK_CROOKED_LIMB,
	MARK_POCKMARKS,
	MARK_MISSING_TEETH,
	MARK_COUNT,
}

enum E_AILMENT_DEF
{
	E_AILMENT_DEF_NAME[AILMENT_NAME_LEN],
	E_AILMENT_DEF_STAGES,
	E_AILMENT_DEF_MARK,
}

enum E_AILMENT_STAGE
{
	E_STAGE_CUE[AILMENT_CUE_LEN],
	E_STAGE_SELF[AILMENT_CUE_LEN],
	E_STAGE_TURNS,
	E_STAGE_STAMINA,
	E_STAGE_HUNGER,
	E_STAGE_THIRST,
	E_STAGE_HEALTH,
	Float:E_STAGE_DRAIN,
	E_STAGE_WORK,
	bool:E_STAGE_LETHAL,
	bool:E_STAGE_DOWNED,
	bool:E_STAGE_SPREADS,
}

static const s_AilmentDefs[AILMENT_COUNT][E_AILMENT_DEF] = {
	{"Escalofríos", 3, MARK_NONE},
	{"Congelación", 3, MARK_LOST_FINGERS},
	{"Golpe de calor", 3, MARK_NONE},
	{"Flujo", 3, MARK_NONE},
	{"Hinchazón por picadura", 2, MARK_NONE},
	{"Herida persistente", 2, MARK_SCAR},
	{"Hueso roto", 2, MARK_NONE},
	{"Pulmón de polvo", 2, MARK_NONE},
	{"Alcoholismo", 3, MARK_NONE},
	{"Tos", 3, MARK_NONE},
	{"Fiebre", 3, MARK_NONE},
	{"Fiebre", 1, MARK_NONE},
	{"Dientes podridos", 3, MARK_MISSING_TEETH},
	{"Herida infectada", 3, MARK_LOST_FINGERS},
	{"Escorbuto", 3, MARK_NONE},
	{"Plaga", 3, MARK_NONE},
	{"Viruela", 3, MARK_POCKMARKS},
	{"Melancolía", 2, MARK_NONE},
	{"Locura", 1, MARK_NONE},
	{"Hambre de amapola", 4, MARK_NONE}
};

static const s_AilmentStages[AILMENT_COUNT][AILMENT_MAX_STAGES][E_AILMENT_STAGE] = {
	{
		{"escalofríos y estornudos", "Te has resfriado y no puedes dejar de temblar.", 1, 10, 120, 100, 0, 0.0, 0, false, false, true},
		{"parece helado hasta los huesos", "El escalofrío se ha instalado en tu pecho.", 2, 10, 120, 100, 0, 0.0, 0, false, false, true},
		{"huele, pero se ve mejor", "El escalofrío está pasando.", 1, 5, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"se frota los dedos entumecidos y grises", "Tienes congelación. No puedes sentir tus dedos.", 1, 0, 100, 100, 0, 0.0, 1, false, false, false},
		{"cojea sobre los pies congelados", "Los dedos de las manos y de los pies arden y duelen.", 2, 0, 100, 100, 0, 0.0, 1, false, false, false},
		{"tiene los dedos ennegrecidos", "Tus dedos se han vuelto negros. Podrías perderlos.", 2, 0, 100, 100, 10, 0.0, 1, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"está sonrojado y sudando", "Tienes un golpe de calor. El calor te marea.", 1, 30, 100, 200, 0, 0.0, 0, false, false, false},
		{"se tambalea, empapado en sudor", "Tu cabeza late y el suelo se balancea.", 1, 30, 100, 200, 0, 0.0, 1, false, false, false},
		{"se ha derrumbado por el calor", "Te desplomas por el calor. Un golpe de calor puede matarte.", 1, 30, 100, 200, 0, 2.0, 3, true, true, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"está doblado por calambres", "Tienes el flujo. Tus tripas se retuercen con calambres.", 1, 20, 150, 200, 0, 0.0, 0, false, false, true},
		{"corre hacia la zanja otra vez", "Nada permanece en ti.", 3, 20, 150, 200, 0, 0.0, 1, false, false, true},
		{"se está consumiendo", "Te estás consumiendo. El flujo puede matarte ahora.", 2, 20, 150, 200, 10, 2.0, 2, true, false, true},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"tiene la cara hinchada", "Tu cara palpita donde te atrapó la abeja.", 1, 10, 100, 100, 0, 0.0, 0, false, false, false},
		{"tiene una hinchazón que se desvanece", "La hinchazón está bajando.", 1, 5, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"favorece una herida fresca", "La herida está abierta y dolorida.", 2, 0, 100, 100, 10, 0.0, 0, false, false, false},
		{"tiene una herida cerrándose", "La herida se está cerrando.", 2, 0, 100, 100, 5, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"sostiene una extremidad rota", "El hueso está roto.", 3, 0, 100, 100, 0, 0.0, 2, false, false, false},
		{"lleva una férula", "El hueso se está tejiendo.", 4, 0, 100, 100, 0, 0.0, 1, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"tiene tos seca", "Toses polvo.", 5, 10, 100, 100, 10, 0.0, 0, false, false, false},
		{"jadea con cada respiración", "Cada respiración es trabajo.", 0, 30, 100, 100, 20, 0.0, 1, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"tiene la nariz roja", "Te vendría bien una copa.", 5, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"tiene manos temblorosas", "Tus manos no dejarán de temblar.", 5, 0, 100, 100, 0, 0.0, 1, false, false, false},
		{"es delgado y amarillo", "La bebida está arruinando tu salud.", 0, 10, 100, 100, 20, 0.0, 1, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"tiene secreción nasal", "Te moquea la nariz.", 1, 10, 100, 100, 0, 0.0, 0, false, false, true},
		{"tose húmedamente", "No puedes dejar de toser.", 2, 10, 100, 100, 0, 0.0, 0, false, false, true},
		{"se aclara la garganta", "La tos está desapareciendo.", 1, 5, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"es cálido al tacto", "Te sientes cálido y débil.", 1, 30, 100, 150, 0, 0.0, 1, false, false, true},
		{"se ve pálido y sudando", "Tienes fiebre.", 2, 30, 100, 150, 0, 0.0, 1, false, false, true},
		{"arde con fiebre", "Su fiebre está en su peor momento y puede matarlo.", 1, 30, 100, 150, 0, 3.0, 2, true, false, true},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"tiembla con un ataque", "Los ataques de temblores van y vienen.", 8, 40, 100, 100, 0, 0.0, 2, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"sostiene su mandíbula", "Me duele un diente.", 5, 0, 80, 100, 0, 0.0, 0, false, false, false},
		{"hace una mueca en cada bocado", "El diente se está pudriendo.", 10, 0, 80, 100, 0, 0.0, 0, false, false, false},
		{"tiene la mandibula hinchada", "Tu mandíbula está caliente e hinchada.", 2, 10, 80, 100, 0, 1.0, 1, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"tiene una herida roja enojada", "Tu herida está infectada. Está rojo y caliente.", 1, 0, 100, 100, 5, 0.0, 0, false, false, false},
		{"tiene una herida que supura pus", "Tu herida está supurando pus.", 2, 10, 100, 100, 10, 1.0, 1, false, false, false},
		{"huele a podredumbre", "La carne alrededor de tu herida está muriendo. Puede matarte.", 2, 30, 100, 100, 20, 2.0, 2, true, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"se ve pálido y cansado", "Te cansas rápidamente.", 5, 20, 100, 100, 0, 0.0, 0, false, false, false},
		{"tiene encías sangrantes", "Tus encías sangran.", 5, 20, 100, 100, 0, 0.0, 0, false, false, false},
		{"Tiene viejas heridas reabriendo", "Viejas heridas se están abriendo de nuevo. El escorbuto puede matarte.", 5, 20, 100, 100, 10, 0.5, 1, true, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"parece febril", "Te sientes febril.", 2, 20, 100, 150, 0, 0.0, 1, false, false, true},
		{"tiene hinchazones en el cuello", "La hinchazón aumenta en el cuello y la ingle.", 2, 50, 100, 150, 10, 1.0, 2, false, false, true},
		{"está marcado con puntos negros", "Manchas negras cubren tu piel. La plaga está en su peor momento y puede matarte.", 2, 50, 100, 150, 20, 3.0, 3, true, false, true},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"está enrojecido por la fiebre", "Te sientes febril.", 2, 30, 100, 150, 0, 0.0, 1, false, false, false},
		{"tiene la piel manchada", "Tienes viruela. Las manchas cubren tu piel.", 3, 30, 100, 100, 0, 0.0, 1, false, false, true},
		{"está cubierto de costras", "Las manchas se han formado costras.", 3, 10, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"camina con los hombros caídos", "Nada parece valer la pena.", 3, 15, 100, 100, 0, 0.0, 1, false, false, false},
		{"suspira y mira a la nada", "Los días son grises.", 5, 15, 100, 100, 0, 0.0, 1, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"murmura al aire", "Las voces han vuelto.", 0, 0, 100, 100, 0, 0.0, 1, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	},
	{
		{"tiene ojos vidriosos", "El mundo es suave y lejano.", 2, 0, 100, 100, 0, 0.0, 1, false, false, false},
		{"parece inquieto", "La amapola hace cada vez menos.", 3, 0, 100, 100, 0, 0.0, 1, false, false, false},
		{"rasguños y sudores", "Necesitas la amapola.", 5, 10, 100, 100, 0, 0.0, 1, false, false, false},
		{"tiembla y suda", "Estás en abstinencia. Cada hueso duele.", 3, 40, 100, 150, 0, 0.0, 2, false, false, false},
		{"", "", 0, 0, 100, 100, 0, 0.0, 0, false, false, false}
	}
};

stock bool:Ailment_IsValid(ailment)
{
	return ailment >= AILMENT_CHILLS && ailment < AILMENT_COUNT;
}

stock Ailment_GetName(ailment,dest[],size = sizeof(dest))
{
	if (!Ailment_IsValid(ailment))
	{
		strcopy(dest,"nada",size);
		return;
	}

	strcopy(dest,s_AilmentDefs[ailment][E_AILMENT_DEF_NAME],size);
}

stock Ailment_GetStageCount(ailment)
{
	return Ailment_IsValid(ailment) ? s_AilmentDefs[ailment][E_AILMENT_DEF_STAGES] : 0;
}

stock Ailment_GetMark(ailment)
{
	return Ailment_IsValid(ailment) ? s_AilmentDefs[ailment][E_AILMENT_DEF_MARK] : MARK_NONE;
}

stock bool:Ailment_IsValidStage(ailment,stage)
{
	return Ailment_IsValid(ailment) && stage >= 0 && stage < s_AilmentDefs[ailment][E_AILMENT_DEF_STAGES];
}

stock Ailment_GetStageTurns(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) ? s_AilmentStages[ailment][stage][E_STAGE_TURNS] : 0;
}

stock bool:Ailment_IsChronic(ailment)
{
	new last = Ailment_GetStageCount(ailment) - 1;
	return last >= 0 && s_AilmentStages[ailment][last][E_STAGE_TURNS] == AILMENT_TURNS_CHRONIC;
}

stock bool:Ailment_IsLethal(ailment)
{
	new last = Ailment_GetStageCount(ailment) - 1;
	return last >= 0 && s_AilmentStages[ailment][last][E_STAGE_LETHAL];
}

stock bool:Ailment_StageIsLethal(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) && s_AilmentStages[ailment][stage][E_STAGE_LETHAL];
}

stock bool:Ailment_StageDowns(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) && s_AilmentStages[ailment][stage][E_STAGE_DOWNED];
}

stock bool:Ailment_StageSpreads(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) && s_AilmentStages[ailment][stage][E_STAGE_SPREADS];
}

stock Ailment_GetStageCue(ailment,stage,dest[],size = sizeof(dest))
{
	if (!Ailment_IsValidStage(ailment,stage))
	{
		dest[0] = EOS;
		return;
	}

	strcopy(dest,s_AilmentStages[ailment][stage][E_STAGE_CUE],size);
}

stock Ailment_GetStageSelfText(ailment,stage,dest[],size = sizeof(dest))
{
	if (!Ailment_IsValidStage(ailment,stage))
	{
		dest[0] = EOS;
		return;
	}

	strcopy(dest,s_AilmentStages[ailment][stage][E_STAGE_SELF],size);
}

stock Ailment_GetStageStamina(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) ? s_AilmentStages[ailment][stage][E_STAGE_STAMINA] : 0;
}

stock Ailment_GetStageHunger(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) ? s_AilmentStages[ailment][stage][E_STAGE_HUNGER] : 100;
}

stock Ailment_GetStageThirst(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) ? s_AilmentStages[ailment][stage][E_STAGE_THIRST] : 100;
}

stock Ailment_GetStageHealth(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) ? s_AilmentStages[ailment][stage][E_STAGE_HEALTH] : 0;
}

stock Float:Ailment_GetStageDrain(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) ? s_AilmentStages[ailment][stage][E_STAGE_DRAIN] : 0.0;
}

stock Ailment_GetStageWork(ailment,stage)
{
	return Ailment_IsValidStage(ailment,stage) ? s_AilmentStages[ailment][stage][E_STAGE_WORK] : 0;
}
