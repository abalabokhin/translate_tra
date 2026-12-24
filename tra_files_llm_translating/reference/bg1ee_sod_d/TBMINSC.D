// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TBMINSC.DLG
// source   : data/Tutorial.Bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TBMINSC~

IF ~~ THEN BEGIN 0 // from:
  SAY #30137 /* ~С Минском и Бу! Ты ЗАБЫЛА про Бу!~ [TTMINS91] */
  IF ~~ THEN EXTERN ~TTJAHEIR~ 2
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #30138 /* ~Бу может много чего рассказать о приключениях. Он очень мудрый хомяк.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",3)
JoinParty()
~ EXIT
END
