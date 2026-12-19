// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNTRA02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNTRA02~

IF ~~ THEN BEGIN 0 // from:
  SAY #39152 /* ~I think so. *pant* Maybe we should rest for a while first?~ */
  IF ~~ THEN EXTERN ~ARNTRA01~ 1
END

IF ~HP(Myself,1)
~ THEN BEGIN 1 // from:
  SAY #39154 /* ~S-stop! Stop! I... I concede. *pant* Whew... you really got me there.~ */
  IF ~~ THEN EXTERN ~ARNTRA01~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #39157 /* ~Now you're sounding like Pelanna.~ */
  IF ~~ THEN EXTERN ~ARNTRA01~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #39160 /* ~You are such a suck-up. Let's go, then. I think there's a scroll up in the archive that has my name on it... and then that sword of yours won't do you much good.~ */
  IF ~~ THEN EXTERN ~ARNTRA01~ 4
END

IF ~True()
~ THEN BEGIN 4 // from:
  SAY #39162 /* ~Sorry, but we're rather busy at the moment.~ */
  IF ~~ THEN EXIT
END
