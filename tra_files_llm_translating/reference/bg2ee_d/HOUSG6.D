// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOUSG6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOUSG6~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8386 /* ~Kul'gobussen? Nelgeth ussa. Lolth tlu malla! Siltrin whol lil linth'elen! Ha-ha!~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8387 /* ~When our duties here are done, perhaps we might share more favorably in each other's company. I maintain my quarters at the Order of the Radiant Heart. Seek me out there.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8388 /* ~All right. Then go. I will follow.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(2)
~ THEN BEGIN 3 // from:
  SAY #8389 /* ~Illusion Death~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8390 /* ~Vithal~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #8391 /* ~You dare to mock me! You led me down this path! You! I will kill you for this!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9257 /* ~You... You what? What is his name?!~ */
  IF ~~ THEN EXIT
END
