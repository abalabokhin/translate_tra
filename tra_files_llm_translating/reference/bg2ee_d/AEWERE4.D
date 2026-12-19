// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AEWERE4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AEWERE4~

IF ~~ THEN BEGIN 0 // from:
  SAY #41018 /* ~Now now, do not fight amongst yourselves. We have plenty to struggle against without turning upon each other.~ */
  IF ~~ THEN EXTERN ~AEWERE5~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41022 /* ~I said to stop the bickering. Have I not made myself clear?~ */
  IF ~~ THEN EXTERN ~AEWERE3~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41031 /* ~You can see it in their bearing, in the way they hold their tails.~ */
  IF ~~ THEN EXTERN ~AEWERE5~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41035 /* ~No, you are not! If you must have blood, then take it from these whelps here. They are the kind we are hunting, after all.~ */
  IF ~~ THEN EXTERN ~AEWERE3~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41043 /* ~Yes, yes, enough with the chatter. ~ */
  IF ~~ THEN EXTERN ~AEWERE5~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41051 /* ~He's always been like that. Won't even hunt if he's having a bad fur day. ~ */
  IF ~~ THEN EXTERN ~AEWERE5~ 7
END
