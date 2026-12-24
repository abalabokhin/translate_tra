// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFFMERC.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFFMERC~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #65109 /* ~Эй, это <CHARNAME>! Я слышала о том, что ты сделал здесь - я рада, что ты на нашей стороне.~ */
  IF ~  IsValidForPartyDialogue("voghiln")
~ THEN REPLY #65110 /* ~Я не сделал ничего, чего бы не сделала ты, если бы у тебя была такая возможность.~ */ EXTERN ~BDVOGHIJ~ 20
  IF ~  !IsValidForPartyDialogue("voghiln")
~ THEN REPLY #65110 /* ~Я не сделал ничего, чего бы не сделала ты, если бы у тебя была такая возможность.~ */ GOTO 1
  IF ~~ THEN REPLY #65111 /* ~Что ты тут делаешь?~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("glint")
OR(2)
Global("bd_glint_romanceactive","global",1)
Global("bd_glint_romanceactive","global",2)
~ THEN REPLY #65112 /* ~Я тоже рад, что я на своей стороне.~ */ EXTERN ~BDGLINTJ~ 68
  IF ~  OR(3)
!IsValidForPartyDialogue("glint")
Global("bd_glint_romanceactive","global",0)
Global("bd_glint_romanceactive","global",3)
~ THEN REPLY #65112 /* ~Я тоже рад, что я на своей стороне.~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN REPLY #65113 /* ~Ты слишком много рассуждаешь, наёмница.~ */ EXTERN ~BDEDWINJ~ 73
  IF ~  !IsValidForPartyDialogue("edwin")
~ THEN REPLY #65113 /* ~Ты слишком много рассуждаешь, наёмница.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.4
  SAY #65117 /* ~Сначала Бриджфорт, затем Драконье Копьё. Сияющая Леди будет сожалеть о дне, когда услышала твоё имя. Но я не могу сейчас говорить.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.6
  SAY #65118 /* ~Простите, милорд. Я не хотела никого обидеть, поверьте.~ */
  IF ~~ THEN DO ~Face(NW)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.0
  SAY #65119 /* ~Я должна подготовить эти бочки к транспортировке в Драконье Копьё. Ненавижу грубость, но капрал Дункан с меня шкуру снимет, если увидит, что я тут болтаю с героем. Так что я просто пожелаю тебе хорошего дня.~ */
  IF ~~ THEN DO ~Face(NW)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 4 // from:
  SAY #65120 /* ~Мне некогда сейчас говорить, извини - мне надо подготовить эти бочки.~ */
  IF ~~ THEN DO ~Face(NW)
~ EXIT
END
