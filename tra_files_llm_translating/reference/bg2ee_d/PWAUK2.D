// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PWAUK2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PWAUK2~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #27807 /* ~Greetings, friend. I preach for the benefit of the Hearthkeeper, our lady Cyrrollalee. One day, I shall have a shrine here in the city dedicated to her.~ */
  IF ~~ THEN REPLY #27808 /* ~The Hearthkeeper? Never heard of her.~ */ GOTO 1
  IF ~~ THEN REPLY #27809 /* ~Well, I'll be on my way. Excuse me.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27810 /* ~Not many would, I suppose. She is a goddess of halflings... representing our ideals of friendship and trust.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #27811 /* ~You may notice there are a large number of the wee folk here in Athkatla. Cyrrollalee tries her best to provide a safe home for her people here in the city.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #27812 /* ~As you might understand, it is important for us halflings to fit in wherever we can. A home is a home... we may as well strive to make it a pleasant home.~ */
  IF ~!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jan")~ THEN EXIT
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZYJ~ 153
  IF ~!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Jan")~ THEN EXTERN ~JANJ~ 126
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #27813 /* ~As you wish, my friend. Go in peace.~ */
  IF ~~ THEN EXIT
END
