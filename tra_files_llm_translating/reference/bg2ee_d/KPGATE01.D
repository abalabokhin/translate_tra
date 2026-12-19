// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPGATE01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPGATE01~

IF ~!Dead("Nalia")
~ THEN BEGIN 0 // from:
  SAY #40688 /* ~This keep is no longer your property... it belongs to Nalia de'Arnise, and none of you are welcome here. Begone at once!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("Nalia")
~ THEN BEGIN 1 // from:
  SAY #40689 /* ~This keep is not your property! The Council of Six has taken it over and will assign it to the proper nobility. You are unwelcome here... begone at once!~ */
  IF ~~ THEN EXIT
END
