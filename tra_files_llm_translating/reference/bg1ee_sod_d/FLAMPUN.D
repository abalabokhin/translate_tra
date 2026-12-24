// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMPUN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMPUN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17168 /* ~СТОЙ! Дальше ты НЕ ПРОЙДЕШЬ! Слава о твоих преступлениях опережает тебя, и ты получишь соответствующее наказание! Если хотя бы половина из услышанного мной — правда, ты заслуживаешь лишь немедленной смерти!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END
