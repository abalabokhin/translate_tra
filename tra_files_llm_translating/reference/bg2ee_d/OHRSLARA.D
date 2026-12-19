// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSLARA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSLARA~

IF ~~ THEN BEGIN 0 // from:
  SAY #79164 /* ~The disciplines of the Sun Soul are greater than anything you would have known as Shar's servant, Coren.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_ANIMAL_FIGHT","GLOBAL",1)
~ EXTERN ~OHRBLYNN~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #79166 /* ~Stop calling me that! I serve the Twofold Goddess now.~ */
  IF ~~ THEN EXTERN ~OHRBLYNN~ 2
END

IF ~  Global("ohr_animal_fight","oh4100",1)
~ THEN BEGIN 2 // from:
  SAY #79172 /* ~Are you satisfied now, Blynnyk?~ */
  IF ~~ THEN EXTERN ~OHRBLYNN~ 4
END

IF ~  RandomNum(5,1)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 3 // from:
  SAY #95145 /* ~Be vigilant. The Dark Moon has eyes and ears everywhere.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 4 // from:
  SAY #95146 /* ~A pity that so many cannot see past the folly of their ways, refusing to bathe in the glory of the Twofold Goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 5 // from:
  SAY #95148 /* ~The teachings of the Dark Moon are cruel and ruthless beyond comparison. How can one embrace them willingly?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 6 // from:
  SAY #95150 /* ~The tests have not been kind. But I will endure.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 7 // from:
  SAY #95156 /* ~Has the light truly blinded me? All these teachings are so strange, and yet...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,1)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 8 // from:
  SAY #95151 /* ~The Trust prevails over its enemies!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 9 // from:
  SAY #95152 /* ~Misguided faith has spelled their defeat.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 10 // from:
  SAY #95153 /* ~Together we have stood strong. Perhaps there is a truth to be gleaned from this.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 11 // from:
  SAY #95154 /* ~How long before another attack comes, and then another? We must be vigilant.~ */
  IF ~~ THEN EXIT
END
