// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRON6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRON6~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3983 /* ~Elven War Sage~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #9214 /* ~If one is not willing to take risks, then one is not much of an adventurer.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9215 /* ~Well said! As Aunty Kylie used to say, "Yeah, it's risky. But they've got gelatinous cubes!" I suppose it wouldn't hurt to have you try your hand at a few. Here, give the dial a twist and throw it.~ */
  IF ~~ THEN EXIT
END
