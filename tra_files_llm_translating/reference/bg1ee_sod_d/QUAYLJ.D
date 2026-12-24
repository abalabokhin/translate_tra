// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : QUAYLJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~QUAYLJ~

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16640 /* ~Хм! Мое благополучие от тебя никак не зависит, и не могу сказать, что буду скучать по твоей орочьей морде и тролльему дыханию по утрам! Наконец-то я избавлюсь от тупого отребья!~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #16641 /* ~Пожалуйста, не оставляй меня здесь! Ты слышишь стервятников? А я их слышу.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("QuaylP")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #30399 /* ~Только обладая моим уровнем интеллекта, можно понять, как избежать раздоров в группе.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 102
END

IF ~~ THEN BEGIN 3 // from:
  SAY #30546 /* ~Ну, я был не единственным. Никто не любит вонючих...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 153
END

IF ~~ THEN BEGIN 4 // from:
  SAY #30399 /* ~Только обладая моим уровнем интеллекта, можно понять, как избежать раздоров в группе.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 193
END

IF ~~ THEN BEGIN 5 // from:
  SAY #30546 /* ~Ну, я был не единственным. Никто не любит вонючих...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 244
END
