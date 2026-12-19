// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRSHCH01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRSHCH01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #49149 /* ~Druid, you play a dangerous game! Chaos will destroy you!~ */
  IF ~~ THEN REPLY #49150 /* ~We shall see which one of us is destroyed.~ */ GOTO 1
  IF ~~ THEN REPLY #49151 /* ~Why do you torment this boy?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #49152 /* ~Feel true power, druid!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #49153 /* ~He is ours! Cursed Marek thought to fight us, but we are the Dark Power, the Eternal Power of nature's chaos. We cannot be defeated! The boy will not follow in Marek's footsteps!~ */
  IF ~~ THEN GOTO 1
END
