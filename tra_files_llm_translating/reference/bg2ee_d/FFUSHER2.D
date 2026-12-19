// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFUSHER2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFUSHER2~

IF ~Global("Ticket","AR0510",0)
~ THEN BEGIN 0 // from:
  SAY #29879 /* ~I am truly sorry, <SIRMAAM>... no admittance without a ticket. You will need to speak to the receptionist to purchase one.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Ticket","AR0510",1)
~ THEN BEGIN 1 // from:
  SAY #29895 /* ~Thank you, <SIRMAAM>... go on inside. Hope you enjoy the play.~ */
  IF ~~ THEN EXIT
END
