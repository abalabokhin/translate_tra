// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHERET.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHERET~

IF ~~ THEN BEGIN 0 // from:
  SAY #79495 /* ~Kill them!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~  RandomNum(4,1)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 1 // from:
  SAY #95145 /* ~Be vigilant. The Dark Moon has eyes and ears everywhere.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 2 // from:
  SAY #95146 /* ~A pity that so many cannot see past the folly of their ways, refusing to bathe in the glory of the Twofold Goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 3 // from:
  SAY #95147 /* ~The former Sun Soul disciples among us still have so much to learn. Their... convictions do not sway easily.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 4 // from:
  SAY #95148 /* ~The teachings of the Dark Moon are cruel and ruthless beyond comparison. How can one embrace them willingly?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,1)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 5 // from:
  SAY #95151 /* ~The Trust prevails over its enemies!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 6 // from:
  SAY #95152 /* ~Misguided faith has spelled their defeat.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 7 // from:
  SAY #95153 /* ~Together we have stood strong. Perhaps there is a truth to be gleaned from this.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 8 // from:
  SAY #95154 /* ~How long before another attack comes, and then another? We must be vigilant.~ */
  IF ~~ THEN EXIT
END
