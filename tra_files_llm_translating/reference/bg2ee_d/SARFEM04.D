// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARFEM04.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARFEM04~

IF ~!Dead("gromnir")
~ THEN BEGIN 0 // from:
  SAY #64271 /* ~Gromnir's locked himself up in that castle and left us out here to rot! That's Bhaalspawn gratitude for ye.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("gromnir")
~ THEN BEGIN 1 // from:
  SAY #64272 /* ~The walls of our city can't keep that giant's army out much longer. Waukeen save us when they give way.~ */
  IF ~~ THEN EXIT
END
