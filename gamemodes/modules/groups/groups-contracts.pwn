forward Task:Groups_SignContract(group,clientid,const terms[],pay);

#pragma warning push
#pragma warning disable 204
async Task:Groups_SignContract(group,clientid,const terms[],pay)
{
	new upfront = pay / 2;

	if (!Groups_IsValid(group) || pay <= 0 || (upfront > 0 && Economy_Pay(clientid,upfront,Groups_GetTreasury(group),"contrato") != PAY_OK))
	{
		wait_ticks(1);
		return async 0;
	}

	await mysql_aquery_s(g_Mysql,str_format("INSERT INTO contracts (group_id, client_character_id, terms, pay, upfront, state, created_at, settled_at) VALUES (%d, %d, '%e', %d, %d, %d, %d, 0)",Groups_GetId(group),Character_GetId(clientid),terms,pay,upfront,GROUP_CONTRACT_SIGNED,gettime()));
	new id = cache_insert_id();
	Groups_Log(group,Character_GetId(clientid),sprintf("contrato firmado %d por %d pf",id,pay));
	return async id;
}
#pragma warning pop

stock Groups_SetContractState(contractid,contractState)
{
	mysql_tquery_s(g_Mysql,str_format("UPDATE contracts SET state = %d, settled_at = %d WHERE id = %d",contractState,gettime(),contractid));
}

static Groups_OfferContract(playerid,group)
{
	new nearby[8], count = Groups_Nearby(playerid,nearby), clients[8], clientCount = 0;

	for (new i = 0;i < count;i++)
	{
		if (!Groups_IsMember(nearby[i],group))
		{
			clients[clientCount++] = nearby[i];
		}
	}

	if (clientCount == 0)
	{
		Gui_Notify(playerid,"Que el que te contrataría esté a tu lado.");
		return;
	}

	new clientid = Groups_PickNearby(playerid,"¿Quién te contrata?",clients,clientCount), terms[GROUPS_TERMS_LEN], payText[12];

	if (clientid == INVALID_PLAYER_ID || !Groups_AskText(playerid,"Los términos","Escribe los términos: qué hace la banda, dónde y hasta cuándo.",terms,sizeof(terms)) || strlen(terms) < 8)
	{
		return;
	}

	if (!Groups_AskText(playerid,"La paga","¿Cuántos pfennig en total? La mitad se paga al firmar.",payText,sizeof(payText)))
	{
		return;
	}

	new pay = strval(payText);

	if (pay < 2 || pay > 48000)
	{
		Gui_Notify(playerid,"Mencione un salario entre 2 pfennig y 200 florines.");
		return;
	}

	new name[GROUPS_NAME_LEN], money[24], half[24], text[256];
	Groups_GetName(group,name);
	Economy_Format(pay,money);
	Economy_Format(pay / 2,half);
	format(text,sizeof(text),"%s ofrece un contrato: %s~n~~n~Paga %s, %s ahora.",name,terms,money,half);

	if (!IsPlayerConnected(clientid) || !Groups_AskConsent(clientid,"Un contrato",text,"Firmar","Rechazar"))
	{
		Gui_Notify(playerid,"No firman.");
		return;
	}

	new id = await Groups_SignContract(group,clientid,terms,pay);

	if (id > 0)
	{
		Gui_Notify(playerid,sprintf("El contrato está firmado y %s está en la tesorería.",half));
		Gui_Notify(clientid,"Firmas y pagas la primera mitad.");
	}
	else
	{
		Gui_Notify(playerid,"No pueden pagar la primera mitad.");
	}
}

static Groups_SettleContract(playerid,group,contractid,clientCharacter,pay,upfront)
{
	new clientid = Groups_PlayerByCharacter(clientCharacter);

	if (!Groups_IsBeside(playerid,clientid))
	{
		Gui_Notify(playerid,"El cliente debe estar a tu lado para llegar a un acuerdo.");
		return;
	}

	new rest = pay - upfront, money[24], text[160];
	Economy_Format(rest,money);
	format(text,sizeof(text),"La banda dice que el trabajo está hecho. ¿Pagar el resto, %s, según lo acordado? Si se niega, el asunto pasa al personal.",money);

	if (!Groups_AskConsent(clientid,"Resolver el contrato",text,"Pay","Rechazar"))
	{
		Groups_SetContractState(contractid,GROUP_CONTRACT_DISPUTED);
		Groups_Log(group,clientCharacter,sprintf("contrato en disputa %d",contractid));
		Gui_Notify(playerid,"Se niegan a pagar. El contrato está en disputa; el personal lo mirará.");
		return;
	}

	if (rest > 0 && Economy_Pay(clientid,rest,Groups_GetTreasury(group),"contrato") != PAY_OK)
	{
		Gui_Notify(playerid,"No pueden pagar el resto ahora.");
		return;
	}

	Groups_SetContractState(contractid,GROUP_CONTRACT_FULFILLED);
	Groups_Log(group,clientCharacter,sprintf("contrato resuelto %d",contractid));
	Gui_Notify(playerid,"El contrato está liquidado y pagado.");
}

