// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DDGUARD4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDGUARD4~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #40995 /* ~Grr... I am a guardian. Many a drow did fall in the cleansing, but red came a Wing to their call and their aid.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 2.0
  SAY #41007 /* ~The path past the fire leads to rest well deserved; the path past the fire is clear to his eyes.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #60929 /* ~Burn did the sky with rage and fire, until plucked from the air by the hand of a king. He saw the weak and scarred underbelly; he saw the path to the source of the fire.~ */
  IF ~~ THEN GOTO 1
END
