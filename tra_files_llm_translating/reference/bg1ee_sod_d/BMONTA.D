// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BMONTA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BMONTA~

IF ~~ THEN BEGIN 0 // from:
  SAY #14470 /* ~*вздыхает* Этого бесноватого волшебника снова «заклинает».~ [MONTR27] */
  IF ~~ THEN EXTERN ~BXZAR~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14471 /* ~«Таланты» вроде моих есть у многих, но все они дураки.~ [MONTR28] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14472 /* ~Ты хочешь, чтобы все запомнили эту дурацкую фразу как твои последние слова?~ [MONTR29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14473 /* ~Не стоит меня недооценивать! Ты не представляешь сколь велико мое предназначение!~ [MONTR30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14474 /* ~Я терпел твою компанию сколько мог! Раньше меня только Арфисты так доставали!~ [MONTR31] */
  IF ~~ THEN DO ~SetGlobal("Xzarfight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14581 /* ~Не стоит меня недооценивать! Ты не представляешь сколь велико мое предназначение!~ [MONTR30] */
  IF ~~ THEN EXTERN ~BKHALI~ 11
END
