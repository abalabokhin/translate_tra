// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DILAK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DILAK~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19289 /* ~Excuse me, I'm rather busy at the moment.~ */
  IF ~~ THEN REPLY #19290 /* ~Hmm. I see you've been speaking to Tolgerias over there. Tsk tsk. I wonder what that bastard is up to now.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19291 /* ~Well, he hired us to find a man by the name of Valygar Corthala.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
