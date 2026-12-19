// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : POGHM3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~POGHM3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #3342 /* ~When I awoke... I was in my cage. I was the prize of the slavers... to be sold to the highest bidder. They were pleased to sell me to the circus for a great amount of gold...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6361 /* ~What goes on here? I've seen many a strange thing in my time, but the events of the past few moments tops them all. Who are you that can change shape so readily, and why have you slain these beasts that become men?~ [GARREN02] */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 2 // from:
  SAY #9110 /* ~Your implication is correct. You are no paladin, nor shall you ever be. Learn your place, for I shall suffer your delusions no longer.~ */
  IF ~~ THEN EXIT
END
