#include <pp-hooks>

hook OnGameModeInit()
{
	Command_Describe("friends","Mira cuáles de tus amigos están en línea.","","Friends");
	Command_Describe("addfriend","Agrega a alguien a tu lista de amigos.","","Friends");
	Command_Describe("unfriend","Saca a alguien de tu lista de amigos.","","Friends");
}

hook OnMigrationRun()
{
	Migration_Add("friends-1-friends", "CREATE TABLE IF NOT EXISTS account_friends (account_id INT UNSIGNED NOT NULL, friend_id INT UNSIGNED NOT NULL, added_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY (account_id, friend_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}
