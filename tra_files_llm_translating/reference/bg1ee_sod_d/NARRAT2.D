// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NARRAT2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NARRAT2~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20691 /* ~погибает! Сражение выиграно!~ */
  IF ~~ THEN GOTO 2
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #1604 /* ~погибает! Его последователи разбегаются!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #20702 /* ~Финальное сохранение создано. Из этого сохранения можно импортировать главного персонажа для игры во вторую часть расширенного издания Врат Балдура.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
AddexperienceParty(15000)
Kill("Sarevok")
EndCutSceneMode()
~ EXIT
END
