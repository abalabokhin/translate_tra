// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ORDULI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ORDULI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumTimesTalkedTo(0)
ReputationLT(Player1,8)
~ THEN BEGIN 0 // from:
  SAY #15036 /* ~А, искате<SONDAUGHTER> приключений. Улицы этого прекрасного города полны глупцов, не правда ли?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumTimesTalkedTo(0)
ReputationGT(Player1,7)
ReputationLT(Player1,15)
~ THEN BEGIN 1 // from:
  SAY #15037 /* ~А, искате<SONDAUGHTER> приключений. Улицы этого прекрасного города полны глупцов, не правда ли? И двое величайших из них — Аркион и Немфр, некроманты, дерущиеся из-за своих побрякушек, которые не представляют никакой ценности. Уверяю тебя, от них больше проблем, чем пользы. Лучше держись от них подальше.~ */
  IF ~~ THEN JOURNAL #27320 /* ~Аркион и Немфр
Жрец Ордулиниан передал мне странное предупреждение насчет двух некромантов, между которыми идет долгая, но незначительная вражда. Их зовут Аркион и Немфр, и он посоветовал мне не вмешиваться в их отношения, пока я нахожусь во Вратах Балдура.~ */ EXIT
END

IF WEIGHT #2 ~  NumTimesTalkedTo(0)
ReputationGT(Player1,14)
~ THEN BEGIN 2 // from:
  SAY #15038 /* ~А, искате<SONDAUGHTER> приключений. Улицы этого прекрасного города полны глупцов, не правда ли? И двое величайших из них — Аркион и Немфр, некроманты, несущие горечь своей ушедшей любви. Увы, но теперь они используют дурацкие побрякушки в качестве повода для вражды. Немфр жаждет заполучить амулет с кровавиком, которым владеет Аркион, а Аркион мечтает об ее кольце из оникса. Укради эти побрякушки и принеси их мне, и, возможно, эти два глупых создания наконец-то обретут покой.~ */
  IF ~~ THEN DO ~SetGlobal("HelpOrdulinian","GLOBAL",1)
~ UNSOLVED_JOURNAL #27321 /* ~Аркион и Немфр
Ордулиниан рассказал мне историю о двух величайших глупцах Врат Балдура, некромантах и бывших любовниках — Аркионе и Немфр. Он, похоже, устал от их бесконечной вражды и попросил меня принести ему амулет Аркиона с кровавиком, и кольцо Немфр из оникса, чтобы покончить с этим раз и навсегда. Я могу найти Ордулиниана в здании магазина «Колдовские припасы».~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 even though they appear after this state */
~  Global("HelpOrdulinian","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #15039 /* ~Ну, как поживают наши дорогие Немфр и Аркион?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  Global("HelpOrdulinian","GLOBAL",1)
PartyHasItem("OHAMUL13")
PartyHasItem("OHRING12")
~ THEN BEGIN 4 // from:
  SAY #15040 /* ~А, амулет Аркиона с кровавиком и кольцо Немфр из оникса. Надеюсь, тебе не пришлось проливать кровь, чтобы заполучить их, иначе это ляжет тяжелым грузом на твою совесть. Глупцам в этом мире предначертаны страдания, а не погибель. Будь что будет, но, по крайней мере, теперь они смогут обрести покой. Что же до этих безделушек, то можешь продать их где-нибудь, вряд ли они принесут кому-то много пользы. А за твои труды я дам тебе этот плащ. Возможно, он тебе пригодится в будущем.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27318)
EraseJournalEntry(27319)
EraseJournalEntry(27321)
TakePartyItem("OHAMUL13")
TakePartyItem("OHRING12")
GiveItemCreate("AMUL13",LastTalkedToBy,0,0,0)
GiveItemCreate("RING12",LastTalkedToBy,0,0,0)
GiveItemCreate("CLCK06",LastTalkedToBy,0,0,0)
SetGlobal("HelpOrdulinian","GLOBAL",2)
AddexperienceParty(3500)
~ SOLVED_JOURNAL #27343 /* ~Аркион и Немфр
Ордулиниан из магазина «Колдовские припасы» обменял мне кольцо Немфр из оникса и амулет Аркиона с кровавиком на неплохой магический плащ.~ */ EXIT
END

IF WEIGHT #5 ~  False()
~ THEN BEGIN 5 // from:
  SAY #15041 /* ~Глупцам предначертаны страдания, а не погибель. Я не стану отнимать у тебя жизнь и надеюсь, ты поучишься на моем примере.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  True()
~ THEN BEGIN 6 // from:
  SAY #15042 /* ~Мир тебе, <BROTHERSISTER>. Прими его с радостью.~ */
  IF ~~ THEN EXIT
END
