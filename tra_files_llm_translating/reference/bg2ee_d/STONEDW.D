// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STONEDW.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STONEDW~

IF ~Global("DurStatue","GLOBAL",1)
Global("DurStatx","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #23289 /* ~Again our words are yours to hear for the listening.~ */
  IF ~~ THEN EXIT
END

IF ~Global("viking","GLOBAL",1)
Global("vikingx","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #23310 /* ~Nothing much. I was just curious. Care to give me a tour?~ */
  IF ~~ THEN EXIT
END

IF ~Global("Durtomb","GLOBAL",1)
Global("Durtombx","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #23321 /* ~I have had friends with such attachments before, but never have I met someone so... absorbed in the relationship. Still, you seem all the better for it.~ */
  IF ~~ THEN EXIT
END
