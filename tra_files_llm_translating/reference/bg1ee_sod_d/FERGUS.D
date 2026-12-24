// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FERGUS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FERGUS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15265 /* ~А? Скучно сегодня, не правда ли?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #15269 /* ~Должен признаться, я никогда еще не был так счастлив. Получил письмо от своей возлюбленной, она уже скоро будет дома... Мне всего лишь нужно найти красивое колечко на ее прелестный пальчик, и всё будет замечательно, просто замечательно. Но золото, серебро и драгоценные камни недостойны моей возлюбленной. Я хочу преподнести ей кольцо из кожи ангела, ни больше, ни меньше.~ */
  IF ~~ THEN DO ~SetGlobal("FERGUS1","GLOBAL",1)
~ UNSOLVED_JOURNAL #27079 /* ~Кольцо для возлюбленной
Если я найду кольцо из кожи ангела, то смогу помочь Фергусу, солдату Пламенного Кулака, разобраться с его романтической дилеммой.~ */ EXIT
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 2 // from:
  SAY #15273 /* ~А, прекрасное кольцо, но золото, серебро и драгоценные камни недостойны моей возлюбленной. Я хочу преподнести ей кольцо из кожи ангела, ни больше, ни меньше.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  Global("FERGUS1","GLOBAL",1)
PartyHasItem("RING16")
~ THEN BEGIN 3 // from:
  SAY #15274 /* ~Ах, кольцо из кожи ангела. Должно быть, ты понимаешь, что оно как нельзя лучше подходит для моей возлюбленной... Если тебе когда-нибудь потребуется здесь работа, обратись к Скару, заместителю главнокомандующего Пламенного Кулака. Скажешь ему, что я рекомендовал тебя.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27079)
AddJournalEntry(32877,QUEST_DONE)
TakePartyItem("RING16")
SetGlobal("FERGUS1","GLOBAL",2)
AddexperienceParty(800)
ReputationInc(1)
~ EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 4 // from:
  SAY #15282 /* ~Сразиться с тобой и больше никогда не увидеть своей возлюбленной? Я влюблен, но это не значит, что я глуп.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 even though they appear after this state */
~  True()
~ THEN BEGIN 5 // from:
  SAY #15283 /* ~Ах, с этим свежим, прохладным ветерком явится моя прекрасная возлюбленная.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  Global("FERGUS1","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #15284 /* ~С кольцом в руке я жду свою возлюбленную. Скоро она будет здесь. Счастливого пути, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END
