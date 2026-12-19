// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : URCHIN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~URCHIN3~

IF ~See("Nalia")
InParty("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
RandomNum(2,1)
Global("urchin3nalia","AR0400",0)
~ THEN BEGIN 0 // from:
  SAY #14331 /* ~I've ne'er seen people with so much stuff. I wish I had as much stuff as all of you.~ */
  IF ~~ THEN DO ~SetGlobal("urchin3nalia","AR0400",1)~ EXTERN ~NALIAJ~ 113
END

IF ~See("Viconia")
InParty("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
RandomNum(2,2)
Global("urchin3viconia","AR0400",0)
~ THEN BEGIN 1 // from:
  SAY #14313 /* ~Gosh. I wish my skin was as dark and as beautiful as yours. I could hide anywhere!~ */
  IF ~~ THEN DO ~SetGlobal("urchin3viconia","AR0400",1)~ EXTERN ~VICONIJ~ 58
END

IF ~See("Anomen")
InParty("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
RandomNum(2,1)
Global("urchin3anomen","AR0400",0)
~ THEN BEGIN 2 // from:
  SAY #14301 /* ~Ye sure are lookin' serious, mister. Are ye all right, aye?~ */
  IF ~~ THEN DO ~SetGlobal("urchin3anomen","AR0400",1)~ EXTERN ~ANOMENJ~ 114
END

IF ~RandomNum(5,1)~ THEN BEGIN 3 // from:
  SAY #14317 /* ~Ye should stay away from me! Ye're all a bunch o' wizards!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)~ THEN BEGIN 4 // from:
  SAY #14324 /* ~My momma works at the Copper Coronet. What's a slattern?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)~ THEN BEGIN 5 // from:
  SAY #14245 /* ~I have to pee.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)~ THEN BEGIN 6 // from:
  SAY #14239 /* ~Wow, ye sure do looks big and mean for a <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)~ THEN BEGIN 7 // from:
  SAY #14339 /* ~Does ye have a coin to spare? I'm hungry.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14476 /* ~I'm ever so hungry. Does ye have a crust o' bread?~ */
  IF ~~ THEN EXIT
END
