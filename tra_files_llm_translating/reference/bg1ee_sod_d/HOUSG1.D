// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HOUSG1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HOUSG1~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8116 /* ~Я бы посоветовал тебе вести себя как можно лучше, пока находишься в этом доме. Я буду следить за тобой ОЧЕНЬ внимательно.~ */
  IF ~~ THEN EXTERN ~HOUSG2~ 0
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8117 /* ~Тебе лучше бы следить здесь за каждым своим шагом, незнаком<MALEFEMALE>. Одно слово господина Травенхерста и тебя выпотрошат, как форель.~ */
  IF ~~ THEN EXTERN ~HOUSG2~ 1
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #8118 /* ~Стоять, мразь! Один неверный шаг, пока ты здесь, и станешь решетом!~ */
  IF ~~ THEN EXTERN ~HOUSG2~ 2
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8125 /* ~Я тут весь день стою и почти ничего не знаю. Есть бандиты, есть нехватка железа, но об этом и так всем известно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9252 /* ~Тебе здесь не место! Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END
