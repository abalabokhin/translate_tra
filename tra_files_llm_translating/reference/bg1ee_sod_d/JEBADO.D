// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JEBADO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JEBADO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 8 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1111 /* ~Мне жаль, но сегодня у нас нет рыбы. Может быть, в... более спокойные времена.~ */
  IF ~~ THEN DO ~ActionOverride("Sonner",SetNumTimesTalkedTo(1))
ActionOverride("Telman",SetNumTimesTalkedTo(1))
~ EXTERN ~SONNER~ 1
END

IF WEIGHT #2 /* Triggers after states #: 8 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #1112 /* ~Разве ты не видишь, что я не в духе? Уходи и оставь меня в покое.~ */
  IF ~~ THEN DO ~ActionOverride("Sonner",SetNumTimesTalkedTo(1))
ActionOverride("Telman",SetNumTimesTalkedTo(1))
~ EXTERN ~SONNER~ 2
END

IF WEIGHT #3 /* Triggers after states #: 8 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #1113 /* ~Больше ни шагу, <GIRLBOY>! Я не знаю тебя, так что нечего тут слоняться возле наших лодок с оружием наперевес!~ */
  IF ~~ THEN DO ~ActionOverride("Sonner",SetNumTimesTalkedTo(1))
ActionOverride("Telman",SetNumTimesTalkedTo(1))
~ EXTERN ~SONNER~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1114 /* ~Ах да, проблема. Прости мне мои дурные манеры, но мы бедные люди, не привыкшие к неприятностям, а сейчас настали тяжелые времена. Мы не можем даже спустить лодку на воду, ее тут же затопляют дожди.~ */
  IF ~~ THEN EXTERN ~TELMAN~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1115 /* ~Тьфу! Недоучка, а не искате<SONDAUGHTER> приключений!~ */
  IF ~~ THEN EXTERN ~SONNER~ 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #1116 /* ~Тельман, МЫ БЕДНЫ, БЕС ТЕБЯ ПОБЕРИ!~ */
  IF ~~ THEN EXTERN ~SONNER~ 12
END

IF ~~ THEN BEGIN 6 // from:
  SAY #1117 /* ~Эта сука жрица годами собирала с нас дань! Цена всё росла и росла, и теперь нельзя отплыть, не ублажив Амберли! Жрец Талоса во Вратах Балдура сказал...~ */
  IF ~~ THEN EXTERN ~SONNER~ 14
END

IF ~~ THEN BEGIN 7 // from:
  SAY #6278 /* ~Тьфу! Недоучка, а не искате<SONDAUGHTER> приключений!~ */
  IF ~~ THEN DO ~ActionOverride("Telman",EscapeArea())
ActionOverride("Sonner",EscapeArea())
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #6923 /* ~В последнее время юная жрица Амберли доставила мне и моим друзьям много проблем. Похоже, она очень хочет отомстить нам за убийство своей матери. Ну да, мы были вынуждены это сделать. Жрец Талоса пообещал нам свое покровительство, если мы это сделаем. А теперь мы оказались между двумя богами. И ты, кстати, тоже.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9002 /* ~Еще один шаг и получишь по ушам!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  Global("HelpJebadoh","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #962 /* ~Что тебе нужно?~ */
  IF ~~ THEN EXTERN ~SONNER~ 9
END

IF WEIGHT #5 ~  Global("HelpJebadoh","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #1034 /* ~Снова ты?~ */
  IF ~~ THEN EXTERN ~TELMAN~ 3
END
