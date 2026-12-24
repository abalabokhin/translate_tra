// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDALALAI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDALALAI~

IF ~  NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 0 // from:
  SAY #44900 /* ~КТО СМЕЕТ ПРИЗЫВАТЬ АЛ-АЛАЙ, ПЕРВУОЙ ЯРОСТИ БЕЛОЙ КУЗНИЦЫ?~ */
  IF ~~ THEN REPLY #44901 /* ~Я <CHARNAME>. Я просто хочу поговорить с тобой.~ */ GOTO 1
  IF ~~ THEN REPLY #44902 /* ~Не стоит так кричать, друг.~ */ GOTO 1
  IF ~~ THEN REPLY #44903 /* ~Я смею. Повинуйся мне или я уничтожу тебя.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #44904 /* ~НЕВЕЖЕСТВЕННЫЙ ГЛУПЕЦ. ТЫ ВЫЗВАЛ ПЕРВУЮ ЯРОСТЬ БЕЛОЙ КУЗНИЦЫ. ТЕПЕРЬ ТЫ БУДЕШЬ ГОРЕТЬ.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
