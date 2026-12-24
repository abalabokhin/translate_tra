// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDARBING.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDARBING~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 11 even though they appear after this state */
~  Global("BD_SDD323","MYAREA",1)
~ THEN BEGIN 0 // from:
  SAY #41082 /* ~Арбинг сильнейший! Я валю деревья одной рукой. Я буду вождем!~ */
  IF ~~ THEN EXTERN ~BDCHESKI~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41088 /* ~Приятель вождя должен быть в трауре, Мурс. ТИХОМ трауре.~ */
  IF ~~ THEN EXTERN ~BDCHESKI~ 4
  IF ~  !See([PC])
~ THEN EXTERN ~BDCHESKI~ 13
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 82
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41093 /* ~Чески, ты идиот. Мы должны разбить новый лагерь подальше от этого освободительного похода.~ */
  IF ~~ THEN EXTERN ~BDCHESKI~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41097 /* ~Хоть раз ты говоришь, используя мозги, Чески. И скоро мы их увидим, когда я вскрою тебе череп!~ */
  IF ~~ THEN EXTERN ~BDCHESKI~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41110 /* ~Это не твой бой, чужезем<PRO_MALEFEMALE>. Уходи, пока мы не превратили тебя в месиво!~ */
  IF ~~ THEN REPLY #41113 /* ~Возможно это не касается лично меня, но раз вы враги освободительного похода, то мы на одной стороне.~ */ EXTERN ~BDMURS~ 11
  IF ~~ THEN REPLY #41114 /* ~Расскажите о себе, это не повредит. По крайне мере, пока вы не поубиваете друг друга.~ */ EXTERN ~BDMURS~ 11
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #41115 /* ~Ты действительно контролируешь ситуацию, Арбинг. Я вижу, ты станешь прекрасным вождем.~ */ EXTERN ~BDCHESKI~ 5
  IF ~~ THEN REPLY #42836 /* ~Ты среди тех, кто умрет сегодня!~ */ EXTERN ~BDMURS~ 8
  IF ~~ THEN REPLY #42837 /* ~Хорошо, я ухожу.~ */ EXTERN ~BDMURS~ 22
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41120 /* ~Это верно. Незнаком<PRO_MALEFEMALE> узнает настоящего вождя огра, когда увидит его.~ */
  IF ~~ THEN DO ~SetGlobal("BD_FlatteredArbinge","MYAREA",1)
~ EXTERN ~BDCHESKI~ 6
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41123 /* ~Незнаком<PRO_MALEFEMALE глуп<PRO_HIMHER>! Мы должны сразиться и определить, кто лучше.~ */
  IF ~~ THEN EXTERN ~BDMURS~ 10
END

IF ~~ THEN BEGIN 7 // from:
  SAY #60124 /* ~Это не твоя битва, <PRO_RACE>. Уходи, пока Арбинг не разорвал тебя в кровавые клочья!~ */
  IF ~~ THEN REPLY #41125 /* ~Что случилось с твоим приятелем?~ */ EXTERN ~BDCHESKI~ 8
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #41115 /* ~Ты действительно контролируешь ситуацию, Арбинг. Я вижу, ты станешь прекрасным вождем.~ */ DO ~SetGlobal("BD_FlatteredArbinge","MYAREA",1)
~ EXTERN ~BDMURS~ 18
  IF ~~ THEN REPLY #42838 /* ~Так или иначе, что это за место?~ */ EXTERN ~BDMURS~ 17
  IF ~~ THEN REPLY #41126 /* ~Значит, победитель в бою станет управлять лагерем?~ */ EXTERN ~BDMURS~ 18
END

IF ~~ THEN BEGIN 8 // from:
  SAY #41143 /* ~Видишь, Мурс плачет по Слагу! Она слабая! Слага нет. Арбинг теперь сильнейший. Арбинг — вождь!~ */
  IF ~~ THEN REPLY #41145 /* ~Ты сказал, что освободители захватили туннели?~ */ EXTERN ~BDMURS~ 16
  IF ~~ THEN REPLY #41146 /* ~Возможно, а возможно и нет. Позволь задать еще вопрос.~ */ EXTERN ~BDMURS~ 12
END

IF ~~ THEN BEGIN 9 // from:
  SAY #41212 /* ~ЧТО? Ни один <PRO_RACE> не побьет огра! ~ */
  IF ~~ THEN EXTERN ~BDCHESKI~ 11
END

IF ~~ THEN BEGIN 10 // from:
  SAY #42841 /* ~Беги, маленький <PRO_RACE>! Если останешься, может быть больно!~ */
  IF ~~ THEN EXTERN ~BDCHESKI~ 13
END

IF WEIGHT #0 ~  Global("BD_NewOgreChief","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #42866 /* ~Ха! Арбинг — вождь! Теперь ты уйдешь... или умрешь!~ */
  IF ~~ THEN EXIT
END
