// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVARKAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVARKAN~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #41390 /* ~At them, lads! We'll not let these worthless scags take away our night! ~ */
  IF ~Global("WorkingForBodhi","GLOBAL",1)~ THEN GOTO 1
  IF ~Global("WorkingForBodhi","GLOBAL",0)
Global("WorkingForAran","GLOBAL",0)~ THEN GOTO 2
  IF ~Global("WorkingForAran","GLOBAL",1)~ THEN GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #41391 /* ~There! More of that damnable Bodhi's goons! The fight is falling out of our favor! Fall back, fall back to the guild and we will prepare for another day!~ */
  IF ~~ THEN DO ~SetGlobal("AranFleeVamp","GLOBAL",1)
ActionOverride("VVRYOKOI",EscapeArea())
ActionOverride("VVCAT",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #41392 /* ~Stand ye well back from the battle, fool. You are not involved in this!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #41393 /* ~You! I recognize you as one of our own! Aid me and my Shadow Thief brethren! Take these foul creatures down!~ */
  IF ~~ THEN EXIT
END

IF ~Global("PlayerAttackedAran","GLOBAL",1)
Global("WorkingForBodhi","GLOBAL",0)~ THEN BEGIN 4 // from:
  SAY #41394 /* ~You damnable fool! I would rid these creatures from our streets for the safety of us all! You've tipped the balance, so deal with the monsters yourselves! Retreat!~ */
  IF ~~ THEN DO ~SetGlobal("AranFleeVamp","GLOBAL",1)
ActionOverride("VVRYOKOI",EscapeArea())
ActionOverride("VVCAT",EscapeArea())
EscapeArea()~ EXIT
END

IF ~Dead("vvmale5")
Dead("vvmale6")
Dead("vvmale7")
Dead("vvfemal1")
Dead("vvfemal2")
Dead("vvfemal3")~ THEN BEGIN 5 // from:
  SAY #41395 /* ~One less cadre of nightcrawlers to pester our membership. Hell, if this is the best they can do, we Shadow Thieves will not have a competing guild for long.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #41396 /* ~Back to the guild to bandage and prepare for another day. We'll hunt again when moon is bright.~ */
  IF ~~ THEN DO ~ActionOverride("VVRYOKOI",EscapeArea())
ActionOverride("VVCAT",EscapeArea())
EscapeArea()~ EXIT
END
