// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHIGHBAP.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHIGHBAP~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1323 /* ~Interlopers, you should *never* have come here. I don't know what harm you've already done to my kin, but you will pay for it when we twist your flesh into a histachii breeding machine.~ */
  IF ~~ THEN DO ~SetGlobal("CDFlockHostile","MYAREA",1)
Enemy()
~ EXIT
END
