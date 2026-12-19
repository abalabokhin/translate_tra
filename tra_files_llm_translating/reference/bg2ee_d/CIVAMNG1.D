// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CIVAMNG1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CIVAMNG1~

IF ~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #29692 /* ~This is the center of government for not only Athkatla, but for all of Amn as well. You are in a place of great power here.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #29693 /* ~Amnian influence stretches all along the west of Faerûn and across the Trackless Sea into the New World. Be proud, citizen.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #29694 /* ~We will deal with the Sythillisian forces and the rebels down near Riatavin, not to worry. Nothing will ever threaten the City of Coin itself.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #29695 /* ~All trade goods find their way to Athkatla eventually. We are a nation of trade, and the army exists to protect that trade.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #29696 /* ~Don't get out of line, citizen... especially here.~ */
  IF ~~ THEN EXIT
END
