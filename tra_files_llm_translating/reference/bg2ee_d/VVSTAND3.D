// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVSTAND3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVSTAND3~

IF ~~ THEN BEGIN 0 // from:
  SAY #43101 /* ~Hush up, you. He was a man like any other. Just because he was in with that Shadow Thief crowd doesn't mean you should refuse to serve him.~ */
  IF ~~ THEN EXTERN ~VVSTAND1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43104 /* ~What killed them was a lot more than you could handle. Look... look at the marks on them. ~ */
  IF ~~ THEN EXTERN ~VVSTAND1~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43107 /* ~You close up when someone spills salt or forgets to knock on wood, you old worrywart. Business as usual for me.~ */
  IF ~~ THEN EXTERN ~VVSTAND1~ 3
END
