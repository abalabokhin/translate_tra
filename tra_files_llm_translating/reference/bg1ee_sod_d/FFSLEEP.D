// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FFSLEEP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FFSLEEP~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #10163 /* ~Вставай, оборван<MALEFEMALE>! Мы не терпим бродяжничество на улицах! Если хочешь отдохнуть, то в городе полно гостиниц с разумными ценами, в которых с радостью тебя примут.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #10164 /* ~Спать на улице запрещено! Если тебе нужен отдых, либо найди гостиницу, либо проваливай за пределы города!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #10169 /* ~Проваливай, бродяга! Найди гостиницу, как все нормальные граждане, или ночуй за пределами города!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #10170 /* ~Я не потерплю, чтобы всякие бродяги засирали улицы во время МОЕГО дежурства! Иди в гостиницу или ночуй за пределами города. В любом случае, проваливай!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
