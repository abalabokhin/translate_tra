// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHOJAR.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHOJAR~

IF ~~ THEN BEGIN 0 // from:
  SAY #81668 /* ~You are all senseless morons! I deserve the belt because I broke that mummy's neck! The victor gets the spoils, and I AM THE VICTOR.~ [OH81668] */
  IF ~~ THEN EXTERN ~OHRJADEN~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #81701 /* ~Give me that belt, girl! Give it to me before I come over there and rip it from your soft, frail body!~ [OH81701] */
  IF ~~ THEN EXTERN ~OHRJADEN~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #81713 /* ~Hmph!~ [OH81713] */
  IF ~~ THEN EXTERN ~OHRJADEN~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #81717 /* ~Shut up, little man. I deserve the belt. I delivered the killing blow to the lizardfolk chieftain, and I kicked over the cauldron of foul poison before everyone was dropped into it! I'm the reason everyone always survives, but your memories always fall short!~ [OH81717] */
  IF ~~ THEN EXTERN ~OHRCLESS~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #81736 /* ~Shut up! SHUT UP! SHUT YOUR HEAD HOLE, LITTLE MAN! YOU'RE DEAD! DEAD!~ [OH81736] */
  IF ~~ THEN DO ~AddexperienceParty(16000)
SetGlobal("OHR_CLESS_PLOT","global",4)
StartCutSceneMode()
StartCutScene("ohrcut13")
~ JOURNAL #81754 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and I intervened in helping them decide who should retain the belt. Unfortunately, my decision resulted in one of them going off the deep end and assaulting me.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #81745 /* ~Haha! Everything's coming up HOJAR!~ [OH81745] */
  IF ~~ THEN DO ~AddexperienceParty(16000)
SetGlobal("OHR_CLESS_PLOT","global",6)
StartCutSceneMode()
StartCutScene("ohrcut15")
~ JOURNAL #81754 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and I intervened in helping them decide who should retain the belt. Unfortunately, my decision resulted in one of them going off the deep end and assaulting me.~ */ EXIT
  IF ~~ THEN EXTERN ~OHRDALTN~ 5
END
