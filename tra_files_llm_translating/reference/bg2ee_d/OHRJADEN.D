// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRJADEN.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRJADEN~

IF ~~ THEN BEGIN 0 // from:
  SAY #81664 /* ~There was PLENTY of treasure in there, and if you hadn't awoken the basilisk, we'd still be able to get it.~ [OH81664] */
  IF ~~ THEN EXTERN ~OHRALDUN~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #81669 /* ~And you knocked out half the tomb's support pillars doing it, dropping a few tons of rock onto all those magical weapons. This disaster is your fault!~ [OH81669] */
  IF ~~ THEN EXTERN ~OHRDALTN~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #81689 /* ~No! We agreed it would be mine! Stay back, you belligerent dwarf!~ [OH81689] */
  IF ~~ THEN EXTERN ~OHRCLESS~ 10
END

IF ~~ THEN BEGIN 3 // from:
  SAY #81702 /* ~Cless, keep him away from me! He can't have the belt; we had an agreement!~ [OH81702] */
  IF ~~ THEN EXTERN ~OHRCLESS~ 10
END

IF ~~ THEN BEGIN 4 // from:
  SAY #81714 /* ~The belt was in my family for generations. It's magically attuned to our bloodline! I can use it in ways no other person could. Plus, we already agreed I would get the belt and everyone else would share the rest of the tomb's treasure.~ [OH81714] */
  IF ~~ THEN EXTERN ~OHRDALTN~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #81725 /* ~What does it DO? What DOESN'T it do?! Oh, the things it does.~ [OH81725] */
  IF ~~ THEN EXTERN ~OHRALDUN~ 4
END

IF ~~ THEN BEGIN 6 // from:
  SAY #81730 /* ~Yes! YES! Ahahahahahahahahaha, I win! I'm the winner! Take that, you bulbous-nosed grump!~ [OH81730] */
  IF ~~ THEN DO ~AddexperienceParty(16000)
SetGlobal("OHR_CLESS_PLOT","global",3)
StartCutSceneMode()
StartCutScene("ohrcut12")
~ JOURNAL #81754 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and I intervened in helping them decide who should retain the belt. Unfortunately, my decision resulted in one of them going off the deep end and assaulting me.~ */ EXIT
  IF ~~ THEN EXTERN ~OHRALDUN~ 5
END

IF ~~ THEN BEGIN 7 // from:
  SAY #81741 /* ~No! That belt belongs to my family, my bloodline! Give it to me or I'll rip it from your dead... your... d-dea... argghhhh!~ [OH81741] */
  IF ~~ THEN DO ~AddexperienceParty(16000)
SetGlobal("OHR_CLESS_PLOT","global",5)
StartCutSceneMode()
StartCutScene("ohrcut14")
~ JOURNAL #81754 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and I intervened in helping them decide who should retain the belt. Unfortunately, my decision resulted in one of them going off the deep end and assaulting me.~ */ EXIT
END
