#define ACCOUNT_GUI_WARNING_TITLE "Leer antes de cerrar"
#define ACCOUNT_GUI_WELCOME_TITLE "Bienvenido al juego de rol medieval"
#define ACCOUNT_GUI_SUMMARY_COLOUR (0xD8CCB2FF)
#define ACCOUNT_GUI_QUIZ_TITLE "El cuestionario de juego de rol"
#define ACCOUNT_GUI_PASS_TITLE "Pasaste"
#define ACCOUNT_GUI_FAIL_TITLE "No esta vez"
#define ACCOUNT_GUI_WAIT_TITLE "Vuelve m\225s tarde"
#define ACCOUNT_GUI_BANNED_TITLE "Vetado"
#define ACCOUNT_GUI_REGISTER_TITLE "Registro"
#define ACCOUNT_GUI_CONFIRM_TITLE "Confirma tu contrase\241a"
#define ACCOUNT_GUI_QUIZ_WIDTH (400.0)
#define ACCOUNT_GUI_MESSAGE_WIDTH (340.0)
#define ACCOUNT_GUI_TOP (138.0)
#define ACCOUNT_GUI_LETTER_GAP (12.0)

static const s_AccountLauncherWarning[] = "~r~No estás usando el launcher open.mp.~w~~n~~n~Otros clientes, el cliente SA-MP estándar también, tienen exploits que pueden~n~dañar tu PC. Otros jugadores también pueden leer los datos de tu juego.~n~~n~Obtén el launcher más reciente desde open.mp. Tiene muchas actualizaciones de seguridad~n~y corrige errores del juego que otros lanzadores todavía tienen.~n~~n~El staff puede desconectarte si tu cliente se comporta de manera extraña.";

static const s_AccountWelcome[] = "~w~Medieval rol está ambientado en un reino ficticio~n~en el año 1200. Todos aquí interpretan a una persona de esa época.~n~~n~~y~Tu juego de roles tiene que ser histórico.~w~ Habla y actúa~n~como lo hacía la gente en aquel entonces. Las palabras, ideas~n~y chistes modernos permanecen fuera de lugar.~n~~n~Si eres nuevo, el tutorial te muestra los conceptos básicos~n~después de registrarte.";

static bool:AccountGui_IsCurrent(playerid,epoch)
{
	return Gui_IsFlowCurrent(playerid,epoch) && Account_GetAuthState(playerid) == E_ACCOUNT_AUTH_DIALOG;
}

AccountGui_Welcome(playerid,bool:isNew)
{
	yield 1;

	new epoch = Gui_BeginFlow(playerid);

	if (!IsPlayerUsingOmp(playerid))
	{
		Gui_ShowMessage(playerid,ACCOUNT_GUI_WARNING_TITLE,s_AccountLauncherWarning,GUI_BUTTON_OKAY,380.0);

		if (!AccountGui_IsCurrent(playerid,epoch))
		{
			return;
		}

		SendClientMessage(playerid,ACCOUNT_GUI_SUMMARY_COLOUR,"Instale el launcher open.mp desde open.mp para mantenerse protegido.");
	}

	Gui_ShowMessage(playerid,ACCOUNT_GUI_WELCOME_TITLE,s_AccountWelcome,"¡Vale!",340.0);

	if (!AccountGui_IsCurrent(playerid,epoch))
	{
		return;
	}

	MessageSplit_SendClientMessage(playerid,ACCOUNT_GUI_SUMMARY_COLOUR,"Medieval rol está ambientado en un reino ficticio del año 1200. El juego de roles aquí tiene que ser histórico. Las palabras e ideas modernas permanecen fuera de lugar.");

	if (!isNew)
	{
		AccountGui_ShowLogin(playerid);
		return;
	}

	if (Account_GetQuizWait(playerid) != 0)
	{
		AccountGui_ShowCooldown(playerid);
		return;
	}

	AccountGui_ShowRegister(playerid);
}

