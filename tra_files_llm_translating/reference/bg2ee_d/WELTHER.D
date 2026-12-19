// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WELTHER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WELTHER~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #26695 /* ~You... you are the one I am to meet? I know of no one else that would approach me. Show me the note if you are who you appear to be.~ */
  IF ~PartyHasItem("misc5p")~ THEN REPLY #26697 /* ~I am your kidnapper. Give me the gold, and you will have your mistress.~ */ GOTO 1
  IF ~~ THEN REPLY #26698 /* ~What note? No, I thought you were someone else. Sorry for disturbing you.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #26702 /* ~Gold? That was not part of the deal. You shall have the ransom agreed. Please, that is all we brought. There can be no more.~ */
  IF ~~ THEN REPLY #26707 /* ~That will do. I will point the way to the lady. You will find her there.~ */ DO ~GiveItem("MISC5O",LastTalkedToBy)
~ GOTO 4
  IF ~~ THEN REPLY #26708 /* ~I wish this over with quickly, so whatever it is, it will have to do.~ */ DO ~GiveItem("MISC5O",LastTalkedToBy)
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #26703 /* ~Damn, where are they?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #26712 /* ~And the lady?~ */
  IF ~~ THEN REPLY #26714 /* ~Here, I will point in her direction. Now off with you!~ */ GOTO 4
  IF ~~ THEN REPLY #26715 /* ~She can be found in one of these houses around here. Go look.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.0 3.0 3.1
  SAY #26717 /* ~Our deal is done. May you rot for what you have done. ~ */
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("ElgeaGone","GLOBAL",1)
EraseJournalEntry(34301)
EraseJournalEntry(34302)
EraseJournalEntry(34307)
EraseJournalEntry(34311)
EraseJournalEntry(34324)
ReputationInc(-2)
EscapeArea()~ SOLVED_JOURNAL #62038 /* ~Ransom collected for Lady Elgea

I met Welther in front of the Copper Coronet and received the ransom that was originally intended for Camitis and Reti. Lady Elgea's location has been given to Welther. Returning to that house might not be such a good idea.~ */ EXIT
  IF ~IsValidForPartyDialog("Minsc")~ THEN DO ~SetGlobal("ElgeaGone","GLOBAL",1)
EraseJournalEntry(34301)
EraseJournalEntry(34302)
EraseJournalEntry(34307)
EraseJournalEntry(34311)
EraseJournalEntry(34324)
ReputationInc(-2)
EscapeArea()~ SOLVED_JOURNAL #62038 /* ~Ransom collected for Lady Elgea

I met Welther in front of the Copper Coronet and received the ransom that was originally intended for Camitis and Reti. Lady Elgea's location has been given to Welther. Returning to that house might not be such a good idea.~ */ EXTERN ~MINSCJ~ 135
  IF ~!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Valygar")~ THEN DO ~SetGlobal("ElgeaGone","GLOBAL",1)
EraseJournalEntry(34301)
EraseJournalEntry(34302)
EraseJournalEntry(34307)
EraseJournalEntry(34311)
EraseJournalEntry(34324)
ReputationInc(-2)
EscapeArea()~ SOLVED_JOURNAL #62038 /* ~Ransom collected for Lady Elgea

I met Welther in front of the Copper Coronet and received the ransom that was originally intended for Camitis and Reti. Lady Elgea's location has been given to Welther. Returning to that house might not be such a good idea.~ */ EXTERN ~VALYGARJ~ 64
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
IsValidForPartyDialog("Jaheira")~ THEN DO ~SetGlobal("ElgeaGone","GLOBAL",1)
EraseJournalEntry(34301)
EraseJournalEntry(34302)
EraseJournalEntry(34307)
EraseJournalEntry(34311)
EraseJournalEntry(34324)
ReputationInc(-2)
EscapeArea()~ SOLVED_JOURNAL #62038 /* ~Ransom collected for Lady Elgea

I met Welther in front of the Copper Coronet and received the ransom that was originally intended for Camitis and Reti. Lady Elgea's location has been given to Welther. Returning to that house might not be such a good idea.~ */ EXTERN ~JAHEIRAJ~ 411
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("ElgeaGone","GLOBAL",1)
EraseJournalEntry(34301)
EraseJournalEntry(34302)
EraseJournalEntry(34307)
EraseJournalEntry(34311)
EraseJournalEntry(34324)
ReputationInc(-2)
EscapeArea()~ SOLVED_JOURNAL #62038 /* ~Ransom collected for Lady Elgea

I met Welther in front of the Copper Coronet and received the ransom that was originally intended for Camitis and Reti. Lady Elgea's location has been given to Welther. Returning to that house might not be such a good idea.~ */ EXTERN ~VICONIJ~ 61
END
