// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LOUTM03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LOUTM03~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #28669 /* ~Our fight against the town of Riatavin has been blessed by the gods... we shall surely prevail.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #28670 /* ~Have you perchance been to the temple of Helm here in Athkatla? It is a fine marvel, I think, truly.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #28671 /* ~I am the priest and healer of this mercenary group. I am their spirit and arm of faith... and I can battle as well as any of the other men.~ */
  IF ~~ THEN EXIT
END
