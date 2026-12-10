#define PLAYERSTATE_NAME_LENGTH (24)

stock PlayerState_GetName(PLAYER_STATE:playerState,dest[],size = sizeof (dest))
{
	switch (playerState)
	{
		case PLAYER_STATE_NONE:
		{
			strcopy(dest,"ninguno",size);
		}
		case PLAYER_STATE_ONFOOT:
		{
			strcopy(dest,"a pie",size);
		}
		case PLAYER_STATE_DRIVER:
		{
			strcopy(dest,"conduciendo",size);
		}
		case PLAYER_STATE_PASSENGER:
		{
			strcopy(dest,"pasajero",size);
		}
		case PLAYER_STATE_EXIT_VEH:
		{
			strcopy(dest,"saliendo del vehículo",size);
		}
		case PLAYER_STATE_WASTED:
		{
			strcopy(dest,"muerto",size);
		}
		case PLAYER_STATE_SPAWNED:
		{
			strcopy(dest,"generado",size);
		}
		case PLAYER_STATE_SPECTATING:
		{
			strcopy(dest,"observando",size);
		}
		default:
		{
			strcopy(dest,"desconocido",size);
		}
	}
}

stock PlayerState_GetCameraModeName(CAM_MODE:cameraMode,dest[],size = sizeof (dest))
{
	switch (cameraMode)
	{
		case CAM_MODE_NONE:
		{
			strcopy(dest,"ninguno",size);
		}
		case CAM_MODE_BEHINDCAR:
		{
			strcopy(dest,"detrás del auto",size);
		}
		case CAM_MODE_FOLLOWPED:
		{
			strcopy(dest,"siguiendo a un peatón",size);
		}
		case CAM_MODE_SNIPER:
		{
			strcopy(dest,"mira de francotirador",size);
		}
		case CAM_MODE_ROCKETLAUNCHER:
		{
			strcopy(dest,"mira de cohetes",size);
		}
		case CAM_MODE_FIXED:
		{
			strcopy(dest,"fijo",size);
		}
		case CAM_MODE_1STPERSON:
		{
			strcopy(dest,"primera persona",size);
		}
		case CAM_MODE_CAM_ON_A_STRING:
		{
			strcopy(dest,"persecución de vehículos",size);
		}
		case CAM_MODE_BEHINDBOAT:
		{
			strcopy(dest,"detrás del barco",size);
		}
		case CAM_MODE_CAMERA:
		{
			strcopy(dest,"arma de la cámara",size);
		}
		case CAM_MODE_ROCKETLAUNCHER_HS:
		{
			strcopy(dest,"mira buscadora de calor",size);
		}
		case CAM_MODE_AIMWEAPON:
		{
			strcopy(dest,"apuntando",size);
		}
		case CAM_MODE_AIMWEAPON_FROMCAR:
		{
			strcopy(dest,"apuntando en el vehículo",size);
		}
		case CAM_MODE_DW_HELI_CHASE:
		{
			strcopy(dest,"persecución en helicóptero",size);
		}
		default:
		{
			strcopy(dest,"desconocido",size);
		}
	}
}

stock PlayerState_GetSpecialActionName(SPECIAL_ACTION:specialAction,dest[],size = sizeof (dest))
{
	switch (specialAction)
	{
		case SPECIAL_ACTION_NONE:
		{
			strcopy(dest,"ninguno",size);
		}
		case SPECIAL_ACTION_DUCK:
		{
			strcopy(dest,"agachado",size);
		}
		case SPECIAL_ACTION_USEJETPACK:
		{
			strcopy(dest,"jetpack",size);
		}
		case SPECIAL_ACTION_ENTER_VEHICLE:
		{
			strcopy(dest,"entrando al vehículo",size);
		}
		case SPECIAL_ACTION_EXIT_VEHICLE:
		{
			strcopy(dest,"saliendo del vehículo",size);
		}
		case SPECIAL_ACTION_DANCE1 .. SPECIAL_ACTION_DANCE4:
		{
			strcopy(dest,"bailando",size);
		}
		case SPECIAL_ACTION_HANDSUP:
		{
			strcopy(dest,"manos arriba",size);
		}
		case SPECIAL_ACTION_USECELLPHONE:
		{
			strcopy(dest,"en el teléfono",size);
		}
		case SPECIAL_ACTION_SITTING:
		{
			strcopy(dest,"sentado",size);
		}
		case SPECIAL_ACTION_STOPUSECELLPHONE:
		{
			strcopy(dest,"guardando el teléfono",size);
		}
		case SPECIAL_ACTION_DRINK_BEER:
		{
			strcopy(dest,"bebiendo cerveza",size);
		}
		case SPECIAL_ACTION_SMOKE_CIGGY:
		{
			strcopy(dest,"fumando",size);
		}
		case SPECIAL_ACTION_DRINK_WINE:
		{
			strcopy(dest,"bebiendo vino",size);
		}
		case SPECIAL_ACTION_DRINK_SPRUNK:
		{
			strcopy(dest,"bebiendo sprunk",size);
		}
		case SPECIAL_ACTION_CUFFED:
		{
			strcopy(dest,"esposado",size);
		}
		case SPECIAL_ACTION_CARRY:
		{
			strcopy(dest,"cargando",size);
		}
		case SPECIAL_ACTION_PISSING:
		{
			strcopy(dest,"orinando",size);
		}
		default:
		{
			strcopy(dest,"desconocido",size);
		}
	}
}

stock PlayerState_GetWeaponStateName(WEAPONSTATE:weaponState,dest[],size = sizeof (dest))
{
	switch (weaponState)
	{
		case WEAPONSTATE_NO_BULLETS:
		{
			strcopy(dest,"vacío",size);
		}
		case WEAPONSTATE_LAST_BULLET:
		{
			strcopy(dest,"última bala",size);
		}
		case WEAPONSTATE_MORE_BULLETS:
		{
			strcopy(dest,"cargado",size);
		}
		case WEAPONSTATE_RELOADING:
		{
			strcopy(dest,"recargando",size);
		}
		default:
		{
			strcopy(dest,"desconocido",size);
		}
	}
}

stock bool:PlayerState_IsInVehicle(playerid)
{
	new PLAYER_STATE:playerState = GetPlayerState(playerid);

	return playerState == PLAYER_STATE_DRIVER || playerState == PLAYER_STATE_PASSENGER;
}

stock bool:PlayerState_IsAiming(playerid)
{
	new CAM_MODE:cameraMode = GetPlayerCameraMode(playerid);

	return cameraMode == CAM_MODE_AIMWEAPON || cameraMode == CAM_MODE_AIMWEAPON_FROMCAR || cameraMode == CAM_MODE_SNIPER || cameraMode == CAM_MODE_ROCKETLAUNCHER || cameraMode == CAM_MODE_ROCKETLAUNCHER_HS;
}
