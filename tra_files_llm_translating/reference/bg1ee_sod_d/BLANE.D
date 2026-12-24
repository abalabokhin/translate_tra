// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BLANE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BLANE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20602 /* ~Привет.~ */
  IF ~~ THEN REPLY #20603 /* ~И кто же ты?~ */ GOTO 1
  IF ~~ THEN REPLY #20604 /* ~Прочь с дороги.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1661 /* ~Не важно. Иди и поговори с Келддатом, если у тебя есть какие-то дела к храму. Я всего лишь мою полы. Трудные нынче времена.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1663 /* ~И ты еще мне это говоришь, пустомеля. Встреться лучше с Келддатом, если у тебя есть какие-то дела к храму. И убирайся с моего чистого пола.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 3 // from:
  SAY #1664 /* ~Убирайся с моего пола. Ничто не должно испачкать мой прекрасный чистый пол.~ */
  IF ~~ THEN EXIT
END
