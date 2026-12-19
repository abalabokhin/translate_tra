// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DASLAVE6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DASLAVE6~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #56898 /* ~My... these are my people whom you've imprisoned here. I demand you free us!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #56900 /* ~We've done nothing to you!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #56901 /* ~*sigh* If... if we aren't fed to the spiders, we will be sacrificed. My... my poor people...~ */
  IF ~~ THEN EXIT
END
