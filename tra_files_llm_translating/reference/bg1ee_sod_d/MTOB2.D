// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOB2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOB2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7503 /* ~Привет, <GIRLBOY>. Итак, что привело тебя в таверну «Тусклый фонарь»? Хочешь поиграть или девок помацать?~ */
  IF ~~ THEN REPLY #7508 /* ~Я здесь, чтобы попытать удачу в игорном зале. Надеюсь, Тимора мне улыбнется.~ */ GOTO 1
  IF ~~ THEN REPLY #7509 /* ~Мне довелось много слышать о том, что тут происходит, и думаю, мне нужно взглянуть на всё своими глазами.~ */ GOTO 2
  IF ~~ THEN REPLY #7510 /* ~Тебя это не касается.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7504 /* ~Ха-ха. Сегодня Тимора не слишком-то добра ко мне, будем надеяться, к тебе она отнесется получше.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7505 /* ~Тут просто шикарные девочки. Есть одна брюнеточка по имени Тила, готов поклясться, что она богиня любви. Очень жаль, что сейчас ее нет в городе, мне действительно ее не хватает.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7506 /* ~Нечего так задираться.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 5 even though they appear after this state */
~  !StateCheck(Myself,STATE_CHARMED)
CheckStatGT(Myself,0,GOLD)
~ THEN BEGIN 4 // from:
  SAY #7507 /* ~Надеюсь, время, проведенное тобой здесь, было незабываемо. Я просто уверен.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
CheckStatGT(Myself,0,GOLD)
~ THEN BEGIN 5 // from:
  SAY #7511 /* ~В последнее время мне не слишком везет в игре, так что я дам тебе один золотой, а ты поиграешь. Надеюсь, удача Тиморы будет с тобой.~ */
  IF ~~ THEN DO ~GivePartyGold(1)
~ EXIT
END

IF WEIGHT #3 ~  True()
~ THEN BEGIN 6 // from:
  SAY #9180 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
