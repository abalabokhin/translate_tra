// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRSAL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRSAL01~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #48273 /* ~I hates fishes. Gimme a bit o' beef any day of th' week.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #48274 /* ~Ye're new around here, ain't ye? I never seen such a landlubber in Brynnlaw.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #48275 /* ~Brynnlaw's a pleasant town for a sailor. One o' th' calmest bays along the Sword Coast.~ */
  IF ~~ THEN EXIT
END
