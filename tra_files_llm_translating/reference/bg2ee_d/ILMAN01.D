// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ILMAN01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ILMAN01~

IF ~Global("UnwelcomeIlmater","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #29049 /* ~Away from me, you black-hearted <MANWOMAN>.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,1)
~ THEN BEGIN 1 // from:
  SAY #29050 /* ~Praise be to Ilmater!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 2 // from:
  SAY #29051 /* ~I have seen the Crying God heal many... and demand nothing in return. He is a glorious and benevolent god indeed.~ */
  IF ~!IsValidForPartyDialog("Viconia")~ THEN EXIT
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 28
END

IF ~RandomNum(3,3)
~ THEN BEGIN 3 // from:
  SAY #29052 /* ~Ilmater helps those in need... all of us in the slums could use his aid, I think.~ */
  IF ~~ THEN EXIT
END
