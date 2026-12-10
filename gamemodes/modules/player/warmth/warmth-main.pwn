#include <pp-hooks>

hook OnGameModeInit()
{
	Command_Describe("warm","Personal: manténgase cómodo en cualquier frío.");
	Command_Describe("breath","Personal: aliento frío automático, siempre o apagado.");
}

hook OnMigrationRun()
{
	Migration_Add("warmth-1-column", "ALTER TABLE characters ADD COLUMN IF NOT EXISTS warmth SMALLINT NOT NULL DEFAULT 0");
}
