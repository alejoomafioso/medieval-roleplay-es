#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Por qué soy tan lento?","~w~Todo lo que llevas tiene un peso. Sobre lo que puedes cargar no puedes correr. Mucho más allá solo puedes caminar: mantén presionado ~y~~k~~SNEAK_ABOUT~~w~, o te detienes para recuperar el aliento. La fuerza de voluntad lleva más, al igual que una ~y~cartera~w~ o una ~y~mochila~w~ en tu bolso. Nunca se rechaza nada: simplemente se reduce la velocidad.",true);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Cómo llevo troncos y sacos?","~w~En los brazos se llevan troncos, vigas, bloques de piedra, sacos llenos, barriles y cadáveres: no se puede correr, saltar ni luchar, y con dos sólo se puede caminar. ~y~Agáchate~w~ para dejar uno en el suelo; un golpe te lo arranca de los brazos. Un carro o un animal de carga transporta a muchos.",true);
	Help_Register(HELP_SECTION_SURVIVAL,"¿Para qué sirven los bolsos y cestas?","~w~Usa una ~y~cartera~w~, ~y~mochila~w~ o ~y~riñonera~w~ de tu bolso para abrirlo: más espacio para tus cosas. Una ~y~cesta~w~ contiene productos, una ~y~crella~w~ pescado. Lo que hay en ellos va donde va la bolsa.",false);
	Command_Describe("carrydebug","Personal: tu peso, límite, banda de carga, cargas voluminosas y ritmo.");
	Character_RegisterBusyCheck("Carry_BusyCheck");
	SetTimer("Carry_Tick",CARRY_TICK_MS,true);
	AnimPreload_Register("CARRY");
	AnimPreload_Register(CARRY_SHOULDER_LIB);

	for (new load = 1;load < CARRY_LOAD_COUNT;load++)
	{
		new lib[16], name[24];
		Carry_GetHoldAnim(g_CarryLoadGrip[load] == CARRY_GRIP_ARMS ? CARRY_HOLD_STILL : CARRY_HOLD_SHOULDER,lib,name);
		Attach_SetPresetAnim(Attach_FindPresetByModel(g_CarryLoadModel[load]),lib,name);
	}
}

hook OnMigrationRun()
{
	new const tables[][] = {"character_items", "container_items", "dropped_items", "claims"};
	new const params[] = {ITEM_SATCHEL, ITEM_BACKPACK, ITEM_BELT_POUCH, ITEM_BASKET, ITEM_WOVEN_BASKET, ITEM_CREEL};
	new key[MIGRATION_KEY_LEN], sql[192];

	for (new i = 0;i < sizeof(tables);i++)
	{
		format(key,sizeof(key),"carry-data-%s",tables[i]);
		Inventory_FormatWearToData(sql,tables[i],params,sizeof(params));
		Migration_Add(key,sql);
	}
}
