// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARELF02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARELF02~

IF ~Global("elfsanctuary","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #71428 /* ~We don't want bloodshed, but we won't allow these men to defile our women!~ */
  IF ~~ THEN EXIT
END

IF ~OR(2)
Global("elfsanctuary","GLOBAL",1)
Global("elfsanctuary","GLOBAL",2)~ THEN BEGIN 1 // from:
  SAY #73355 /* ~If only there were someone in this town willing to take us in!~ */
  IF ~~ THEN EXTERN ~SARELF01~ 2
END

IF ~Global("elfsanctuary","GLOBAL",3)~ THEN BEGIN 2 // from:
  SAY #73370 /* ~Finally, we do not have to worry about the soldiers in this town! Thank you, my <LADYLORD>!~ */
  IF ~~ THEN EXIT
END
