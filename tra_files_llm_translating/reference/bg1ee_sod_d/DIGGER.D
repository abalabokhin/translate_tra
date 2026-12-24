// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DIGGER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DIGGER~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 13 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
Global("DiggersPossessed","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #8627 /* ~Тс-с-с... эй. Я бы на твоем месте убрался отсюда, как только смог, <GIRLBOY>. Босс, конечно, хороший и всё такое, но он понятия не имеет, что тут происходит. Говорю тебе, здесь даже воздух пропитан злой магией.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 13 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
Global("DiggersPossessed","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #8628 /* ~Мне нигде не платили за махание лопатой лучше, чем здесь, но сегодня я ухожу отсюда. В этом месте мне сняться настолько ужасные кошмары, что я совсем перестал спать по ночам.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 13 even though they appear after this state */
~  NumberOfTimesTalkedTo(2)
Global("DiggersPossessed","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #8629 /* ~Прошлой ночью пропал Астор. Чарльстон думает, что это дело рук бандитов, но говорю тебе, он просто сошел с ума. Умчался так, будто демоны всех Девяти Кругов Ада вселились в него.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 13 even though they appear after this state */
~  NumberOfTimesTalkedTo(3)
Global("DiggersPossessed","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #8630 /* ~Моя бабка рассказывала множество странных историй про места вроде этого. Здесь когда-то жили те, кто поклонялся ДРЕВНИМ богам. Они были берсерками. Убили всех... а потом и самих себя.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 13 even though they appear after this state */
~  NumberOfTimesTalkedTo(4)
Global("DiggersPossessed","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #8631 /* ~Чарльстон Ниб — достойный ученый. Галлор тоже, но мне он не нравится. Слишком любит считать деньги, на мой взгляд.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8632 /* ~Я знал, что наши раскопки прокляты! Это просто кошмар!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8633 /* ~Эй, босс, мне что-то не по себе. Сколько лет воздуху в этом месте?~ */
  IF ~~ THEN EXTERN ~CUTCHAR~ 0
END

IF ~~ THEN BEGIN 7 // from:
  SAY #8634 /* ~Так... так холодно здесь... Я чувствую себя... странно.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #8635 /* ~Я слышу... я слышу голос... у себя в голове...~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #8636 /* ~Я слышу глухой голос, но это всего лишь какое-то бормотание! Говори! Говори и направь мои руки! РА-А-АГХ!~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #8637 /* ~Ты... я вижу, кто ты! Твоя смерть придаст мне сил! Твоя кровь заглушит голос! КРОВЬ ВСЕХ УСПОКОИТ!~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #8638 /* ~КОЗАХ А ПЛЕТ 'ДАР КАСС ТОГЛАХ! КОЗАХ!~ */
  IF ~~ THEN DO ~ActionOverride("Charleston",SetDialogue("charle"))
EndCutSceneMode()
SetGlobal("DiggersPossessed","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #8639 /* ~К' АЛ ТЕ-ПАХ КОЗАХ! ШЕ КАЛ КОЗАХ!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
Global("DiggersPossessed","GLOBAL",0)
~ THEN BEGIN 13 // from:
  SAY #8974 /* ~Мы роем для этого сумасшедшего старика, но даже понятия не имеем, что мы должны найти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #8975 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
