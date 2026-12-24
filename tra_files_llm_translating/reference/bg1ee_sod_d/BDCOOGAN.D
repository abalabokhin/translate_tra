// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCOOGAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCOOGAN~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #70086 /* ~Здорово, друг. Запомни мои слова - пауки там сидят по всем углам. Маленькие, большие, очень большие. Если ты ценишь свою жизнь, не ходи в пещеры, особенно если можешь обойти их.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #70087 /* ~Пусть Тимора благоволит тебе. Прощай.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
