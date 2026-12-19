// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRGENI03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRGENI03~

IF ~RandomNum(2,1)
Global("zahraajob","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #43527 /* ~Heeeee... I do not speak with the lesser mortal creatures, such as yourself. I be not here by choice, indeed.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Global("zahraajob","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #43528 /* ~Begone from me, mortal, lest you serve the khan... speak to he, if you dare.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Global("zahraajob","GLOBAL",1)~ THEN BEGIN 2 // from:
  SAY #43529 /* ~Heeee... you will find our little rakshasi, will you? More likely you will die, mortal! Ihtafeer is a ruhk, a knight, and far too much for you!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Global("zahraajob","GLOBAL",1)~ THEN BEGIN 3 // from:
  SAY #43530 /* ~We be here only as a service to our summoner, mortal! Find this rakshasi quickly, bring her head... I wish to begone!~ */
  IF ~~ THEN EXIT
END
