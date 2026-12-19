// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FUMIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FUMIN~

IF ~~ THEN BEGIN 0 // from: 5.0
  SAY #46170 /* ~It was good of you to come, Nalia. I know your father would have appreciated it.~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 206
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46172 /* ~That may well be, but today is not the time for such things. We are celebrating a life in this place, and all grievances should be put aside. ~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 207
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46174 /* ~Again, your father would have appreciated it. Wander and speak with the others, and talk of how you felt about him. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #46175 /* ~I have told everyone else to do as much. Your father would prefer the honest talking of friends over prewritten speeches.~ */
  IF ~~ THEN DO ~SetGlobal("SpokeToNalia","GLOBAL",1)~ EXIT
END

IF ~OR(2)
Global("SpokeToMinister","GLOBAL",1)
Global("SpokeToNalia","GLOBAL",1)~ THEN BEGIN 4 // from: 5.1
  SAY #46176 /* ~Enjoy the company of others in the remembrance of Lord de'Arnise. He gave much to life while he lived.~ */
  IF ~~ THEN EXIT
END

IF ~OR(6)
Global("SpokeToMinister","GLOBAL",0)
!IsGabber("Nalia")
Dead("Nalia")
!InParty("Nalia")
!See("Nalia")
StateCheck("Nalia",STATE_SLEEPING)~ THEN BEGIN 5 // from:
  SAY #46177 /* ~Welcome to this place for this somber occasion. Mingle and celebrate the life of Lord de'Arnise. He would have everyone speak as equals.~ */
  IF ~Global("SpokeToNalia","GLOBAL",0)
IsValidForPartyDialog("Nalia")~ THEN GOTO 0
  IF ~OR(2)
Global("SpokeToNalia","GLOBAL",1)
!IsValidForPartyDialog("Nalia")~ THEN GOTO 4
END
