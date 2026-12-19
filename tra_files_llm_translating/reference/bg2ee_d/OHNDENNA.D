// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNDENNA.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNDENNA~

IF ~  Global("OHN_TOB_PLOT","GLOBAL",9)
~ THEN BEGIN 0 // from:
  SAY #93080 /* ~Um... uh... *cough* And, uh, that, ladies and gentlemen, was VICROSS, AUTHARCH OF PRIADOR!~ [OH93080] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #93081 /* ~It's not every day an autharch GRACES us with her presence!~ [OH93081] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #93082 /* ~Nor does she usually introduce fresh combatants to an ongoing battle before vanishing into thin air!~ [OH93082] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #93083 /* ~But we are HONORED! We are FLATTERED! We are READY TO SEE THEIR BLOOD! THANK YOU, AUTHARCH VICROSS!~ [OH93083] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #93773 /* ~What an exciting, thoroughly unpredictable happenstance! You never know what you're going to see when you come to Dennaton's coliseum, ladies and gentlemen! One day it's an autharch, the next it could be a dragon or even a god! ~ [OH93773] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohncut14")
~ EXIT
  IF ~  !Dead("ohnfeldr")
~ THEN EXTERN ~OHNFELDR~ 0
  IF ~  !Dead("ohnvoghi")
~ THEN EXTERN ~OHNVOGHI~ 0
  IF ~  !Dead("ohnlea")
~ THEN EXTERN ~OHNLEA~ 0
END

IF ~  Global("OHN_TOB_PLOT","GLOBAL",12)
~ THEN BEGIN 5 // from:
  SAY #93429 /* ~The BATTLE IS WON! Victory goes to the fallen hero of Baldur's Gate and their party! Fighters, report to the staging area IMMEDIATELY!~ [OH93429] */
  IF ~~ THEN DO ~AddJournalEntry(96071,QUEST)
SetGlobal("OHN_TOB_PLOT","GLOBAL",13)
TriggerActivation("exit1",TRUE)
~ EXIT
END
