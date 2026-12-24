// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JACIL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JACIL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20657 /* ~Это собственность Лиги Торговцев, а я стражник. Дверь закрыта не случайно. Ты взламываешь замок, значит, нарушаешь закон. Я спущу на тебя своих мерцающих собачек, они хорошо покушают сегодня!~ */
  IF ~~ THEN DO ~CreateCreature("DOGBLINK",[429.535],S)
CreateCreature("DOGBLINK",[429.535],S)
CreateCreature("DOGBLINK",[429.535],S)
CreateCreature("DOGBLINK",[429.535],S)
CreateCreature("DOGBLINK",[429.535],S)
CreateCreature("DOGBLINK",[429.535],S)
CreateCreature("DOGBLINK",[429.535],S)
Enemy()
~ EXIT
END
