// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6WARSA1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6WARSA1~

IF ~~ THEN BEGIN 0 // from:
  SAY #58938 /* ~Truth.~ */
  IF ~~ THEN EXTERN ~C6WARSA2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #58940 /* ~False.~ */
  IF ~~ THEN EXTERN ~C6WARSA2~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58955 /* ~A lie, <PRO_HESHE> knows the name well. ~ */
  IF ~~ THEN EXTERN ~C6WARSA2~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #58959 /* ~Strong truth.~ */
  IF ~~ THEN EXTERN ~C6WARSA2~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #58961 /* ~Absolute truth. ~ */
  IF ~~ THEN EXTERN ~C6WARSA2~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #58973 /* ~A lie. There is no association.~ */
  IF ~~ THEN EXTERN ~C6WARSA2~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #58977 /* ~Truth.~ */
  IF ~~ THEN EXTERN ~C6WARSA2~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #59002 /* ~Truth.~ */
  IF ~~ THEN EXTERN ~C6WARSA2~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #59037 /* ~Truth. ~ */
  IF ~~ THEN REPLY #59039 /* ~Stop doing that! I'm willing to help, all right?!~ */ EXTERN ~C6ELHAN2~ 39
  IF ~~ THEN REPLY #59040 /* ~Yes, as I said. ~ */ EXTERN ~C6ELHAN2~ 39
  IF ~~ THEN REPLY #59047 /* ~You are not helping the situation with this.~ */ EXTERN ~C6ELHAN2~ 39
END

IF ~~ THEN BEGIN 9 // from:
  SAY #102377 /* ~Truth.~ */
  IF ~~ THEN EXTERN ~C6WARSA2~ 9
END
