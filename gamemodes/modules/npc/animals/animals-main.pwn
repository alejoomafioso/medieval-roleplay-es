#include <pp-hooks>

hook Models_OnRegister()
{
	Models_AddSkin(ANIMAL_SKIN_RED_STAG,"animals/red_deer_stag.dff","animals/red_deer_stag.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_RED_HIND,"animals/red_deer_hind.dff","animals/red_deer_hind.txd",ANIMAL_BASE_PED);
	Models_AddObject(MODEL_CARCASS_RED_STAG,"animals/carcass_red_stag.dff","animals/red_deer_stag.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_RED_HIND,"animals/carcass_red_hind.dff","animals/red_deer_hind.txd",MAP_BASE_STATIC);
	Models_AddSkin(ANIMAL_SKIN_ROE_BUCK,"animals/roe_buck.dff","animals/roe_buck.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_ROE_DOE,"animals/roe_doe.dff","animals/roe_doe.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_BOAR,"animals/wild_boar.dff","animals/wild_boar.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_SOW,"animals/wild_sow.dff","animals/wild_sow.txd",ANIMAL_BASE_PED);
	Models_AddObject(MODEL_CARCASS_ROE_BUCK,"animals/carcass_roe_buck.dff","animals/roe_buck.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_ROE_DOE,"animals/carcass_roe_doe.dff","animals/roe_doe.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_BOAR,"animals/carcass_boar.dff","animals/wild_boar.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_SOW,"animals/carcass_sow.dff","animals/wild_sow.txd",MAP_BASE_STATIC);
	Models_AddSkin(ANIMAL_SKIN_WOLF,"animals/wolf.dff","animals/wolf.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_SHE_WOLF,"animals/wolf_f.dff","animals/wolf.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_FOX,"animals/fox.dff","animals/fox.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_VIXEN,"animals/fox_f.dff","animals/fox.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_BEAR,"animals/bear.dff","animals/bear.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_SHE_BEAR,"animals/bear_f.dff","animals/bear.txd",ANIMAL_BASE_PED);
	Models_AddObject(MODEL_CARCASS_WOLF,"animals/carcass_wolf.dff","animals/wolf.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_SHE_WOLF,"animals/carcass_wolf_f.dff","animals/wolf.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_FOX,"animals/carcass_fox.dff","animals/fox.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_VIXEN,"animals/carcass_fox_f.dff","animals/fox.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_BEAR,"animals/carcass_bear.dff","animals/bear.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_SHE_BEAR,"animals/carcass_bear_f.dff","animals/bear.txd",MAP_BASE_STATIC);
	Models_AddSkin(ANIMAL_SKIN_HARE,"animals/hare.dff","animals/hare.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_RABBIT,"animals/rabbit.dff","animals/rabbit.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_PHEASANT,"animals/pheasant_cock.dff","animals/pheasant_cock.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_DUCK,"animals/mallard_drake.dff","animals/mallard_drake.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_HERON,"animals/grey_heron.dff","animals/grey_heron.txd",ANIMAL_BASE_PED);
	Models_AddObject(MODEL_CARCASS_HARE,"animals/carcass_hare.dff","animals/hare.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_RABBIT,"animals/carcass_rabbit.dff","animals/rabbit.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_PHEASANT,"animals/carcass_pheasant.dff","animals/pheasant_cock.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_DUCK,"animals/carcass_duck.dff","animals/mallard_drake.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_DUCK_SWIM,"animals/duck_swim.dff","animals/mallard_drake.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_HERON,"animals/carcass_heron.dff","animals/grey_heron.txd",MAP_BASE_STATIC);
	Models_AddSkin(ANIMAL_SKIN_COW,"animals/cow.dff","animals/cow.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_SHEEP,"animals/sheep.dff","animals/sheep.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_GOAT,"animals/goat.dff","animals/goat.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_PIG,"animals/pig.dff","animals/pig.txd",ANIMAL_BASE_PED);
	Models_AddSkin(ANIMAL_SKIN_HEN,"animals/hen.dff","animals/hen.txd",ANIMAL_BASE_PED);
	Models_AddObject(MODEL_CARCASS_COW,"animals/carcass_cow.dff","animals/cow.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_SHEEP,"animals/carcass_sheep.dff","animals/sheep.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_GOAT,"animals/carcass_goat.dff","animals/goat.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_PIG,"animals/carcass_pig.dff","animals/pig.txd",MAP_BASE_STATIC);
	Models_AddObject(MODEL_CARCASS_HEN,"animals/carcass_hen.dff","animals/hen.txd",MAP_BASE_STATIC);
}

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Hay lobos?","~w~Sí. Los lobos cazan de noche y durante todo el día en invierno, y cazan a alguien que camina solo por el bosque. Un oso no abandona el terreno de su guarida y se vuelve contra cualquiera que se le acerque. Un jabalí herido carga contra quien lo lastimó. Quédate en compañía, lleva una lanza y mantente en los caminos después del anochecer.",true);
	Help_Register(HELP_SECTION_WORK,"¿Cómo me acerco al juego?","~w~Ciervos, liebres y pájaros huyen cuando te acercas. ~y~Agáchate~w~ y te dejarán acercarte el doble. Te quedas agachado cuando tensas un arco, una ballesta o una honda, y ~y~C~w~ te agachas o te pones de pie con uno desenvainado. Los ciervos y los jabalíes se quedan en los bosques, las liebres y los faisanes en las praderas y los bordes del bosque, los patos y las garzas en el agua.",true);
	Command_Describe("animals","Personal: enumerar los animales, dejar que los salvajes deambulen, engendrarlos o eliminarlos, matar o herir a los más cercanos.");
	SetTimer("Animals_ThinkTick",ANIMALS_THINK_MS,true);
	SetTimer("Animals_StreamTick",ANIMALS_STREAM_MS,true);
	Log_Info("animals","%d especies, %d lugares (%d guaridas); Los animales salvajes deambulan sobre cuerpos sustitutos hasta que sus pieles",ANIMAL_SPECIES_COUNT,ANIMALS_PLACES,ANIMALS_SEED_DENS);
}
