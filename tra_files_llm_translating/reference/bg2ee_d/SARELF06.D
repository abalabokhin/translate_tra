// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARELF06.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARELF06~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71425 /* ~We try being polite, but all those dwarves do is insult us! It's too bad Gromnir's men locked up all the town's sewer grates...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #71426 /* ~If the sewers were still open, the dwarves could shuffle around those stinky underground tunnels where they belong and leave us fair folk alone.~ */
  IF ~~ THEN EXIT
END
