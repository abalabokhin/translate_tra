// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PETRIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PETRIN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #15126 /* ~Привет, я Петрин.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #15127 /* ~Привет, я Петрин, у меня нет родителей, а от своего дяди Берена я убежала, потому что он злой. Зато моя кошечка — настоящий ангел, она защищает меня, когда что-то случается. Или, по крайней мере, защищала. А теперь я нигде не могу ее найти. Думаю, она вернулась к дяде за своим колечком. Она очень любила играть с этим колечком, но я не успела забрать его, когда убегала от своего противного дяди. Если бы тебе только удалось принести мне это колечко, я уверена, Ангел вернулась бы ко мне. Ты сможешь сделать это для меня, ну, пожалуйста?~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26881 /* ~Кошка Петрин
Петрин, одна из бесчисленных сирот, живущих во Вратах Балдура, утратила то единственное, что для нее по-прежнему дорого в жизни, свою кошку по кличке Ангел. Трудно не посочувствовать этой милой девочке... но от меня ей нужно не сочувствие, а помощь. По словам Петрин, Ангел, скорее всего, вернулась в дом ее дяди Берена, от которого девочка сбежала и категорически отказывается туда идти. Если я смогу найти и принести ей кольцо, с которым Ангел любила играть, то рано или поздно кошка должна вернуться, а Петрин станет самой счастливой девочкой.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 even though they appear after this state */
~  Global("HelpPetrine","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15128 /* ~Я скучаю по своей Ангел. Надеюсь, она скоро вернется.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  PartyHasItem("OHRING16")
~ THEN BEGIN 3 // from:
  SAY #15129 /* ~Колечко у тебя! Теперь Ангел вернется... и мы всегда будем жить вместе. Я бы хотела дать тебе что-нибудь за это, но у меня правда ничего нет. Может быть, твой поступок принесет тебе немного удачи.~ */
  IF ~  !Dead("PetrinesCat")
~ THEN REPLY #20663 /* ~Будь осторожнее, дитя, держись подальше от неприятностей.~ */ DO ~EraseJournalEntry(26881)
EraseJournalEntry(26879)
EraseJournalEntry(26880)
SetGlobal("HelpPetrine","GLOBAL",2)
TakePartyItem("OHRING16")
AddexperienceParty(500)
~ SOLVED_JOURNAL #27358 /* ~Кошка Петрин
Петрин засияла от счастья, увидев любимое кольцо своей кошки Ангел. Думаю, ее радость — уже достаточная награда.~ */ EXIT
  IF ~  Dead("PetrinesCat")
~ THEN REPLY #20664 /* ~Вообще-то, мелкая соплячка, мне пришлось убить твою кошку Ангел.~ */ GOTO 6
END

IF WEIGHT #3 ~  False()
~ THEN BEGIN 4 // from:
  SAY #15130 /* ~Ангел! Помоги мне, Ангел!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  True()
~ THEN BEGIN 5 // from:
  SAY #15131 /* ~Ангел ушла охотиться, но она говорит, что ты — сама доброта.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.1
  SAY #20665 /* ~Ты... моя Ангел мертва... Ва-а-а!..~ */
  IF ~~ THEN DO ~EraseJournalEntry(26881)
EraseJournalEntry(26879)
EraseJournalEntry(26880)
SetGlobal("HelpPetrine","GLOBAL",99)
ReputationInc(-1)
EscapeArea()
~ EXIT
END
