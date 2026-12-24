// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MCOOK4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MCOOK4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #8242 /* ~Вон, вон, ВОН! Сегодня я не собираюсь раздавать объедки всяким тупицам, которые тут околачиваются! Мне нужно готовить для ГЕРЦОГА, так что если попытаешься помешать мне, заниматься своим делом, я надену горшок тебе на голову!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #8243 /* ~Хотя я и застрял на этой самой кухне, это еще не значит, что до меня слухи не доходят. Насколько я слышал, Саревок, без сомнения, станет следующим Великим Герцогом.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9184 /* ~Вон! И никогда больше не омрачай мой порог своим присутствием!~ */
  IF ~~ THEN EXIT
END
