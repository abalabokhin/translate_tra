// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PFREE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PFREE~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #62056 /* ~You... you are the one who has freed us? I... I thank you.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #62057 /* ~We are free! Now... now we must find a way out of this prison!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #62058 /* ~We must find the warden! We must find him and kill him before he recollars us!~ */
  IF ~~ THEN EXIT
END
