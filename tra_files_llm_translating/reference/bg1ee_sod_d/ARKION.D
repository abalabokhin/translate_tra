// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ARKION.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ARKION~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("bd_arkion_quest","GLOBAL",0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #15010 /* ~Уходи. Я не нуждаюсь во всяких добродетелях, типа тебя... Ты наверняка работаешь на Немфр. Передай ей, что я доберусь до нее, у Аркиона есть план.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("bd_arkion_quest","GLOBAL",0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 1 // from:
  SAY #15011 /* ~У меня есть для тебя одно грязное дельце. Как начет того, чтобы спуститься в канализацию и принести мне труп? Меня не интересует, как ты это сделаешь, а тебя не должно интересовать, зачем мне это нужно. Просто найди труп и принеси его мне.~ */
  IF ~~ THEN DO ~SetGlobal("bd_arkion_quest","GLOBAL",1)
~ UNSOLVED_JOURNAL #26853 /* ~Труп для Аркиона
Похоже, моя репутация добралась до Врат Балдура раньше, чем я. Некроманту по имени Аркион нужны трупы, и он выбрал меня, чтобы достать для него один. По его словам, канализация — лучшее место для выполнения этой задачи. Я чувствую, что мы с ним прекрасно поладим... Если я надумаю принести ему этот труп, то найти Аркиона еще раз я смогу в его доме к югу от таверны «Эльфийская песня».~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 3 4 even though they appear after this state */
~  Global("HelpArkion","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15014 /* ~Ну что, у тебя есть для меня парочка трупов?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 even though they appear after this state */
~  OR(2)
PartyHasItem("MISC80")
PartyHasItem("MISC79")
Global("HelpArkion","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #15015 /* ~О, свеженький! Отличная работа, разве нет? Вот 250 золотых в качестве компенсации за эту вонь. Ах, Немфр, теперь у меня будет это кольцо!~ */
  IF ~~ THEN DO ~EraseJournalEntry(26853)
SetGlobal("HelpArkion","GLOBAL",1)
TakePartyItem("MISC80")
TakePartyItem("MISC79")
GivePartyGold(250)
AddexperienceParty(1800)
~ SOLVED_JOURNAL #26854 /* ~Труп для Аркиона
Некромант Аркион получил свой труп, а я — свое золото.~ */ EXIT
END

IF WEIGHT #2 ~  OR(2)
NumItemsPartyGT("MISC79",0)
NumItemsPartyGT("MISC80",0)
OR(2)
NumItemsPartyGT("MISC80",1)
NumItemsPartyGT("MISC79",0)
OR(2)
NumItemsPartyGT("MISC80",0)
NumItemsPartyGT("MISC79",1)
Global("HelpArkion","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #15016 /* ~Это даже больше, чем я просил, дитя тьмы. Быть может, нам стоит как-нибудь поработать вместе. Я мог бы рассказать тебе всё о предательстве Немфр, о том оскверненном кольце из оникса, которым она владеет... Вот, возьми 400 золотых. Деньги — это единственная вещь, которая может заглушить вонь этого мира.~ */
  IF ~~ THEN DO ~EraseJournalEntry(26853)
SetGlobal("HelpArkion","GLOBAL",1)
TakePartyItemAll("MISC80")
TakePartyItemAll("MISC79")
GivePartyGold(400)
AddexperienceParty(1800)
~ SOLVED_JOURNAL #26854 /* ~Труп для Аркиона
Некромант Аркион получил свой труп, а я — свое золото.~ */ EXIT
END

IF WEIGHT #5 ~  False()
~ THEN BEGIN 5 // from:
  SAY #15017 /* ~Собираешься вручить мне мой собственный труп, да? Но сначала я заберу твой, дитя тьмы. Да, сначала я заберу твой.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  True()
~ THEN BEGIN 6 // from:
  SAY #15018 /* ~Долгой тебе жизни в зловонии мертвых, дитя тьмы.~ */
  IF ~~ THEN EXIT
END
