// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WARRID.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WARRID~

IF ~~ THEN BEGIN 0 // from:
  SAY #9261 /* ~Помоги! Мне нужна твоя помощь! Их слишком много!~ */
  IF ~~ THEN EXTERN ~VOICE~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9262 /* ~Мне так холодно... *стонет*... Я умираю. Пожалуйста... побудь со мной.~ */
  IF ~~ THEN EXTERN ~VOICE~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9263 /* ~Я не хочу умирать в одиночестве...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9264 /* ~Благодарю тебя...~ */
  IF ~~ THEN EXTERN ~VOICE~ 3
END
