// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDMNK08.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDMNK08~

IF ~~ THEN BEGIN 0 // from:
  SAY #28915 /* ~Они не останутся на свободе надолго. Когда разберемся с вами, мы прочешем вершины. Они пожалеют, что ледяные тролли не нашли их первыми.~ [RSH106] */
  IF ~~ THEN EXTERN ~RASAADJ~ 21
END
