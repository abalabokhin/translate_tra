// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KROTAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KROTAN~

IF ~~ THEN BEGIN 0 // from:
  SAY #3303 /* ~A friend of Quayle's needs help

An old friend of Quayle's named Raelis Shai has asked him for help, and he seems to believe that we may be in a better position to aid her than he. He has requested that we go and speak to the woman when we have time. Raelis can be found in the playhouse beneath the Five Flagons Inn in the Bridge District.~ */
  IF ~~ THEN EXTERN ~HOBGOD~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3304 /* ~Korgan offered another job

Korgan mentioned that his adventuring party had been offered employment before their... unfortunate... split-up occurred. He asked that we go and see the man who made the offer, Madeen, as he has a reputation to uphold. Madeen can be found in front of the council building in the Government District.~ */
  IF ~~ THEN EXTERN ~ELDOTD~ 11
END

IF ~~ THEN BEGIN 2 // from:
  SAY #3305 /* ~Belm +2~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #3306 /* ~This is an empty potion bottle.

STATISTICS:

Weight: 1~ */
  IF ~~ THEN EXTERN ~ELDOTD~ 12
END

IF ~~ THEN BEGIN 4 // from:
  SAY #3307 /* ~Empty Potion Bottle~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #3308 /* ~This appears to be a small, empty bottle.

STATISTICS:

Weight: 0~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #3309 /* ~To play with a party entirely created by you, simply start a multiplayer
session and assign control of all characters to yourself.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #3310 /* ~Under the Gameplay section of the Options page, you can turn on the
option to rest until healed. ~ */
  IF ~~ THEN EXTERN ~HOBGOD~ 1
END

IF ~~ THEN BEGIN 8 // from:
  SAY #3311 /* ~You now have the ability to customize your Biography. Go to the
Records Page and choose Customize, then Biography.~ */
  IF ~~ THEN DO ~~ EXIT
END
