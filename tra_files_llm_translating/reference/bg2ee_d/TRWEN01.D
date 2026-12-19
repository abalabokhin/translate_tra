// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRWEN01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRWEN01~

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 0 // from:
  SAY #44365 /* ~If you're bringing that druid in here, you can forget being served! Out you go!~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")~ THEN BEGIN 1 // from:
  SAY #44366 /* ~Hmph. You're probably working for those druids and have come to kill us all, haven't you? Weellll, I suppose if Vyatri's willing to serve you, I can too.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
RandomNum(2,1)
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 2 // from:
  SAY #44367 /* ~Greetings to you, patron. This is Vyatri's inn, and I'm willing to serve you your drinks so long as there's no groping, pinching, or other unpleasantness.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
RandomNum(2,2)
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 3 // from:
  SAY #44368 /* ~I suppose you folk are heroes or something, hm? Well, that won't get you your drinks any faster. Sit down, I suppose... or talk to Vyatri.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
!InParty("Mazzy")
RandomNum(2,1)~ THEN BEGIN 4 // from:
  SAY #44369 /* ~You look familiar... do you know Mazzy Fentan? She's a famous adventurer from here in town. I think maybe she's mentioned you.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
!InParty("Mazzy")
RandomNum(2,2)~ THEN BEGIN 5 // from:
  SAY #44370 /* ~Mazzy Fentan is our best adventuress... a real fighter, and that's something... for a halfling. She grew up here, you know.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(2,1)~ THEN BEGIN 6 // from:
  SAY #44371 /* ~If you folk are so brave, why don't you do something about those genies? Then we could get some real wine here again for once.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(2,2)~ THEN BEGIN 7 // from:
  SAY #44372 /* ~All anyone does now is complain about those genies. Food's becoming scarce... I suppose there's no pleasing people, is there?~ */
  IF ~~ THEN EXIT
END
