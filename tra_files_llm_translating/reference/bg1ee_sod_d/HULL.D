// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HULL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HULL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15952 /* ~Эй, кроха, я сегодня поздно проснулся и, уходя на дежурство, оставил свой меч в казарме. Если сможешь, принеси его мне, он в сундуке у подножия моей кровати, в правой части казармы. Только поторопись, пока Смотритель Врат не застал меня без оружия. Там ты также найдешь противоядие. Думаю, оно пригодится Дреппину для его старушки Нессы.~ */
  IF ~~ THEN DO ~AddJournalEntry(27149,QUEST)
SetGlobal("OHHullInProgress","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
PartyHasItem("SW1H12")
~ THEN BEGIN 1 // from:
  SAY #15983 /* ~Спасибо, кроха. А Горион неплохо воспитал тебя, да? Честно говоря, тебе повезло вырасти здесь, в Кендлкипе. Иногда мне кажется, что мир за этими воротами сошел с ума, эта неразбериха из-за нехватки железа и всего прочего. Между Амном и Вратами Балдура скоро будет война, не пройдет и несколько месяцев, помяни мое слово... В любом случае, я на посту. Вот тебе 20 золотых за спасение моей шкуры от командира.~ */
  IF ~~ THEN DO ~AddexperienceParty(50)
TakePartyItem("SW1H12")
FillSlot(SLOT_WEAPON1)
EquipMostDamagingMelee()
GivePartyGold(20)
SetGlobal("HelpHull","GLOBAL",1)
EraseJournalEntry(27149)
AddJournalEntry(27150,QUEST_DONE)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  Global("HelpHull","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15984 /* ~Не заставляй меня упрашивать тебя, мелюзга! А теперь принеси мой меч, пока Смотритель Врат с меня шкуру не содрал!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
PartyHasItem("SW1H12")
~ THEN BEGIN 3 // from:
  SAY #15985 /* ~Отнял твое драгоценное время, да? Горион поступил глупо, пытаясь достойно воспитать тебя, можешь так ему и передать. Не знай я, что дело в другом, я бы сказал, что весь этот железный кризис является результатом того, что всякие прощелыги, типа тебя, бродят повсюду с чужими мечами. Вот 10 золотых. А теперь убирайся отсюда, я на посту.~ */
  IF ~~ THEN DO ~AddexperienceParty(50)
TakePartyItem("SW1H12")
FillSlot(SLOT_WEAPON1)
EquipMostDamagingMelee()
GivePartyGold(10)
SetGlobal("HelpHull","GLOBAL",1)
EraseJournalEntry(27149)
AddJournalEntry(27151,QUEST_DONE)
~ EXIT
END

IF WEIGHT #4 ~  True()
~ THEN BEGIN 4 // from:
  SAY #15987 /* ~Тихо, кроха. Я на посту.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  False()
~ THEN BEGIN 5 // from:
  SAY #16032 /* ~Эй, малявка! Хочешь помериться силами с наблюдателем?! Мне нужно подкрепление! У нас здесь враг!~ */
  IF ~~ THEN EXIT
END
