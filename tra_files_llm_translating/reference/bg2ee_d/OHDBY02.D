// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDBY02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDBY02~

IF ~~ THEN BEGIN 0 // from:
  SAY #92599 /* ~Who's ever seen such a thing as that?~ */
  IF ~~ THEN REPLY #92608 /* ~What has happened here?~ */ GOTO 1
  IF ~~ THEN REPLY #92609 /* ~Such a thing as what?~ */ EXTERN ~OHDBY01~ 1
  IF ~~ THEN REPLY #92610 /* ~A dead man? I've seen many.~ */ EXTERN ~OHDBY01~ 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #92600 /* ~I'd not believe it if I'd not seen it with my own eyes.~ */
  IF ~~ THEN EXTERN ~OHDBY01~ 1
END
