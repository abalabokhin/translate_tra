// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MCOOK2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MCOOK2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8203 /* ~Shapechange abilities have been added to your Special Abilities menu.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8204 /* ~What made you want to become a knight?~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8205 /* ~Guards approach. Obviously, word of your misdeeds have reached the authorities.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9186 /* ~Haer'Dalis, Haer'Dalis! You think too much and smile too little. Come, my bullywug! Come, my puss 'n boots! We are in Athkatla, the city of a million smiling faces!~ [YOSHIM50] */
  IF ~~ THEN EXIT
END
