// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBSZASS.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBSZASS~

IF ~~ THEN BEGIN 0 // from:
  SAY #94277 /* ~We? A captain goes down with the ship.~ [OH94277] */
  IF ~~ THEN EXTERN ~OHBDENNA~ 248
END

IF ~~ THEN BEGIN 1 // from:
  SAY #94279 /* ~Plans change, Dennaton.~ [OH94279] */
  IF ~~ THEN EXTERN ~OHBDENNA~ 249
END

IF ~~ THEN BEGIN 2 // from:
  SAY #94281 /* ~I must cut my losses before the extent of my involvement here is revealed.~ [OH94281] */
  IF ~~ THEN EXTERN ~OHBDENNA~ 250
END

IF ~~ THEN BEGIN 3 // from:
  SAY #94283 /* ~You are now a loose end. ~ [OH94283] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHBCUT54")
~ EXIT
END
