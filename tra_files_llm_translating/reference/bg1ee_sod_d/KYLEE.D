// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KYLEE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KYLEE~

IF ~  !PartyHasItem("DAGG07")
~ THEN BEGIN 0 // from:
  SAY #18648 /* ~Не могу поверить, что я потерял свой кинжал. Эй! Ты искате<SONDAUGHTER> приключений, да? Меня зовут Кили и, должен заметить, очень неплохо видеть тебя здесь во всём вооружении. Что ж, надеюсь, тебе повезет больше, чем предыдущим. Проклятье, я где-то потерял свой кинжал, а из-за всего, что тут происходит, я чувствую себя без него словно голым.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26978 /* ~Исследование шахт Нашкеля
Похоже, другие искатели приключений уже пытались очистить шахты, но безуспешно.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF ~  PartyHasItem("DAGG07")
~ THEN BEGIN 1 // from:
  SAY #18649 /* ~У тебя мой кинжал? Большое спасибо, а то без оружия я уже начал нервничать. Особенно учитывая, что тут происходит.~ */
  IF ~~ THEN REPLY #18650 /* ~Что ты знаешь о происшествиях в шахтах?~ */ DO ~TakePartyItem("DAGG07")
AddexperienceParty(200)
EraseJournalEntry(26979)
AddJournalEntry(27223,QUEST_DONE)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18651 /* ~Кобольды! Они тут всё заполонили. Раньше мы лишь изредка их встречали, но сейчас на нижних уровнях и шагу нельзя ступить, не пнув одного из них. Здесь, наверху, всё пока не так плохо, тут есть стражники. И всё же, на твоем месте, я бы не совался в темноту.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #27224 /* ~Исследование шахт Нашкеля
Шахтеров убивают кобольды, хотя они редко действуют в одиночку.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN DO ~EscapeArea()
~ EXIT
END
