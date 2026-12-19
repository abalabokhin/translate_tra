// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW11~

IF ~~ THEN BEGIN 0 // from:
  SAY #52792 /* ~No! Have mercy!~ */
  IF ~~ THEN EXTERN ~UDDROW12~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #52797 /* ~Bastard! Our House was strong! We were favored by Lolth, we were! We *should* have been triumphant!~ */
  IF ~~ THEN EXTERN ~UDDROW13~ 1
END

IF ~True()~ THEN BEGIN 2 // from:
  SAY #52819 /* ~If you cannot take pity and free us, then leave us to our misery, <MALEFEMALE>.~ */
  IF ~~ THEN EXIT
END
