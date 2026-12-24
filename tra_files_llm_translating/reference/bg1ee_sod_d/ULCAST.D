// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ULCAST.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ULCAST~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #18294 /* ~...лучшая из школ...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #18295 /* ~...хранилище тайных магических знаний...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  NumTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #18296 /* ~...потеряно, всё потеряно... просто подземелье сейчас...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 5 4 even though they appear after this state */
~  True()
~ THEN BEGIN 3 // from:
  SAY #18300 /* ~...мы все будем жить снова... когда-нибудь...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  NumTimesTalkedTo(3)
~ THEN BEGIN 4 // from:
  SAY #11879 /* ~...все знания, к каким мы стремились... ничего не осталось... надежда вернется с возвращением простейшей из книг... под обломками... на нижнем этаже... верни надежду... история так важна...~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27495 /* ~Магические фолианты
Призрак Улкастера бродит по руинам своей же обреченной школы, надеясь, что кто-нибудь вернет ему некоторые их тех книг, что погребены под обломками. Возможно, найдя их, я смогу его хоть как-то успокоить.~ */ EXIT
END

IF WEIGHT #4 ~  PartyHasItem("Ulbook54")
~ THEN BEGIN 5 // from:
  SAY #11881 /* ~...знание вернется с этими простыми словами на пергаменте... учить снова... в небесном классе... я смогу предотвратить подобное... когда-нибудь...~ */
  IF ~~ THEN DO ~TakePartyItem("Ulbook54")
AddexperienceParty(1000)
EraseJournalEntry(27495)
EraseJournalEntry(27288)
EraseJournalEntry(27279)
EraseJournalEntry(8058)
SetGlobal("ACH_THE_WRITTEN","GLOBAL",1)
~ SOLVED_JOURNAL #27496 /* ~Призрак Улкастера
Мне удалось вернуть призраку Улкастера одну из его потерянных книг, и, похоже, после этого его изношенный веками разум вновь обрел частицу здравомыслия. Он все еще бродит по этому месту, но, возможно, теперь ему легче будет его покинуть.~ */ EXIT
END

IF WEIGHT #5 ~  Dead("Doomsayer")
PartyHasItem("MISC82")
PartyHasItem("MISC48")
~ THEN BEGIN 6 // from:
  SAY #22696 /* ~...мы все будем жить снова... когда-нибудь...~ */
  IF ~~ THEN DO ~TakePartyItem("MISC82")
SetGlobal("bd_knight_quest","GLOBAL",1)
TakePartyItem("MISC48")
GiveItemCreate("SW1H19",LastTalkedToBy,0,0,0)
EraseJournalEntry(27213)
~ EXIT
END
