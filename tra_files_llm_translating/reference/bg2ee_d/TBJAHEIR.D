// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TBJAHEIR.DLG
// source   : data/ee.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TBJAHEIR~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #39336 /* ~Hello there. I hope you've understood your lessons so far; they'll be of utmost importance when you get into the real world.~ [JAHEIRG2] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #39337 /* ~Minsc and I are going to join your party and tell you about your remaining skills.~ */
  IF ~~ THEN EXTERN ~TTMINSC~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #39339 /* ~Umm... yes, Minsc, I forgot Boo. Okay then, Minsc, BOO, and I are going to join your party and tell you about your remaining skills.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXTERN ~TTMINSC~ 1
END
