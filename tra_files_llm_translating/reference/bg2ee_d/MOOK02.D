// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MOOK02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MOOK02~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #34886 /* ~You! I know why you're here! You shall not get this shipment under my watch! Arkanis! Help me!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ UNSOLVED_JOURNAL #6603 /* ~Perform Bodhi's tasks to receive her aid

I have found the Shadow Thieves and the shipment they were guarding. All that remains is to kill them, take the crate, and return to Bodhi with it. A simple enough task.~ */ EXIT
END
