// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFUSHER1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFUSHER1~

IF ~Global("Ticket","AR0510",0)
~ THEN BEGIN 0 // from:
  SAY #29896 /* ~I am sorry, <SIRMAAM>. We prefer it if you buy a ticket. Speak to the receptionist if you wish to purchase one.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Ticket","AR0510",1)
~ THEN BEGIN 1 // from:
  SAY #29897 /* ~Thank you, <SIRMAAM>... go on inside.~ */
  IF ~~ THEN EXIT
END
