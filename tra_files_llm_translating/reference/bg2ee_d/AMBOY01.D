// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMBOY01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMBOY01~

IF ~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #67197 /* ~When I grow up, I want to be a pirate like Esamon!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #67199 /* ~I know a secret... there's some guys in a cave selling swords and stuff.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #67201 /* ~I'm hungry.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #67202 /* ~If I had a sword, Balthazar would pay me to join his army!~ */
  IF ~~ THEN EXIT
END
