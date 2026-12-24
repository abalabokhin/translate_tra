// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DRIENN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DRIENN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #7 /* Triggers after states #: 7 4 3 2 1 6 5 even though they appear after this state */
~  Global("HelpDrienne","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #14851 /* ~*рыдает*...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 5 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #14852 /* ~*рыдает*... Пикси, моя кошка, играла у водопада и поскользнулась... *всхлипывает*... Надеюсь, с ней всё в порядке.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26994 /* ~Кошка Дриенн
Сквозь слезы малышка Дриенн попросила меня спасти ее кошку из водопада. И хотя мне не хватило духу сказать ей это, я опасаюсь самого худшего.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 6 5 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
PartyHasItem("MISC62")
~ THEN BEGIN 2 // from:
  SAY #14853 /* ~Моя Пикси мертва, это всё ты! *рыдает*~ */
  IF ~~ THEN DO ~TakePartyItem("MISC62")
EraseJournalEntry(26994)
~ SOLVED_JOURNAL #26995 /* ~Кошка Дриенн
Так, это уже становится смешным! Малышка Дриенн утверждает, что я убил ее кошку Пикси. Что же мне теперь делать, принести ей гибберлинга вместо этого?!~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 5 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
PartyHasItem("MISC62")
~ THEN BEGIN 3 // from:
  SAY #14854 /* ~*всхлипывает*... Она не могла погибнуть, не могла... Хотя бы теперь я смогу устроить ей достойные похороны. Вот, это мои последние деньги, возьми их за то, что тебе удалось найти мою Пикси.~ */
  IF ~~ THEN DO ~AddexperienceParty(200)
SetGlobal("HelpDrienne","GLOBAL",1)
GivePartyGold(23)
TakePartyItem("MISC62")
EraseJournalEntry(26994)
~ SOLVED_JOURNAL #26996 /* ~Кошка Дриенн
Нет ничего лучше, чем вернуть маленькой девочке дохлую кошку и за это забрать у нее последние деньги... 23 золотые монеты... как это подло...~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 5 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
PartyHasItem("MISC62")
~ THEN BEGIN 4 // from:
  SAY #14855 /* ~Всё в порядке, с ней и раньше такое бывало. Думаю, папе просто придется снова ее воскресить. Вот, возьми этот свиток, его мне папа подарил. Я всё равно еще не умею такое читать.~ */
  IF ~~ THEN DO ~AddexperienceParty(200)
ReputationInc(1)
SetGlobal("HelpDrienne","GLOBAL",1)
GiveItem("SCRL09",LastTalkedToBy)
TakePartyItem("MISC62")
EraseJournalEntry(26994)
~ SOLVED_JOURNAL #26997 /* ~Кошка Дриенн
Судя по всему, кошка Дриенн умирает уже не в первый раз... Девять жизней, с ума сойти. Дайте мне личного некроманта, и я буду делать то же самое! Однако она дала мне один из свитков своего отца. Что бы это ни было, это должно оказаться интересным.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #14856 /* ~Я просто маленькая девочка. Мама говорит, если надо узнать что-то важное, нужно спрашивать у взрослых.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 6 // from:
  SAY #14857 /* ~Папа! Кто-то собирается меня снова убить!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  Global("HelpDrienne","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #14858 /* ~Спасибо за мою Пикси. Это было очень любезно с твоей стороны. Я бы сама не смогла достать ее из водопада.~ */
  IF ~~ THEN EXIT
END
