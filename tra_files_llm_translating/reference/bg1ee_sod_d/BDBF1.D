// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBF1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBF1~

IF ~  NumTimesTalkedTo(0)
OR(2)
Dead("bdwynan")
Range("bdwynan",15)
~ THEN BEGIN 0 // from:
  SAY #43416 /* ~Кто-нибудь помогите Лексе!~ */
  IF ~~ THEN EXTERN ~BDBF2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43432 /* ~Что... что происходит?.. Я... ух-х-х...~ */
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDWYNAN~ 7
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALID~ 73
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43626 /* ~Этот шум... Что это за шум?~ */
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN DO ~AddXPObject(Player1,3000)
AddXPObject(Player2,3000)
AddXPObject(Player3,3000)
AddXPObject(Player4,3000)
AddXPObject(Player5,3000)
AddXPObject(Player6,3000)
AddJournalEntry(61739,QUEST_DONE)
~ EXIT
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~BDEDWINJ~ 29
END
