// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARDW04.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARDW04~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71420 /* ~Bloody elves smell like leaves all the time! From what I hear, this whole mess is their fault.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #71421 /* ~I heard the whole mess started when the point-ears in Suldanessellar nearly let the Tree of Life get destroyed! I blame them for my current state!~ */
  IF ~~ THEN EXIT
END