AccountGui_ShowLogin(playerid)
{
	yield 1;

	new epoch = Gui_BeginFlow(playerid), response[DIALOG_RESPONSE], name[ACCOUNT_USERNAME_MAX + 1], body[256];
	Account_GetName(playerid,name);

	for (;;)
	{
		format(body,sizeof(body),GUI_TEXT "Bienvenido de nuevo a Medieval rol, " GUI_ACCENT "%s" GUI_TEXT ".\n\nIngresa su contraseña para continuar.",name);

		if (Account_GetAttempts(playerid) > 0)
		{
			format(body,sizeof(body),"%s\n\n" GUI_BAD "Esa contraseña era incorrecta. Intentos restantes: %d.",body,ACCOUNT_MAX_LOGIN_ATTEMPTS - Account_GetAttempts(playerid));
		}

		await_arr(response) ShowAsyncDialog(playerid,DIALOG_STYLE_PASSWORD,"Iniciar sesión",body,"Entrar",GUI_BUTTON_LEAVE);

		if (!AccountGui_IsCurrent(playerid,epoch))
		{
			return;
		}

		if (!response[DIALOG_RESPONSE_RESPONSE])
		{
			if (!Gui_ConfirmLeave(playerid))
			{
				if (!AccountGui_IsCurrent(playerid,epoch))
				{
					return;
				}

				continue;
			}

			if (!AccountGui_IsCurrent(playerid,epoch))
			{
				return;
			}

			Gui_Notify(playerid,"Necesitas iniciar sesión para jugar.");
			Account_KickDelayed(playerid);
			return;
		}

		if (isnull(response[DIALOG_RESPONSE_INPUTTEXT]))
		{
			continue;
		}

		Account_SubmitLogin(playerid,response[DIALOG_RESPONSE_INPUTTEXT]);
		return;
	}
}

static bool:AccountGui_AskLeave(playerid,epoch)
{
	new bool:isLeaving = Gui_ConfirmLeave(playerid);

	if (!AccountGui_IsCurrent(playerid,epoch))
	{
		return true;
	}

	if (!isLeaving)
	{
		return false;
	}

	Gui_Notify(playerid,"Debes aprobar el cuestionario de juego de roles para jugar.");
	Account_KickDelayed(playerid);
	return true;
}

static AccountGui_OpenPanel(playerid,const title[],Float:width,Float:contentHeight,&Float:x,&Float:y,&Float:contentWidth)
{
	new Float:height = contentHeight + KIT_PANEL_EXTRA, Float:top = 224.0 - height / 2.0;

	if (top < ACCOUNT_GUI_TOP)
	{
		top = ACCOUNT_GUI_TOP;
	}

	Kit_Begin(playerid,KIT_LAYER_SCREEN,title);
	Kit_AddPanel(playerid,320.0 - width / 2.0,top,width,height,title,x,y,contentWidth);
}

