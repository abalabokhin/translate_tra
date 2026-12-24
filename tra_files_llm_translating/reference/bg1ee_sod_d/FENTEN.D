// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FENTEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FENTEN~

IF ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #15153 /* ~Длинный выдался денек, правда? Мне пора домой, так что нет времени болтать.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #15154 /* ~У меня всё тело ломит до самых костей. Мы били анкегов на том берегу реки на юге. Уверен, там бы и твоя помощь пригодилась, у анкегов сейчас период размножения и всё такое. Найди женщину по имени Герд, она расскажет тебе, что делать.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27076 /* ~Отлов анкегов
В западной части Врат Балдура крепкий старый дворф по имени Фентен сообщил мне, что к югу от города на другом берегу реки возникли кое-какие проблемы с анкегами. Там мне нужно найти женщину по имени Герд для получения дальнейших указаний.~ */ EXIT
  IF ~  Global("HelpGerde","GLOBAL",2)
~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 2 // from:
  SAY #15159 /* ~Я только что вернулся с того берега реки, там чуть южнее анкеги совсем взбесились. Похоже, у них период размножения. Пусть все идут, куда подальше с этим железом, доспехи из анкега сейчас отлично продаются. Принеси мне побольше их панцирей, и я хорошо заплачу тебе за них. Иди туда и поговори с Герд. Она расскажет тебе, что делать.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27077 /* ~Отлов анкегов
В западной части Врат Балдура крепкий старый дворф по имени Фентен пообещал купить у меня панцири анкегов. Судя по всему, множество этих тварей обитает к югу от города на другом берегу реки. Там мне нужно найти женщину по имени Герд для получения дальнейших указаний.~ */ EXIT
  IF ~  Global("HelpGerde","GLOBAL",2)
~ THEN EXIT
END

IF ~  PartyHasItem("MISC12")
~ THEN BEGIN 3 // from:
  SAY #15160 /* ~Отличная работа. Я заплачу тебе 250 золотых за все эти панцири анкегов.~ */
  IF ~~ THEN DO ~TakePartyItemAll("MISC12")
GiveGoldForce(250)
EraseJournalEntry(27125)
EraseJournalEntry(27076)
EraseJournalEntry(27077)
~ SOLVED_JOURNAL #27078 /* ~Отлов анкегов
Как мы и договаривались, Фентен заплатил за все принесенные ему панцири анкегов.~ */ EXIT
  IF ~  Global("HelpGerde","GLOBAL",2)
~ THEN DO ~TakePartyItemAll("MISC12")
GiveGoldForce(250)
EraseJournalEntry(27125)
EraseJournalEntry(27076)
EraseJournalEntry(27077)
~ EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15161 /* ~Я раздавлю тебя так же, как и тех анкегов.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 5 // from:
  SAY #15162 /* ~Я слышал, период размножения у анкегов постепенно спадает. Жаль, правда?~ */
  IF ~~ THEN EXIT
END
