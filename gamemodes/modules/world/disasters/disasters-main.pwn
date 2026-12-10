#include <pp-hooks>

hook OnGameModeInit()
{
	Help_Register(HELP_SECTION_SURVIVAL,"¿Hay tormentas y plagas?","~w~Rara vez. El pregonero advierte primero de las señales: una tormenta, una inundación, una sequía o una enfermedad. Las tormentas arrojan relámpagos contra los techos de paja y enfrían a cualquiera que esté dentro de ellos; las inundaciones convierten los caminos en barro; la sequía encarece los alimentos y los incendios son feroces; En caso de enfermedad, la multitud en las aldeas se contagia.",true);
	Command_Describe("disaster","Personal: iniciar o detener una tormenta, inundación, sequía o pestilencia, hacer caer un rayo, enfermar los pueblos.");
	SetTimer("Disasters_Tick",DISASTERS_TICK_MS,true);
	Boot_RegisterLoader("Disasters_LoadOnBoot");
}

hook OnMigrationRun()
{
	Migration_Add("disasters-1-disasters","CREATE TABLE IF NOT EXISTS disasters (id INT UNSIGNED NOT NULL AUTO_INCREMENT, kind TINYINT NOT NULL, county_id INT NULL, starts_at INT NOT NULL, ends_at INT NOT NULL DEFAULT 0, severity TINYINT NOT NULL DEFAULT 1, season TINYINT NOT NULL DEFAULT 0, ended TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

forward Disasters_LoadOnBoot();

public Disasters_LoadOnBoot()
{
	new kind = await Disasters_Load(), name[20];
	Disasters_GetName(kind,name);
	Log_Info("disasters","%s %s",name,kind == -1 ? ("está en marcha") : (Disasters_IsWarned() ? ("esta viniendo") : ("está en marcha")));
	Boot_LoaderDone();
	return 1;
}
