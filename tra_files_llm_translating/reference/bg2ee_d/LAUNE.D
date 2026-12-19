// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LAUNE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LAUNE~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #36599 /* ~Away from me, dog. I will not have you touch me.~ */
  IF ~~ THEN REPLY #36601 /* ~No need for that. I'm sure we're all on the same side here.~ */ GOTO 5
  IF ~~ THEN REPLY #36602 /* ~Is it your disrespect that has made the servants so placid? ~ */ GOTO 1
  IF ~~ THEN REPLY #36603 /* ~I go where I wish. I am here at the behest of Bodhi, so I am no mere servant.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #36607 /* ~They are placid because they are not worthy of speaking their minds. They serve, as will you in the end. Bah! Why Mistress Bodhi insists on dealing with meat such as you I do not...~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 3.0
  SAY #36608 /* ~That is to say, while I have my... reservations, I do not mean to... countermand the orders of the mistress. You are... welcome here. Now... now get out of my sight.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 4.0 5.0
  SAY #36609 /* ~I... but I... very well.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #36610 /* ~Do not presume you are of so great a value. There are always more breathers such as you, and replacements can certainly be found! Why Mistress Bodhi insists on dealing with meat such as you I do not...~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 0.0
  SAY #36611 /* ~You are barely on the same plane of existence as one such as I! Never presume you are more than that to me! Honestly, why Mistress Bodhi insists on dealing with meat such as you I do not...~ */
  IF ~~ THEN GOTO 3
END

IF ~True()
~ THEN BEGIN 6 // from:
  SAY #36612 /* ~Go away. I will tolerate your presence as I must, but I will not acknowledge you any more than I notice the ants under my feet.~ */
  IF ~~ THEN EXIT
END
