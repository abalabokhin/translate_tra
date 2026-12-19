// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRKID03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRKID03~

IF ~!Dead("cefald01")~ THEN BEGIN 0 // from:
  SAY #44415 /* ~Aaaaah! Strangers! Strangers!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(2,1)~ THEN BEGIN 1 // from:
  SAY #44416 /* ~My mum says the genies own everything. She says that her bread costs too much now.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(2,2)~ THEN BEGIN 2 // from:
  SAY #44417 /* ~My mum says that the genies are gonna kill us all. You too, huh?~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(2,1)~ THEN BEGIN 3 // from:
  SAY #44418 /* ~My mum says you're a hero. Can I be a hero too if I try reeeeaaaal hard?~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(2,2)~ THEN BEGIN 4 // from:
  SAY #44419 /* ~My mum says we're gonna be overrun by ogres soon. There's an army of 'em coming, she says. What's an ogre?~ */
  IF ~~ THEN EXIT
END
