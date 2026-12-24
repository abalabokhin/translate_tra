// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TEST2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TEST2~

IF ~  HPGT(Myself,25)
~ THEN BEGIN 0 // from:
  SAY #8848 /* ~У меня более 25 пунктов здоровья.~ */
  IF ~~ THEN REPLY #8845 /* ~Это правда.~ */ GOTO 1
  IF ~~ THEN REPLY #8846 /* ~Это неправда.~ */ GOTO 2
  IF ~  HPGT(Myself,127)
~ THEN REPLY #8847 /* ~Глорф~ */ EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from: 0.0
  SAY #8849 /* ~Ты говоришь правду.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from: 0.1
  SAY #8850 /* ~Ты законченный обманщик!~ */
  IF ~~ THEN DO ~Attack(NearestEnemyOf(Myself))
~ EXIT
END
