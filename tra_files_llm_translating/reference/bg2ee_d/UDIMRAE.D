// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDIMRAE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDIMRAE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~Global("SolaufeinJob","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #50961 /* ~Do not address me directly, worm! Any more impertinence from you and you shall feel the lash of the tentacle rod as it flays the flesh from your bones!~ */
  IF ~~ THEN EXTERN ~UDSOLA01~ 20
END

IF ~~ THEN BEGIN 1 // from: 5.0
  SAY #50962 /* ~Your story has been verified so far, Veldrin of Ched Nasad, and that is why you have not been sold as a lowly slave or made an amusement in the tavern... but you still have no place here!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #50965 /* ~You are fortunate indeed that many of our finest warriors are busy with... preparations. Elsewhere. Fortunate enough that a matron mother has decided to make use of you.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #50966 /* ~Cling to that sole hope, worms, and do not fail the matron mother... for if you do, the horrors of your punishment shall be far more terrible than had we beset you at the gate!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #50967 /* ~Explain what has occurred, Solaufein. And be quick about it, male, for the Spider Queen demands my attention.~ */
  IF ~~ THEN EXTERN ~UDSOLA01~ 25
END

IF ~~ THEN BEGIN 5 // from:
  SAY #50975 /* ~You shall do nothing with them, male. They will have to do. You will be punished later. For now, I will address the <PRO_MALEFEMALE> personally.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 6 // from:
  SAY #51001 /* ~Indeed. There are many exquisite horrors that may be found for you in the Demonweb Pits should you fail. And if you decide to run, the driders will eventually track you down.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #51002 /* ~As for you, Solaufein... the matron mother expects even better from you. Report to the temple before you leave the city.~ */
  IF ~~ THEN EXTERN ~UDSOLA01~ 38
END

IF ~~ THEN BEGIN 8 // from:
  SAY #51056 /* ~Yes. The daughter of the matron mother is safely returned. You have done an excellent service. I am told the matron mother is pleased.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #51058 /* ~Phaere has also sent a command to you which must not be ignored. You are to meet her in the tavern here in the city. She wishes to speak with you, although I cannot wonder why.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #51063 /* ~She asks for you too, Solaufein. You are all to rest and relax in the tavern as a... reward... for your service.~ */
  IF ~~ THEN EXTERN ~UDSOLA01~ 59
END

IF ~~ THEN BEGIN 11 // from:
  SAY #51066 /* ~Do you wish to earn punishment a second time, male? You shall do as she says. She shall see all of you at the tavern within a day's time, no more. That is all.~ */
  IF ~~ THEN DO ~EraseJournalEntry(97325)
AddJournalEntry(97325,QUEST_DONE)
AddJournalEntry(97326,QUEST)
SetGlobal("SolaufeinJob","GLOBAL",5)
SetGlobalTimer("udSolTimer","GLOBAL",THREE_DAYS)
SetGlobal("udSolTimerOn","GLOBAL",1)
ActionOverride("Solaufein",EscapeAreaMove("AR2202",953,692,S))
EscapeAreaMove("AR2201",1243,1100,S)
~ UNSOLVED_JOURNAL #9978 /* ~Inside the drow city

I have returned to the city to meet Solaufein, where we were told by Imrae that we had done well. She also informed us that we were to report to the drow tavern within a day to meet Phaere once again... to be rewarded, apparently.~ */ EXIT
END

IF WEIGHT #1 ~GlobalGT("SolaufeinJob","GLOBAL",4)
RandomNum(2,1)~ THEN BEGIN 12 // from:
  SAY #51072 /* ~You have no business with me, <PRO_MALEFEMALE>. If you have business in the temple, go to it quickly, or I shall sacrifice your heart for the pleasure of Lolth.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 14 even though they appear after this state */
~True()~ THEN BEGIN 13 // from:
  SAY #51073 /* ~Why do you speak to me? Shall I strike you with the tentacle rod and teach you the error of disturbing a Handmaiden of Lolth?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~GlobalGT("SolaufeinJob","GLOBAL",4)
RandomNum(2,2)~ THEN BEGIN 14 // from:
  SAY #51074 /* ~If the Matron Mother Ardulace wishes you to walk about unescorted and not sold into slavery, that is her business. You have no place here in this temple, however... so begone!~ */
  IF ~~ THEN EXIT
END
