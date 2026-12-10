// GTA:SA textdraws use their own character set, not Windows-1252.
// Convert Spanish text before sending it to a textdraw so accents,
// ñ and ¿¡ are rendered instead of being dropped by the client.

stock Ui_GtasaEncode(const src[], dest[], size = sizeof(dest))
{
	new i = 0, c;

	while (i < size - 1 && (c = src[i] & 0xFF) != EOS)
	{
		switch (c)
		{
			case 0x85: c = '.';          // ellipsis
			case 0x91, 0x92: c = '\'';   // curly single quotes
			case 0x93, 0x94: c = '"';    // curly double quotes
			case 0x96, 0x97: c = '-';    // en/em dash
			case 0x99: c = ' ';          // trademark
			case 0xA0: c = ' ';          // non-breaking space
			case 0xA1: c = 94;           // ¡
			case 0xA9: c = ' ';          // copyright
			case 0xAA: c = 'a';          // ª
			case 0xAD: c = ' ';          // soft hyphen
			case 0xAE: c = ' ';          // registered
			case 0xB0: c = 124;          // º
			case 0xB4: c = '\'';         // acute accent
			case 0xB7: c = '.';          // middle dot
			case 0xBA: c = 'o';          // ordinal
			case 0xBF: c = 175;          // ¿
			case 0xC0: c = 128;          // À
			case 0xC1: c = 129;          // Á
			case 0xC2: c = 130;          // Â
			case 0xC4: c = 131;          // Ä
			case 0xC6: c = 132;          // Æ
			case 0xC7: c = 133;          // Ç
			case 0xC8: c = 134;          // È
			case 0xC9: c = 135;          // É
			case 0xCA: c = 136;          // Ê
			case 0xCB: c = 137;          // Ë
			case 0xCC: c = 138;          // Ì
			case 0xCD: c = 139;          // Í
			case 0xCE: c = 140;          // Î
			case 0xCF: c = 141;          // Ï
			case 0xD0: c = 'D';          // Ð
			case 0xD1: c = 173;          // Ñ
			case 0xD2: c = 142;          // Ò
			case 0xD3: c = 143;          // Ó
			case 0xD4: c = 144;          // Ô
			case 0xD5: c = 144;          // Õ
			case 0xD6: c = 145;          // Ö
			case 0xD9: c = 146;          // Ù
			case 0xDA: c = 147;          // Ú
			case 0xDB: c = 148;          // Û
			case 0xDC: c = 149;          // Ü
			case 0xDF: c = 150;          // ß
			case 0xE0: c = 151;          // à
			case 0xE1: c = 152;          // á
			case 0xE2: c = 153;          // â
			case 0xE4: c = 154;          // ä
			case 0xE6: c = 155;          // æ
			case 0xE7: c = 156;          // ç
			case 0xE8: c = 157;          // è
			case 0xE9: c = 158;          // é
			case 0xEA: c = 159;          // ê
			case 0xEB: c = 160;          // ë
			case 0xEC: c = 161;          // ì
			case 0xED: c = 162;          // í
			case 0xEE: c = 163;          // î
			case 0xEF: c = 164;          // ï
			case 0xF2: c = 165;          // ò
			case 0xF3: c = 166;          // ó
			case 0xF4: c = 167;          // ô
			case 0xF5: c = 167;          // õ
			case 0xF6: c = 168;          // ö
			case 0xF9: c = 169;          // ù
			case 0xFA: c = 170;          // ú
			case 0xFB: c = 171;          // û
			case 0xFC: c = 172;          // ü
			case 0xF1: c = 174;          // ñ
		}

		dest[i++] = c;
	}

	dest[i] = EOS;
	return i;
}

stock Text:Ui_TextDrawCreate(Float:x, Float:y, const str[])
{
	new buf[1024];
	Ui_GtasaEncode(str, buf);
	return TextDrawCreate(x, y, buf);
}

stock bool:Ui_TextDrawSetString(Text:td, const str[])
{
	new buf[1024];
	Ui_GtasaEncode(str, buf);
	return TextDrawSetString(td, buf);
}

stock PlayerText:Ui_CreatePlayerTextDraw(playerid, Float:x, Float:y, const str[])
{
	new buf[1024];
	Ui_GtasaEncode(str, buf);
	return CreatePlayerTextDraw(playerid, x, y, buf);
}

stock bool:Ui_PlayerTextDrawSetString(playerid, PlayerText:td, const str[])
{
	new buf[1024];
	Ui_GtasaEncode(str, buf);
	return PlayerTextDrawSetString(playerid, td, buf);
}

#define TextDrawCreate Ui_TextDrawCreate
#define TextDrawSetString Ui_TextDrawSetString
#define CreatePlayerTextDraw Ui_CreatePlayerTextDraw
#define PlayerTextDrawSetString Ui_PlayerTextDrawSetString