static Task:AccountGui_Message(playerid,const title[],const text[],const button[],colour)
{
	new Float:x, Float:y, Float:width, Float:textHeight = Gui_TextHeight(text,ACCOUNT_GUI_MESSAGE_WIDTH);
	AccountGui_OpenPanel(playerid,title,ACCOUNT_GUI_MESSAGE_WIDTH,textHeight + KIT_ROW + 10.0,x,y,width);
	Kit_AddText(playerid,x,y,text,KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
	Kit_AddButton(playerid,x + width / 2.0 - 45.0,y + textHeight + 8.0,90.0,button,1,colour);
	return Kit_Present(playerid);
}

static Task:AccountGui_Question(playerid,index)
{
	new title[KIT_TITLE_LEN], text[ACCOUNT_QUIZ_TEXT_LEN], option[ACCOUNT_QUIZ_OPTION_LEN], Float:x, Float:y, Float:width;
	new Float:textWidth = ACCOUNT_GUI_QUIZ_WIDTH * (1.0 - KIT_BOX_INSET_X * 2.0), Float:optionWidth = textWidth - ACCOUNT_GUI_LETTER_GAP;
	new Float:questionHeight, Float:contentHeight;
	format(title,sizeof(title),"Pregunta %d de %d",index + 1,ACCOUNT_QUIZ_DRAW);
	Account_QuizGetText(playerid,index,text);
	questionHeight = float(Gui_CountLines(text,textWidth)) * GUI_MESSAGE_LINE;
	contentHeight = questionHeight + 8.0 + GUI_MESSAGE_LINE + 4.0;

	for (new slot = 0;slot < ACCOUNT_QUIZ_OPTIONS;slot++)
	{
		Account_QuizGetOption(playerid,index,slot,option);
		contentHeight += float(Gui_CountLines(option,optionWidth)) * GUI_MESSAGE_LINE + 5.0;
	}

	AccountGui_OpenPanel(playerid,title,ACCOUNT_GUI_QUIZ_WIDTH,contentHeight,x,y,width);
	Kit_AddText(playerid,x,y,text,KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
	y += questionHeight + 8.0;

	for (new slot = 0;slot < ACCOUNT_QUIZ_OPTIONS;slot++)
	{
		new value = Account_QuizGetOption(playerid,index,slot,option), Float:rowHeight = float(Gui_CountLines(option,optionWidth)) * GUI_MESSAGE_LINE + 2.0, letter[4];
		format(letter,sizeof(letter),"%c.",'a' + slot);
		Kit_AddHit(playerid,x - 3.0,y - 1.0,width + 6.0,rowHeight,value);
		Kit_AddText(playerid,x,y,letter,KIT_COLOUR_ACCENT,KIT_TEXT_ROW);
		Kit_AddText(playerid,x + ACCOUNT_GUI_LETTER_GAP,y,option,KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width - ACCOUNT_GUI_LETTER_GAP);
		y += rowHeight + 3.0;
	}

	Kit_AddText(playerid,x,y + 2.0,"Haga clic en la respuesta que crea que es correcta.",KIT_COLOUR_MUTED,KIT_TEXT_ROW);
	return Kit_Present(playerid);
}

AccountGui_ShowRegister(playerid)
{
	yield 1;

	new epoch = Gui_BeginFlow(playerid), response[DIALOG_RESPONSE], name[ACCOUNT_USERNAME_MAX + 1], body[384], error[96], password[ACCOUNT_PASSWORD_MAX + 1];
	Account_GetName(playerid,name);
	error[0] = EOS;

	for (;;)
	{
		format(body,sizeof(body),GUI_TEXT "Bienvenido al juego de rol medieval, " GUI_ACCENT "%s" GUI_TEXT ".\n\nElige una contraseña para proteger tu cuenta.\nDebe tener una longitud de caracteres de %d a %d.\n\nDespués de esto, realiza una breve prueba sobre juegos de rol aquí.",name,ACCOUNT_PASSWORD_MIN,ACCOUNT_PASSWORD_MAX);

		if (error[0] != EOS)
		{
			format(body,sizeof(body),"%s\n\n" GUI_BAD "%s",body,error);
		}

		await_arr(response) ShowAsyncDialog(playerid,DIALOG_STYLE_PASSWORD,ACCOUNT_GUI_REGISTER_TITLE,body,GUI_BUTTON_CONTINUE,GUI_BUTTON_LEAVE);

		if (!AccountGui_IsCurrent(playerid,epoch))
		{
			return;
		}

		if (!response[DIALOG_RESPONSE_RESPONSE])
		{
			if (AccountGui_AskLeave(playerid,epoch))
			{
				return;
			}

			continue;
		}

		new length = strlen(response[DIALOG_RESPONSE_INPUTTEXT]);

		if (length < ACCOUNT_PASSWORD_MIN || length > ACCOUNT_PASSWORD_MAX)
		{
			format(error,sizeof(error),"Esa contraseña es %s. Utilice caracteres %d a %d.",(length < ACCOUNT_PASSWORD_MIN) ? ("demasiado corto") : ("demasiado tiempo"),ACCOUNT_PASSWORD_MIN,ACCOUNT_PASSWORD_MAX);
			continue;
		}

		strcopy(password,response[DIALOG_RESPONSE_INPUTTEXT]);
		await_arr(response) ShowAsyncDialog(playerid,DIALOG_STYLE_PASSWORD,ACCOUNT_GUI_CONFIRM_TITLE,GUI_TEXT "Escriba la misma contraseña nuevamente para saber que es correcta.","Entrar",GUI_BUTTON_BACK);

		if (!AccountGui_IsCurrent(playerid,epoch))
		{
			return;
		}

		if (!response[DIALOG_RESPONSE_RESPONSE])
		{
			error[0] = EOS;
			continue;
		}

		if (isnull(response[DIALOG_RESPONSE_INPUTTEXT]) || strcmp(password,response[DIALOG_RESPONSE_INPUTTEXT],false) != 0)
		{
			strcopy(error,"Las dos contraseñas no coincidían. Elige uno de nuevo.");
			continue;
		}

		Account_SubmitRegister(playerid,password);
		return;
	}
}

AccountGui_ShowCooldown(playerid)
{
	yield 1;

	new epoch = Gui_BeginFlow(playerid), wait = Account_GetQuizWait(playerid), text[256], summary[144], waitText[24];

	if (wait == ACCOUNT_QUIZ_BANNED)
	{
		Account_WriteAuthLog(playerid,"quiz_banned_return");
		format(text,sizeof(text),"Fallaste la prueba de juego de rol %d veces dentro de %d horas. Estás excluido del servidor hasta que el staff lo levante.~n~~n~Para apelar, pregunta en nuestro Discord en ~y~%s~w~.",ACCOUNT_QUIZ_CAP_FAILS,ACCOUNT_QUIZ_CAP_HOURS,ACCOUNT_QUIZ_APPEAL);
		format(summary,sizeof(summary),"Estás vetado por reprobar el cuestionario de juego de rol %d veces. Para apelar, pregunte en nuestro Discord en %s.",ACCOUNT_QUIZ_CAP_FAILS,ACCOUNT_QUIZ_APPEAL);
		await AccountGui_Message(playerid,ACCOUNT_GUI_BANNED_TITLE,text,GUI_BUTTON_LEAVE,KIT_COLOUR_BAD);
	}
	else
	{
		Account_WriteAuthLog(playerid,"quiz_cooldown");
		Account_QuizDescribeWait(wait,waitText);
		format(text,sizeof(text),"No pasaste la prueba de juego de roles hace un rato.~n~~n~Puedes volver a intentarlo en ~y~%s~w~.",waitText);
		format(summary,sizeof(summary),"Puedes volver a intentar el cuestionario de juego de roles en %s.",waitText);
		await AccountGui_Message(playerid,ACCOUNT_GUI_WAIT_TITLE,text,GUI_BUTTON_LEAVE,KIT_COLOUR_TEXT);
	}

	if (!AccountGui_IsCurrent(playerid,epoch))
	{
		return;
	}

	Kit_Close(playerid);
	MessageSplit_SendClientMessage(playerid,ACCOUNT_GUI_SUMMARY_COLOUR,summary);
	Account_KickDelayed(playerid);
}

AccountGui_StartQuiz(playerid)
{
	yield 1;

	new epoch = Gui_BeginFlow(playerid), text[384], summary[160], waitText[24];
	Account_QuizDraw(playerid);
	format(text,sizeof(text),"Antes de jugar, responde ~y~preguntas %d~w~ sobre el juego de rol en Medieval rol. Cada uno tiene una respuesta correcta. Obtenga al menos ~y~%d~w~ correctamente y su cuenta estará creada.~n~~n~Si no aprueba, puede volver a intentarlo después de ~y~%d minutos~w~. Si falla %d varias veces dentro de las horas %d, se le prohibirá el acceso al servidor.",ACCOUNT_QUIZ_DRAW,ACCOUNT_QUIZ_PASS,ACCOUNT_QUIZ_COOLDOWN_MIN,ACCOUNT_QUIZ_CAP_FAILS,ACCOUNT_QUIZ_CAP_HOURS);

	for (;;)
	{
		new pick = await AccountGui_Message(playerid,ACCOUNT_GUI_QUIZ_TITLE,text,"Empezar",KIT_COLOUR_ACCENT);

		if (!AccountGui_IsCurrent(playerid,epoch))
		{
			return;
		}

		if (pick != KIT_BACK)
		{
			break;
		}

		if (AccountGui_AskLeave(playerid,epoch))
		{
			return;
		}
	}

	for (new index = 0;index < ACCOUNT_QUIZ_DRAW;index++)
	{
		for (;;)
		{
			new pick = await AccountGui_Question(playerid,index);

			if (!AccountGui_IsCurrent(playerid,epoch))
			{
				return;
			}

			if (pick == KIT_BACK)
			{
				if (AccountGui_AskLeave(playerid,epoch))
				{
					return;
				}

				continue;
			}

			if (Account_QuizSetAnswer(playerid,index,pick))
			{
				break;
			}
		}
	}

	new score = Account_QuizScore(playerid);

	if (score >= ACCOUNT_QUIZ_PASS)
	{
		new bool:isSaved = Account_RecordQuizPass(playerid,score);

		if (!AccountGui_IsCurrent(playerid,epoch))
		{
			return;
		}

		if (!isSaved)
		{
			Kit_Close(playerid);
			Gui_Notify(playerid,"El escriba dejó caer su pluma. Su cuenta no fue creada, vuelva a conectarse e inténtelo nuevamente.");
			Account_KickDelayed(playerid);
			return;
		}

		format(text,sizeof(text),"Tienes ~y~%d de %d~w~ correcto.~n~~n~Tu cuenta está lista. A continuación, creas tu personaje.",score,ACCOUNT_QUIZ_DRAW);
		await AccountGui_Message(playerid,ACCOUNT_GUI_PASS_TITLE,text,GUI_BUTTON_CONTINUE,KIT_COLOUR_GOOD);

		if (!AccountGui_IsCurrent(playerid,epoch))
		{
			return;
		}

		Kit_Close(playerid);
		Account_FinishQuiz(playerid);
		return;
	}

	new wait = Account_RecordQuizFail(playerid,score);

	if (!AccountGui_IsCurrent(playerid,epoch))
	{
		return;
	}

	if (wait == ACCOUNT_QUIZ_BANNED)
	{
		format(text,sizeof(text),"Tienes ~y~%d de %d~w~ correcto. Necesitas %d para aprobar.~n~~n~Reprobaste la prueba de juego de rol %d varias veces en %d horas. Estás excluido del servidor hasta que el staff lo levante.~n~~n~Para apelar, pregunta en nuestro Discord en ~y~%s~w~.",score,ACCOUNT_QUIZ_DRAW,ACCOUNT_QUIZ_PASS,ACCOUNT_QUIZ_CAP_FAILS,ACCOUNT_QUIZ_CAP_HOURS,ACCOUNT_QUIZ_APPEAL);
		format(summary,sizeof(summary),"Estás vetado por reprobar el cuestionario de juego de rol %d veces. Para apelar, pregunte en nuestro Discord en %s.",ACCOUNT_QUIZ_CAP_FAILS,ACCOUNT_QUIZ_APPEAL);
		await AccountGui_Message(playerid,ACCOUNT_GUI_BANNED_TITLE,text,GUI_BUTTON_LEAVE,KIT_COLOUR_BAD);
	}
	else
	{
		Account_QuizDescribeWait(wait,waitText);
		format(text,sizeof(text),"Tienes ~y~%d de %d~w~ correcto. Necesitas %d para aprobar.~n~~n~Puedes volver a intentarlo en ~y~%s~w~.",score,ACCOUNT_QUIZ_DRAW,ACCOUNT_QUIZ_PASS,waitText);
		format(summary,sizeof(summary),"No pasaste el examen de juego de roles. Puede intentarlo nuevamente en %s.",waitText);
		await AccountGui_Message(playerid,ACCOUNT_GUI_FAIL_TITLE,text,GUI_BUTTON_LEAVE,KIT_COLOUR_TEXT);
	}

	if (!AccountGui_IsCurrent(playerid,epoch))
	{
		return;
	}

	Kit_Close(playerid);
	MessageSplit_SendClientMessage(playerid,ACCOUNT_GUI_SUMMARY_COLOUR,summary);
	Account_KickDelayed(playerid);
}
