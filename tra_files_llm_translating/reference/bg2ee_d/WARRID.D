// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WARRID.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WARRID~

IF ~~ THEN BEGIN 0 // from:
  SAY #9261 /* ~Genie~ */
  IF ~~ THEN EXTERN ~VOICE~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9262 /* ~Genie~ */
  IF ~~ THEN EXTERN ~VOICE~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9263 /* ~...Go—go to your daughters. To look at you right now, Maria... To look at you is to go mad.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9264 /* ~Why, Boo! What a fabulous job you did in battle! You went for the eyes as fast as any miniature giant space hamster that I've ever seen.~ [YOSHIM53] */
  IF ~~ THEN EXTERN ~VOICE~ 3
END
