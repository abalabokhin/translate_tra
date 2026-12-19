// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMSLEEP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMSLEEP~

IF ~RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #10165 /* ~Sacrifices are not the only things that die, <CHARNAME>. There are nightmares from time to time. And they come from my dark places.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #10166 /* ~My House had fallen into disfavor with the Dark Queen as a result of my actions, and the word spread throughout the city. ~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
