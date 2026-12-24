// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SIMMEON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SIMMEON~

IF ~  Exists("DORN")
~ THEN BEGIN 0 // from:
  SAY #28573 /* ~Я знал, Дорн, что этот день настанет. Благодарю, что перебил остальных, прежде чем добраться до меня, тем самым дав мне время. Ты увидишь, что я неплохо подготовился к твоей мести.~ [DN63] */
  IF ~~ THEN EXTERN ~DORNJ~ 22
END

IF ~~ THEN BEGIN 1 // from:
  SAY #28574 /* ~Ни в коем случае. В отличие от других, только мне было известно, что противостоять придется черному стражу. Провидцы стоили мне огромных денег, но они показали путь, каким ты получил свою силу. И я тоже последовал этому пути.~ [DN65] */
  IF ~~ THEN EXTERN ~DORNJ~ 23
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28575 /* ~Возможно, Дорн. Но твой демон лишь один из многих, и у меня тоже есть свой покровитель.~ [DN67] */
  IF ~~ THEN DO ~StartCutScene("CUTDN3B")
~ EXIT
END
