// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AEWERE3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AEWERE3~

IF ~~ THEN BEGIN 0 // from:
  SAY #41017 /* ~Hairless perhaps, but frail? Perhaps you should speak for yourself.~ */
  IF ~~ THEN EXTERN ~AEWERE4~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41023 /* ~Indeed. Bad form for a pack to appear as such.~ */
  IF ~~ THEN EXTERN ~AEWERE2~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41030 /* ~And how would you know? You've never engaged one in anything BUT combat.~ */
  IF ~~ THEN EXTERN ~AEWERE4~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41036 /* ~The hunt! I had forgotten. Meat for us all. Pretty clothes for the masquerade. Yes, they are ideal.~ */
  IF ~~ THEN EXTERN ~AEWERE2~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41042 /* ~I do feel a bit peckish.~ */
  IF ~~ THEN EXTERN ~AEWERE4~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41050 /* ~Since when are you so picky?~ */
  IF ~~ THEN EXTERN ~AEWERE4~ 5
END
