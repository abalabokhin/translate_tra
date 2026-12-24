// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMYCELD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMYCELD~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #41023 /* ~(Миконид наклоняется вперед и угрожающе раздувается.)~ */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #41024 /* ~Прости, я не понимаю. Ты понимаешь меня?~ */ EXTERN ~BDJAHEIJ~ 37
  IF ~  IsValidForPartyDialogue("MKHIIN")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #41024 /* ~Прости, я не понимаю. Ты понимаешь меня?~ */ EXTERN ~BDMKHIIJ~ 77
  IF ~  CheckStatGT(Player1,10,INT)
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #41024 /* ~Прости, я не понимаю. Ты понимаешь меня?~ */ GOTO 9
  IF ~  !CheckStatGT(Player1,10,INT)
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #41024 /* ~Прости, я не понимаю. Ты понимаешь меня?~ */ GOTO 8
  IF ~  OR(2)
Class(Player1,DRUID_ALL)
Class(Player1,SHAMAN)
~ THEN REPLY #56413 /* ~Что ты говоришь? Я попал на кладбище миконидов?~ */ GOTO 7
  IF ~  CheckStatGT(Player1,10,INT)
~ THEN REPLY #41025 /* ~И тебе того же самого.~ */ GOTO 9
  IF ~  !CheckStatGT(Player1,10,INT)
~ THEN REPLY #41025 /* ~И тебе того же самого.~ */ GOTO 8
  IF ~  CheckStatGT(Player1,10,INT)
~ THEN REPLY #41026 /* ~Ты угрожаешь мне? Учти, я смогу защитить себя.~ */ GOTO 9
  IF ~  !CheckStatGT(Player1,10,INT)
~ THEN REPLY #41026 /* ~Ты угрожаешь мне? Учти, я смогу защитить себя.~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #56415 /* ~(Миконид раскачивается взад-вперёд, словно оглядываясь вокруг. И печально вянет.)~ */
  IF ~~ THEN REPLY #56416 /* ~Это кладбище? Пожалуйста, прости нас, старший. Мы не знали.~ */ GOTO 3
  IF ~~ THEN REPLY #56417 /* ~Они сваливают своих мертвецов в старые руины? Это ужасный способ погребения. Тем не менее, скажи ему, что мы извиняемся за то, что потревожили покой его предков.~ */ GOTO 3
  IF ~~ THEN REPLY #56418 /* ~Мы идём по мёртвым грибам. Это имеет значение?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #56425 /* ~(Миконид раздувается в гневе.)~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 38
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1
  SAY #56421 /* ~(Миконид раздувается в гневе.)~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 39
END

IF ~~ THEN BEGIN 4 // from:
  SAY #56415 /* ~(Миконид раскачивается взад-вперёд, словно оглядываясь вокруг. И печально вянет.)~ */
  IF ~~ THEN REPLY #56416 /* ~Это кладбище? Пожалуйста, прости нас, старший. Мы не знали.~ */ GOTO 5
  IF ~~ THEN REPLY #56417 /* ~Они сваливают своих мертвецов в старые руины? Это ужасный способ погребения. Тем не менее, скажи ему, что мы извиняемся за то, что потревожили покой его предков.~ */ GOTO 5
  IF ~~ THEN REPLY #56424 /* ~Мы идём по мёртвым и разлагающимся грибам. И что из этого?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #56425 /* ~(Миконид раздувается в гневе.)~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 78
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #56425 /* ~(Миконид раздувается в гневе.)~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 79
END

IF ~~ THEN BEGIN 7 // from: 0.4
  SAY #56419 /* ~(Миконид угрожающе раскачивается.)~ */
  IF ~~ THEN REPLY #56428 /* ~Пожалуйста, прости меня, старший. Я бы не стал беспокоить твоих предков, если бы знал, что они тут разлагаются.~ */ GOTO 11
  IF ~~ THEN REPLY #56429 /* ~Извини, что я топтал твоих предков. Не мешало бы указатель повесить, или что-то типа того. Знаешь, просто подумай об этом на будущее.~ */ GOTO 11
  IF ~~ THEN REPLY #56430 /* ~Я хожу там, где хочу. Теперь хоть стой, виляй, или разлагайся - что бы ты ни делал - в сторону.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 0.3 0.6 0.8
  SAY #41027 /* ~(Миконид наклоняется вперед и раздувает вокруг себя споры.)~ */
  IF ~~ THEN REPLY #41028 /* ~Мне бы хотелось понять тебя, но не получается. Прости.~ */ GOTO 11
  IF ~~ THEN REPLY #41029 /* ~Надеюсь, что «маргл» это лестное слово на языке спор.~ */ GOTO 11
  IF ~~ THEN REPLY #41030 /* ~Ты начинаешь раздражать меня, чудовище.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 0.2 0.5 0.7
  SAY #41031 /* ~(Миконид наклоняется вперед и раздувает вокруг себя споры.)~ */
  IF ~~ THEN REPLY #41032 /* ~Я по-прежнему не понимаю тебя. Эти тела, они разозлили тебя?~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #41033 /* ~Возможно, я не умею говорить на языке растений, но узнаю злость.~ */ EXTERN ~BDEDWINJ~ 65
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #41033 /* ~Возможно, я не умею говорить на языке растений, но узнаю злость.~ */ GOTO 10
  IF ~~ THEN REPLY #41034 /* ~Каким злым ты бы не был, я буду злее, если ты не отступишь.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.2 9.3
  SAY #41035 /* ~(Миконид раскачивается назад и вперед, словно осматривается. Он склоняется в траурной манере.)~ */
  IF ~~ THEN REPLY #41036 /* ~Это кладбище? Я извиняюсь. Ты понимаешь мои извинения?~ */ GOTO 11
  IF ~~ THEN REPLY #41037 /* ~Вы сбрасываете умерших в старые руины? Это ужасный обычай захоронения. Извини за насмешку над твоими предками.~ */ GOTO 11
  IF ~~ THEN REPLY #41038 /* ~Я хожу там, где пожелаю. А теперь прочь с моей дороги.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 7.0 7.1 7.2 8.0 8.1 8.2 10.0 10.1 10.2
  SAY #41039 /* ~(Миконид нападает.)~ */
  IF ~~ THEN DO ~AddexperienceParty(6000)
Shout(89)
Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 70
END

IF ~~ THEN BEGIN 12 // from:
  SAY #62136 /* ~(Миконид атакует.)~ */
  IF ~~ THEN DO ~AddexperienceParty(6000)
Shout(89)
Enemy()
~ EXTERN ~BDGLINTJ~ 71
END
