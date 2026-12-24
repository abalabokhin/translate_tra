// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ALORAJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ALORAJ~

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16626 /* ~Если ты этого хочешь, хорошо, я уйду! *шмыгает носом*~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #16627 /* ~Я не хочу уходить, но если ты настаиваешь на этом, я просто поброжу где-нибудь здесь, пока ты не одумаешься и не вернешься за мной.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("AloraP")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #16628 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #30381 /* ~Что? Ты же не имеешь в виду всё ту же милую, невинную, мелкую, смышленую, в общем, меня, да?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 93
END

IF ~~ THEN BEGIN 4 // from:
  SAY #30528 /* ~Что, я? Я никогда не говорила ни слова про...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 144
END

IF ~~ THEN BEGIN 5 // from:
  SAY #30381 /* ~Что? Ты же не имеешь в виду всё ту же милую, невинную, мелкую, смышленую, в общем, меня, да?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 184
END

IF ~~ THEN BEGIN 6 // from:
  SAY #30528 /* ~Что, я? Я никогда не говорила ни слова про...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 235
END
