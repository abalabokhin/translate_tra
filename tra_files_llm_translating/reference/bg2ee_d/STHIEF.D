// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STHIEF.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STHIEF~

IF ~~ THEN BEGIN 0 // from:
  SAY #3066 /* ~There not be enough critters in all the world to stain me axe nearly enough. I've killed aplenty already, an' I yearn yet for more. Come, then, and face this dwarf! Aye, come!~ [KORGAN64] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #6385 /* ~I will hear this man out.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9091 /* ~Well, Mazzy, you're really asking two questions there. My shortsightedness was passed to me by my dear departed father. I was born with the condition, and I'll thank you not to stare! As to your other question, it takes me back to my carefree days as a deckhand on a turnip merchant galleon. We sailed for distant Waterdeep, we did, braving foul seas, foul tempers, and a desperate band of turnip pirates.~ [JANJAN56] */
  IF ~~ THEN EXIT
END
