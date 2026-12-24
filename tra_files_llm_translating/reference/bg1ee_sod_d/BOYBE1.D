// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BOYBE1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BOYBE1~

IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8189 /* ~МА-А-АМ! В доме кто-то есть! О-о, ты получишь, если сейчас же не уйдешь. Папа вернется домой и задаст тебе такую трепку.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 1 // from:
  SAY #8190 /* ~Ты специально так глупо выглядишь, или с тобой произошел какой-то ужасный несчастный случай?~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8191 /* ~Давай сыграем в прятки.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8947 /* ~Отстань от меня! Ты злюка!~ */
  IF ~~ THEN EXIT
END
