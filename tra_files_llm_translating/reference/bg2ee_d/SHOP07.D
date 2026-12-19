// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHOP07.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHOP07~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #24761 /* ~ 'Allo <LADYLORD>! Would you care to purchase some of my high-quality merchandise this <DAYNIGHTALL>?~ */
  IF ~~ THEN REPLY #24763 /* ~Let's see what you have.~ */ DO ~StartStore("shop07",LastTalkedToBy())
~ EXIT
  IF ~~ THEN REPLY #14641 /* ~Maybe another time.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #14644 /* ~As you will. Have a nice <DAYNIGHT>!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 2 // from:
  SAY #14646 /* ~Come again!~ */
  IF ~~ THEN EXIT
END
