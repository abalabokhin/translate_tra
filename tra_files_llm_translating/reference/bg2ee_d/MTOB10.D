// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOB10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOB10~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8803 /* ~Why not? All that I am has been gained through my own strength. Ye've naught but that which is doled out to you by a frolicking godling. ~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8804 /* ~Hold down Shift key and left-click on the screen to create waypoints for a character.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8806 /* ~I ain't got nae to say to you. Leave a man to drink the day.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9181 /* ~Ah, Peony, you have done a fine job with the flowers out front. Where is your mistress?~ */
  IF ~~ THEN EXIT
END
