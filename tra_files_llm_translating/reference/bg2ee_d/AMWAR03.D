// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMWAR03.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMWAR03~

IF ~Global("SaemonPlot","GLOBAL",3)~ THEN BEGIN 0 // from:
  SAY #67323 /* ~You there—are you the new reinforcements Balthazar hired?~ */
  IF ~~ THEN REPLY #67324 /* ~Bhaal's taint must be purged!~ */ GOTO 1
  IF ~~ THEN REPLY #67325 /* ~Yes... yes, we're the new reinforcements.~ */ GOTO 2
  IF ~~ THEN REPLY #67326 /* ~No—I'm <CHARNAME>, and I'm here to kill Balthazar!~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #67327 /* ~I didn't ask for the password! Bloody newbies blurting out our secret codes all over the place. Just move along, and don't be so overeager.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #67328 /* ~Okay, you know the drill. Let's have the password.~ */
  IF ~~ THEN REPLY #67329 /* ~Bhaal's taint must be purged.~ */ GOTO 3
  IF ~~ THEN REPLY #67331 /* ~All hail Balthazar!~ */ GOTO 4
  IF ~~ THEN REPLY #67332 /* ~Uh... I forget the password.~ */ GOTO 4
  IF ~~ THEN REPLY #67333 /* ~How about I just kill you instead?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #67334 /* ~Close enough. Move along and keep your eyes open for that Bhaalspawn <PRO_RACE>.~ */
  IF ~~ THEN EXIT
END

IF ~Global("SaemonPlot","GLOBAL",3)~ THEN BEGIN 4 // from: 0.2 2.1 2.2 2.3
  SAY #67335 /* ~Intruders! Don't even try to take them alive, men!~ */
  IF ~~ THEN EXIT
END
