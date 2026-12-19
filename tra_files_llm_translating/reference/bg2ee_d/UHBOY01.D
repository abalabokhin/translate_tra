// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHBOY01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHBOY01~

IF ~RandomNum(4,1)
!GlobalGT("ogronattack","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #33189 /* ~Don't listen to Kaatje... she's always full of stories, she is.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)
!GlobalGT("ogronattack","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #33190 /* ~I heard that that ranger woman, Merella, is a vampire. She's gone an' started prowlin' the night, stealin' bodies!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)
!GlobalGT("ogronattack","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #33191 /* ~I've had four friends up an' disappear in the last few months. I wonder if I'll see them again?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
!GlobalGT("ogronattack","GLOBAL",0)~ THEN BEGIN 3 // from:
  SAY #33192 /* ~I wanna go back to the fields. I don't like it here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #38504 /* ~I... my name's Atta... and I'm fine, Mister Ogre, sir...~ */
  IF ~~ THEN EXTERN ~UHOGRE01~ 29
END

IF ~~ THEN BEGIN 5 // from:
  SAY #38507 /* ~...okay... um, thank you, Mister Ogre...~ */
  IF ~Global("ogrealliance","GLOBAL",1)~ THEN DO ~EscapeArea()~ EXTERN ~UHOGRE01~ 30
  IF ~Global("ogrealliance","GLOBAL",0)~ THEN DO ~EscapeArea()~ EXTERN ~UHOGRE01~ 33
END

IF ~GlobalGT("ogronattack","GLOBAL",0)~ THEN BEGIN 6 // from:
  SAY #38516 /* ~Are... are all those bad monsters gone, <SIRMAAM>? I... I'm so scared...~ */
  IF ~~ THEN EXIT
END
