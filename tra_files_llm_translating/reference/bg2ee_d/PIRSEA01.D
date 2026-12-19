// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRSEA01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRSEA01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #58483 /* ~What?! Some lout has discovered our hideout here, has <PRO_HESHE>? Blast! I paid that bloody Thumb good money for secrecy!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #58484 /* ~Kill the bloody spy, mates! I'll have no word of this leaking out!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
