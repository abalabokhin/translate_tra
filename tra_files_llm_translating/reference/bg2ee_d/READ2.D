// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : READ2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~READ2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #3348 /* ~It is, though... it was foolish of me to disregard my teachings. And I have paid for it dearly. I was bereft of my home... and then my wings, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6369 /* ~Armor of the Viper +5~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 2 // from:
  SAY #9097 /* ~ 'Twas on a cold winter's night near the beginning of the Great Underwear Shortage that we set sail. I danced naked on the poop deck, which was the custom at the time. Well, my nose and other extremities were getting a bit frosty, so I gathered up the tatters of my poor, abused underwear and headed to the crow's nest.~ */
  IF ~~ THEN EXIT
END
