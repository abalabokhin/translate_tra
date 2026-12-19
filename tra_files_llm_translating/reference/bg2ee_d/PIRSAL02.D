// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRSAL02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRSAL02~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #48270 /* ~I tell you, friend, after two nights in the crow's nest near Waterdeep, you'll be looking forward to an ice bath just so you can warm up.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #48271 /* ~With weather like this, the captain will want to ship out soon.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #48272 /* ~Too bad about that privateer. He should never have betrayed his old crew.~ */
  IF ~~ THEN EXIT
END
