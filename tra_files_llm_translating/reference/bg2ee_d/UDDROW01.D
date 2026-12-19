// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW01~

IF ~!Dead("Ardulace")~ THEN BEGIN 0 // from:
  SAY #52321 /* ~We protect the matron mother with our lives, if need be. Do not anger the matron or the Spider Queen, and you shall have nothing to fear from us.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("Ardulace")~ THEN BEGIN 1 // from:
  SAY #52322 /* ~The matron is dead! The Handmaidens will scour the city for whoever is responsible for this! You... maybe it is you, <MALEFEMALE>... we shall see...~ */
  IF ~~ THEN EXIT
END
