// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARGRD01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARGRD01~

IF ~!Dead("gromnir")
~ THEN BEGIN 0 // from:
  SAY #65795 /* ~I must defend the walls of Saradush—I cannot be bothered by idle chatter.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("gromnir")
~ THEN BEGIN 1 // from:
  SAY #65796 /* ~Killing Gromnir didn't solve our problems, Bhaalspawn. We still face daily assaults from the army beyond the gates.~ */
  IF ~~ THEN EXIT
END
