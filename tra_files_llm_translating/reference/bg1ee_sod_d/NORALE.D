// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NORALE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NORALE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #15092 /* ~Мне нечего тебе сказать, кроме как скатертью дорога.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #15093 /* ~Я только что получила новый комплект доспехов из Вотердипа, и боюсь, что уронила рукавицы в один из ящиков где-то по пути отсюда в гавань. Пожалуйста, если сможешь найти их, пока никто их не прикарманил, я буду тебе очень признательна.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27341 /* ~Рукавицы Норали
Полуэльфийка-воительница по имени Норали ищет свои новые рукавицы, которые потеряла где-то по дороге между гаванью и складом, где она работает.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 even though they appear after this state */
~  Global("HelpNoralee","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15094 /* ~Ох, я надеюсь, мои рукавицы скоро найдутся.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
PartyHasItem("BRAC09")
~ THEN BEGIN 3 // from:
  SAY #15095 /* ~Мои рукавицы! Вот 45 золотых за все твои труды.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27341)
SetGlobal("HelpNoralee","GLOBAL",1)
TakePartyItem("BRAC09")
GivePartyGold(45)
AddexperienceParty(1000)
ReputationInc(1)
EscapeArea()
~ SOLVED_JOURNAL #27342 /* ~Рукавицы Норали
Счастливая от возвращения своих пропавших рукавиц, Норали вручила мне небольшое, но приятное вознаграждение.~ */ EXIT
END

IF WEIGHT #3 ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
PartyHasItem("BRAC09")
~ THEN BEGIN 4 // from:
  SAY #15096 /* ~Мои рукавицы у тебя! Я уже начала думать, что больше никогда их не увижу. Вот, возьми в награду эти зелья инфравидения. Уверена, когда-нибудь они тебе пригодятся.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27341)
SetGlobal("HelpNoralee","GLOBAL",1)
TakePartyItem("BRAC09")
AddexperienceParty(1000)
ReputationInc(1)
GiveItem("POTN30",LastTalkedToBy)
GiveItem("POTN30",LastTalkedToBy)
EscapeArea()
~ SOLVED_JOURNAL #27342 /* ~Рукавицы Норали
Счастливая от возвращения своих пропавших рукавиц, Норали вручила мне небольшое, но приятное вознаграждение.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #15097 /* ~Ох, проклятье! Я ведь даже не в новом доспехе. Ну и ладно, зато этот старый, надежный и испытанный.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
