// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNWMC13.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNWMC13~

IF ~  AreaCheck("OH6300")
GlobalLT("OHNSUB13","OH6300",2)
~ THEN BEGIN 0 // from:
  SAY #61686 /* ~Help me! Help me, please!~ [PEASF309] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #93121 /* ~I don't know who you are, but thank you for rescuing us.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6300")
Global("OHNSUB13","OH6300",2)
~ THEN BEGIN 2 // from:
  SAY #93133 /* ~Thank you for rescuing me. I don't know who you are, but I owe you my life. I—I suppose I'll follow the others wherever they're going.~ */
  IF ~~ THEN DO ~AddexperienceParty(5000)
FadeFromColor([30.0],0)
MoveBetweenAreas("OH6200",[1695.995],SW)
~ EXIT
END

IF ~  AreaCheck("OH6200")
~ THEN BEGIN 3 // from:
  SAY #167 /* ~Thank you.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHN_PLOT","GLOBAL",5)
AreaCheck("OH6200")
~ THEN BEGIN 4 // from:
  SAY #70565 /* ~Thank you for releasing us! Thank you!~ */
  IF ~~ THEN EXIT
END
