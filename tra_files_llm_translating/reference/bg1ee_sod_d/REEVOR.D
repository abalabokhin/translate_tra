// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : REEVOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~REEVOR~

IF ~  NumberOfTimesTalkedTo(0)
GlobalLT("SPRITE_IS_DEADREVRAT","GLOBAL",5)
~ THEN BEGIN 0 // from:
  SAY #16210 /* ~Мне казалось, что я еще вчера попросил тебя очистить это здание от крыс. Быстро за дело! Вперед!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27411 /* ~Склад Ривора
Ривор снова заставил меня работать на своем складе. Во всех сообщениях говорится, что кошачьи войска совершили предательство, и крысы перешли в наступление. Похоже, я последняя наша надежда перед лицом такой ужасающей силы. Прощай, дорогой дневник... Прощай.~ */ EXIT
END

IF ~  GlobalLT("SPRITE_IS_DEADREVRAT","GLOBAL",5)
~ THEN BEGIN 1 // from:
  SAY #16211 /* ~Ну, и чего же ты ждешь? Разберись с ними, солдат!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SPRITE_IS_DEADREVRAT","GLOBAL",5)
~ THEN BEGIN 2 // from:
  SAY #16212 /* ~О, да, они перебиты, как крысы, какими и являются! Славное сражение в отличие от тех, что известны миру... Вот 5 золотых. Не трать их за один раз.~ */
  IF ~~ THEN DO ~AddexperienceParty(50)
GivePartyGold(5)
EraseJournalEntry(27411)
IncrementGlobal("SPRITE_IS_DEADREVRAT","GLOBAL",1)
~ SOLVED_JOURNAL #27412 /* ~Склад Ривора
Взять на заметку: не вступать в армию. Они никогда не сообщают обо всей опасности при вступлении и платят ничтожное жалование при уходе. Ривор дал мне аж 5 золотых за то, что моя жизнь подвергалась риску на передовой... Нет ли здесь где-нибудь Народного Революционного Фронта Кендлкипа, куда мне можно было бы вступить?~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #16213 /* ~В тебе есть что-то такое, дитя, от чего мне хочется завопить. Как ты думаешь, что это, страх или разочарование?~ */
  IF ~~ THEN EXIT
END
