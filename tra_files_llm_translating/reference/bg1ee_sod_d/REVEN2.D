// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : REVEN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~REVEN2~

IF ~  PartyHasItem("DAGG03")
Global("TalkedToRevenant","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #8702 /* ~Верни его мне-е-е! ВЕРНИ!~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToRevenant","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~  PartyHasItem("DAGG03")
Global("TalkedToRevenant","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #8703 /* ~Без-з-з возражений... ВЕРНИ ЕГО МНЕ!~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToRevenant","GLOBAL",2)
~ EXIT
END

IF ~  !PartyHasItem("DAGG03")
~ THEN BEGIN 2 // from:
  SAY #8704 /* ~Вор поплатится ЖИЗНЬЮ! ВЕРНИ! ВЕРНИ кинжал!~ */
  IF ~~ THEN EXIT
END
