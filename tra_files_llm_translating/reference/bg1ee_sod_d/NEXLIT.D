// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NEXLIT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NEXLIT~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17169 /* ~Ты чудовище! Ты убивать нас, хотя мы ничего тебе не сделать. Вот, Урса убить тебя. Урса защитить нас, потому что Урса добрый.~ */
  IF ~~ THEN DO ~CreateCreature("URSA",[3557.2061],S)
ActionOverride("Ursa",Attack("Nexlit"))
Enemy()
~ EXIT
END
