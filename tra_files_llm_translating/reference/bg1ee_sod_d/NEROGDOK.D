// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NEROGDOK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NEROGDOK~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #28259 /* ~Какой идиот пустил тебя сюда? Эх, не важно. Если эти бесполезные охранники еще живы, я сам разберусь с ними после того, как расправлюсь с тобой!~ [NEP1] */
  IF ~~ THEN DO ~SetGlobal("NEROGDOK_MAGREB","GLOBAL",1)
SetGlobal("GOBLINS_HOSTILE","OH2010",1)
Shout(911)
Enemy()
~ EXIT
END
