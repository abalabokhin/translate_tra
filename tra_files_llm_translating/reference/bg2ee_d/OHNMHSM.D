// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNMHSM.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNMHSM~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #92705 /* ~(The wizened old man gestures to you, then sweeps his hand in the direction of the scrolls piled high on the table.)~ */
  IF ~~ THEN REPLY #92706 /* ~Sure. I'll take a look at your selection of scrolls.~ */ DO ~StartStore("ohnmhsm",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #92707 /* ~Don't like to talk much, eh?~ */ GOTO 1
  IF ~~ THEN REPLY #96009 /* ~Thanks, but I'm not looking for scrolls right now.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #92708 /* ~(The man opens wide, revealing an empty mouth. His tongue has been cut out and most of his teeth removed. He grins toothlessly and again gestures to his pile of scrolls.)~ */
  IF ~~ THEN REPLY #92709 /* ~Then I'll take a look at your selection of scrolls.~ */ DO ~StartStore("ohnmhsm",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #96010 /* ~No thanks. I'm not looking for scrolls at the moment.~ */ EXIT
END
