// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PHLYDI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PHLYDI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15993 /* ~О, привет! Эй, тебе нигде не попадался мой экземпляр книги «История Халруаа»? Ты ведь знаешь, как я не выношу постоянное шарканье старческих ног в библиотеке... Поэтому я надумала немного подышать свежим воздухом к востоку отсюда и... Ох, как же я ненавижу быть такой рассеянной! Прошу, если найдешь мою книгу, принеси ее, она мне очень нужна.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27362 /* ~Книга Флидии
Милая, рассеянная Флидия опять потеряла одну из своих книг, на этот раз «Историю Халруаа». Во время своего прошлого визита в Кендлкип, она потеряла целый комплект из четырех томов в стоге сена, которое мы заготавливаем для коров.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 2 even though they appear after this state */
~  !PartyHasItem("BOOK16")
Global("HelpPhlydia","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #16003 /* ~Пока неудачно, да? Может, я опять навещала коров? Ох, я совсем ничего не помню...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
PartyHasItem("BOOK16")
~ THEN BEGIN 2 // from:
  SAY #16004 /* ~Моя книга! Ох, ты напоминаешь мне Гориона, когда так улыбаешься. Ему было нелегко тебя воспитывать, я знаю, но он говорил, что это тяжкий труд во имя любви или даже во имя судьбы. Ты, должно быть, действительно особенное дитя, раз такой немногословный человек, как он, тебя хвалит... Вот, возьми от меня этот небольшой драгоценный камень. Может быть, Винтроп даст тебе за него что-нибудь.~ */
  IF ~~ THEN DO ~AddexperienceParty(50)
TakePartyItem("BOOK16")
EraseJournalEntry(27362)
GiveItem("MISC17",LastTalkedToBy)
SetGlobal("HelpPhlydia","GLOBAL",1)
~ SOLVED_JOURNAL #27363 /* ~Книга Флидии
Бедная, рассеянная Флидия дала мне драгоценный камень за то, что мне удалось вернуть ее потерянную книгу. Похоже, Кендлкип опровергает все законы экономики: чем больше в нём содержится книг, тем ценнее они становятся для тех, кто их читает. Чем больше предложение, тем больше спрос... Да уж, от всех этих размышлений у меня начинает болеть голова. Пора заложить этот камень и получить за него хоть что-нибудь полезное.~ */ EXIT
END

IF WEIGHT #2 ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
PartyHasItem("BOOK16")
~ THEN BEGIN 3 // from:
  SAY #16005 /* ~О, спасибо. Она снова завалялась где-то среди коров, значит? Хм... да, куда же я направлялась?~ */
  IF ~~ THEN DO ~AddexperienceParty(50)
TakePartyItem("BOOK16")
EraseJournalEntry(27362)
SetGlobal("HelpPhlydia","GLOBAL",1)
~ SOLVED_JOURNAL #27364 /* ~Книга Флидии
Как оказалось, знакомая ситуация: Филидия напрочь забыла, что послала меня искать свою потерянную книгу. Что ж, думаю, не бывает большей любезности, чем награда за услугу.~ */ EXIT
END

IF WEIGHT #3 ~  Global("HelpPhlydia","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #16029 /* ~Так, чем это я только что занималась?~ */
  IF ~~ THEN EXIT
END
