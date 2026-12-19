// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHADEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHADEL~

IF ~InParty("Mazzy")
!Dead("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)

~ THEN BEGIN 0 // from:
  SAY #24521 /* ~My knight miniature has escaped and returned with more souls to feed upon. Welcome, all.~ [SHADEL02] */
  IF ~~ THEN EXTERN ~RNGSHA02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #24522 /* ~Gently, lady knight. You were to be my consort.~ [SHADEL09] */
  IF ~~ THEN EXTERN ~MAZZYJ~ 62
END

IF ~~ THEN BEGIN 2 // from:
  SAY #24523 /* ~Hah hah! So noble! A night on this altar would have made you a worthy consort. Don't look so harshly upon me. You would be a most evil shade. The Laws of Chaos subvert. The noblest souls in life make for deliciously evil undead...~ [SHADEL10] */
  IF ~~ THEN EXTERN ~MAZZYJ~ 63
END

IF ~~ THEN BEGIN 3 // from:
  SAY #24524 /* ~Is this how you will have it? Regrettable; however, we'd have ruled these weak fools together... Come, my shades, make short work of them and they shall join our army if not our family.~ [SHADEL11] */
  IF ~~ THEN DO ~ActionOverride("rngsha02",Enemy())
Enemy()~ EXIT
END

IF ~OR(4)
!InParty("Mazzy")
Dead("Mazzy")
StateCheck("Mazzy",STATE_SLEEPING)
!See("Mazzy")
~ THEN BEGIN 4 // from:
  SAY #24525 /* ~Something is awry... I—I sense fresh souls. Who intrudes upon me? More unlucky adventurers come to swell the ranks of my dark army?~ [SHADEL03] */
  IF ~~ THEN REPLY #42132 /* ~Far from it, fiend. I am the light that shall dispel your darkness.~ */ GOTO 6
  IF ~~ THEN REPLY #42134 /* ~You shall have to kill me first. We've gotten past your pet wyrm. What do you think we shall do to you and your altar?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #42124 /* ~Ha! Excellent, my servant. Ha ha! Our Lady Knight shall embrace the darkness and give the gift of flesh that I might keep my hold on this mortal plane.~ [SHADEL08] */
  IF ~~ THEN EXTERN ~MAZZYJ~ 61
END

IF ~~ THEN BEGIN 6 // from: 4.0 4.1
  SAY #42136 /* ~Bravado, of course. Your kind grows tiresome and predictable, yet you may be of some use to me.~ [SHADEL12] */
  IF ~~ THEN REPLY #42137 /* ~I shall not be used by the likes of you!~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #42139 /* ~Oh, but you shall, mortal. This body that I inhabit grows tired. You shall make an excellent replacement. Come, my shades! Open the portal! This brash fool has some strength.~ [SHADEL13] */
  IF ~~ THEN DO ~ActionOverride("rngsha02",Enemy())
Enemy()~ EXIT
END
