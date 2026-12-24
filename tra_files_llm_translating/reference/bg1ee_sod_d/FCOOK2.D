// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FCOOK2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FCOOK2~

IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 0 // from:
  SAY #920 /* ~Ты всего лишь зеленый юнец, да? Пришел сюда как следует нажраться, или может быть, ты — прекрасный кавалер, и хочешь трахнуть меня? Я ведь такая миленькая пышечка, не правда ли? Хе-хе-хе.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 1 // from:
  SAY #921 /* ~Ты, тупоголовое блядво, пытаешься незаметно прокрасться мимо меня, да? Сейчас я отлуплю тебя как следует!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6149 /* ~Ты мне очень нравишься. Мы могли бы устроить маленькую оргию прямо здесь на кухне.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8991 /* ~Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 4 // from:
  SAY #10674 /* ~А ты, стало быть, пьяница-бездельн<MANWOMAN>, да? Некогда мне болтать, так что вали отсюда.~ */
  IF ~~ THEN EXIT
END
