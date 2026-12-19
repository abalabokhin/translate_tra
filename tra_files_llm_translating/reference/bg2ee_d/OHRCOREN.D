// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRCOREN.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRCOREN~

IF ~~ THEN BEGIN 0 // from:
  SAY #79162 /* ~You need to rid yourself of your Sun Soul habits, Horvat. The Twofold Goddess has no use for the weak.~ */
  IF ~~ THEN EXTERN ~OHRSLARA~ 0
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAADJ~ 510
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 310
END

IF ~  RandomNum(5,1)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 1 // from:
  SAY #95145 /* ~Be vigilant. The Dark Moon has eyes and ears everywhere.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 2 // from:
  SAY #95146 /* ~A pity that so many cannot see past the folly of their ways, refusing to bathe in the glory of the Twofold Goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 3 // from:
  SAY #95147 /* ~The former Sun Soul disciples among us still have so much to learn. Their... convictions do not sway easily.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 4 // from:
  SAY #95149 /* ~These former Sun Soul monks... their combat training is pitiful. What use is someone that cannot take a simple beating?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 5 // from:
  SAY #95155 /* ~All these people, milling about. New faces every day. I don't like it. We were safer in the shadows.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,1)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 6 // from:
  SAY #95151 /* ~The Trust prevails over its enemies!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 7 // from:
  SAY #95152 /* ~Misguided faith has spelled their defeat.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 8 // from:
  SAY #95153 /* ~Together we have stood strong. Perhaps there is a truth to be gleaned from this.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 9 // from:
  SAY #95154 /* ~How long before another attack comes, and then another? We must be vigilant.~ */
  IF ~~ THEN EXIT
END
