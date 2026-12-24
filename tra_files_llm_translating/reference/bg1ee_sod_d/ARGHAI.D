// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ARGHAI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ARGHAI~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18301 /* ~Твое железо или твоя жизнь. Нет, твое железо и твоя жизнь. Да, вот так лучше.~ */
  IF ~~ THEN REPLY #18305 /* ~Зачем тебе нужно мое железо?~ */ GOTO 1
  IF ~~ THEN REPLY #18307 /* ~Ты ведь на самом деле не собираешься убивать меня, правда?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18309 /* ~Наше негодно! Крошиться, как кости эльфов, и выставлять наш клан на посмешище! Ха-ха, отличная шутка... Мы убить тебя быстро, без боли. И забрать железо.~ */
  IF ~~ THEN DO ~CreateCreature("OGREHA",[1351.1078],S)
CreateCreature("OGREHA",[1351.1078],S)
CreateCreature("OGREHA",[1351.1078],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18312 /* ~Да, мы убить тебя. Может быть, съесть тебя позже, когда переплавить железо.~ */
  IF ~~ THEN DO ~CreateCreature("OGREHA",[1351.1078],S)
CreateCreature("OGREHA",[1351.1078],S)
CreateCreature("OGREHA",[1351.1078],S)
Enemy()
~ EXIT
END
