// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRDALTN.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRDALTN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #81661 /* ~The spike trap ripped MY cloak, so I should get the belt. I'm the one suffering material loss here!~ [OH81661] */
  IF ~~ THEN EXTERN ~OHRCLESS~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #81666 /* ~That cloak was a family heirloom!~ [OH81666] */
  IF ~~ THEN EXTERN ~OHRHOJAR~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #81671 /* ~Says the one who flooded the chamber with clouds of noxious gas. Hojar was half-blind and coughing his lungs out in there!~ [OH81671] */
  IF ~~ THEN REPLY #81672 /* ~Hello there. Am I interrupting?~ */ DO ~SetGlobal("OHR_CLESS_PLOT","global",2)
StartCutSceneMode()
StartCutScene("ohrcut11")
~ EXIT
  IF ~~ THEN REPLY #81674 /* ~Sounds like you need some time to yourself. I'll just be on my way.~ */ DO ~SetGlobal("OHR_CLESS_PLOT","global",2)
StartCutSceneMode()
StartCutScene("ohrcut11")
~ EXIT
  IF ~~ THEN REPLY #81675 /* ~That belt sounds interesting.~ */ DO ~SetGlobal("OHR_CLESS_PLOT","global",2)
StartCutSceneMode()
StartCutScene("ohrcut11")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #81715 /* ~Oh, come off it. That belt is as attuned to you as it is to a rock. Just 'cuz your granddad had it a few seasons doesn't mean it's an heirloom. I deserve the belt because my enchanted cloak was torn and rendered useless while we fled from those hook horrors. I deserve compensation! No, I DEMAND compensation!~ [OH81715] */
  IF ~~ THEN EXTERN ~OHRALDUN~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #81735 /* ~What'd I tell ya? Justice will always prevail! Thanks a pantload, stranger. Life is always in balance: You lose something, and then you gain something!~ [OH81735] */
  IF ~~ THEN DO ~AddexperienceParty(16000)
SetGlobal("OHR_CLESS_PLOT","global",4)
StartCutSceneMode()
StartCutScene("ohrcut13")
~ JOURNAL #81754 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and I intervened in helping them decide who should retain the belt. Unfortunately, my decision resulted in one of them going off the deep end and assaulting me.~ */ EXIT
  IF ~~ THEN EXTERN ~OHRHOJAR~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #81746 /* ~What? WHAT? HE gets the belt, and I'm left with nothing but a ripped cloak? This is unacceptable; it's tantamount to backstabbing! If I won't be compensated in treasure, I'll take it out of your hides!~ [OH81746] */
  IF ~~ THEN DO ~AddexperienceParty(16000)
SetGlobal("OHR_CLESS_PLOT","global",6)
StartCutSceneMode()
StartCutScene("ohrcut15")
~ JOURNAL #81754 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and I intervened in helping them decide who should retain the belt. Unfortunately, my decision resulted in one of them going off the deep end and assaulting me.~ */ EXIT
END
