// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LUSSEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LUSSEL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15145 /* ~*рыгает* Пьем.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #15147 /* ~... и тут я говорю: «Ты не таслой! Ты моя жена!» Ха-ха-ха... *рыгает* Вот... выпьем еще.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #15148 /* ~Они, знаешь ли, неправильно выдерживают эти напитки... Конечно, подмешивают туда слизь, ил и всё такое... Спорим на сотню золотых, что тебе слабо пойти туда и поубивать их всех! *рыгает* Ха-ха-ха...~ */
  IF ~  PartyGoldGT(99)
~ THEN REPLY #15750 /* ~Вот 100 золотых, Лусселин, мой старый приятель! *икает*~ */ DO ~SetGlobal("HelpLusselyn","GLOBAL",1)
TakePartyGold(100)
~ UNSOLVED_JOURNAL #27247 /* ~Слизь и желе
В таверне «Стыдливая русалка» я отдал 100 золотых на хранение своему приятелю Лусселину... Хе-хе... Он сказал, что где-то здесь, в таверне, завелась какая-то слизь, и я получу обратно вдвое больше золота, если уничтожу ее всю... О-о-о, как болит голова...~ */ EXIT
  IF ~~ THEN REPLY #15749 /* ~Это уже слишком, Лусселин, ты старая скользкая рыба! Ты и так всё потратишь на выпивку...~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 4 even though they appear after this state */
~  Global("HelpLusselyn","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #15149 /* ~*рыгает* Нет, никаких денег, пока я не увижу слизь на твоем воротнике...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  Dead("Jellmul")
Global("HelpLusselyn","GLOBAL",1)
!Global("LusselynGaveGold","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #15150 /* ~*рыгает* А ты молодчина, да... Вот твои 100 золотых и... Ох, проклятье, у меня в кошельке осталось только 60 золотых. Ты слишком долго ходишь, у меня глотка успела пересохнуть, вот я ее и промочил... Ох, а ты молодчина, всё-таки... *рыгает*~ */
  IF ~~ THEN DO ~EraseJournalEntry(27247)
GivePartyGold(160)
SetGlobal("LusselynGaveGold","GLOBAL",1)
~ SOLVED_JOURNAL #27248 /* ~Слизь и желе
За уничтожение слизи Лусселин вернул мне только часть моего же золота.~ */ EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 5 // from:
  SAY #15151 /* ~*рыгает* Ох, нет, не на...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  True()
~ THEN BEGIN 6 // from:
  SAY #15152 /* ~*рыгает* Как дела, а?~ */
  IF ~~ THEN EXIT
END