static Groups_ReleaseContract(playerid,group,contractid,clientCharacter,upfront)
{
	new clientid = Groups_PlayerByCharacter(clientCharacter);

	if (upfront > 0 && !Groups_IsBeside(playerid,clientid))
	{
		Gui_Notify(playerid,"Para liberar a un cliente, devuélvale lo que pagó: debe estar a su lado.");
		return;
	}

	if (upfront > 0 && !Groups_PayOut(group,clientid,upfront,"contrato liberado"))
	{
		Gui_Notify(playerid,"El fisco no puede devolver lo pagado.");
		return;
	}

	Groups_SetContractState(contractid,GROUP_CONTRACT_CANCELLED);
	Groups_Log(group,clientCharacter,sprintf("contrato liberado %d",contractid));
	Gui_Notify(playerid,"El cliente queda liberado y reembolsado.");
}

stock Groups_OpenContracts(playerid,group)
{
	for (;;)
	{
		await mysql_aquery_s(g_Mysql,str_format("SELECT k.id, k.client_character_id, k.terms, k.pay, k.upfront, k.state, CONCAT(c.name, ' ', c.surname) AS client FROM contracts k LEFT JOIN characters c ON c.id = k.client_character_id WHERE k.group_id = %d ORDER BY (k.state = %d) DESC, k.id DESC LIMIT 6",Groups_GetId(group),GROUP_CONTRACT_SIGNED));

		if (!IsPlayerConnected(playerid))
		{
			return;
		}

		new rows = cache_num_rows(), ids[6], clients[6], pays[6], upfronts[6], states[6], labels[6][GROUPS_TERMS_LEN], names[6][44];

		for (new r = 0;r < rows && r < 6;r++)
		{
			cache_get_value_name_int(r,"id",ids[r]);
			cache_get_value_name_int(r,"client_character_id",clients[r]);
			cache_get_value_name(r,"terms",labels[r]);
			cache_get_value_name_int(r,"pay",pays[r]);
			cache_get_value_name_int(r,"upfront",upfronts[r]);
			cache_get_value_name_int(r,"state",states[r]);
			cache_get_value_name(r,"client",names[r]);
		}

		new epoch = Gui_BeginFlow(playerid), Float:x, Float:y, Float:width, lines = rows * 2 + 2;
		Kit_Begin(playerid,KIT_LAYER_SCREEN,"Contratos");
		Kit_OpenPanel(playerid,KIT_ANCHOR_CENTRE,GROUPS_PANEL_WIDTH + 80.0,float(lines) * KIT_ROW + 6.0 + KIT_ROW + 12.0,"Contratos",x,y,width);

		for (new r = 0;r < rows && r < 6;r++)
		{
			new money[24], line[96];
			Economy_Format(pays[r],money);
			format(line,sizeof(line),"%s, %s, %s",names[r],money,g_GroupContractStates[Util_ClampInt(states[r],0,GROUP_CONTRACT_STATES - 1)]);
			Kit_AddText(playerid,x,y + KIT_ROW * float(r * 2),labels[r],KIT_COLOUR_TEXT,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);

			if (states[r] == GROUP_CONTRACT_SIGNED)
			{
				Kit_AddText(playerid,x,y + KIT_ROW * float(r * 2 + 1),line,KIT_COLOUR_MUTED,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width * 0.5);
				Kit_AddButton(playerid,x + width * 0.52,y + KIT_ROW * float(r * 2 + 1),width * 0.23,"Liquidar",100 + r,KIT_COLOUR_GOOD);
				Kit_AddButton(playerid,x + width * 0.77,y + KIT_ROW * float(r * 2 + 1),width * 0.23,"Liberar",200 + r,KIT_COLOUR_BAD);
			}
			else
			{
				Kit_AddText(playerid,x,y + KIT_ROW * float(r * 2 + 1),line,KIT_COLOUR_MUTED,KIT_TEXT_ROW,TEXT_DRAW_FONT_1,false,width);
			}
		}

		Kit_AddChoice(playerid,x,y + KIT_ROW * float(rows * 2),width,"Ofrecer un contrato a alguien a tu lado",1,KIT_COLOUR_GOOD);
		Kit_AddButton(playerid,x + width / 2.0 - 40.0,y + float(lines) * KIT_ROW + 8.0,80.0,GUI_BUTTON_BACK,KIT_BACK);
		new pick = await Kit_Present(playerid);
		Kit_Close(playerid);

		if (!Gui_IsFlowCurrent(playerid,epoch) || pick == KIT_BACK || !Groups_HasPerm(playerid,group,GROUP_PERM_CONTRACTS))
		{
			return;
		}

		if (pick == 1)
		{
			Groups_OfferContract(playerid,group);
		}
		else if (pick >= 100 && pick < 100 + rows)
		{
			Groups_SettleContract(playerid,group,ids[pick - 100],clients[pick - 100],pays[pick - 100],upfronts[pick - 100]);
		}
		else if (pick >= 200 && pick < 200 + rows)
		{
			Groups_ReleaseContract(playerid,group,ids[pick - 200],clients[pick - 200],upfronts[pick - 200]);
		}
	}
}
