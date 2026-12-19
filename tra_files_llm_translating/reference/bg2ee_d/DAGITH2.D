// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DAGITH2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAGITH2~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #57277 /* ~Haaaa... speaking you your tongues, if you must, speaking to our captain must you be. Dealing with you I will not.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #57281 /* ~I am but a sailor on the astral seas, faithful of the ethereal winds, drowling. City here is but a port for our battered ship. Leaving soon are we, surely.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #57283 /* ~Leaving me alone you will, drow. We githyanki be here only because having no choice, us, with damaged ship.~ */
  IF ~~ THEN EXIT
END
