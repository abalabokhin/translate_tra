// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDTURM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDTURM01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #41594 /* ~You! You are the one behind this disgrace to the eldest?! It is not permitted! Death will come to all who allow such lies to seek the ears of others!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #41595 /* ~We who are exalted shall stop you with our blood, if need be!~ */
  IF ~~ THEN DO ~Enemy()
Shout(89)~ EXIT
END
