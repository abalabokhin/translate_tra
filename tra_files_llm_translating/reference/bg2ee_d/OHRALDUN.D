// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRALDUN.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRALDUN~

IF ~~ THEN BEGIN 0 // from:
  SAY #81663 /* ~Ye know damn well that we only agreed to such a pact on the condition that there WAS treasure t' be found in that damn tomb!~ [OH81663] */
  IF ~~ THEN EXTERN ~OHRJADEN~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #81665 /* ~Oh, I'm sorry, who thought the statues were so lifelike they simply MUST have been people turned to stone? By Moradin's hammer, how stupid can you get, girlie?~ [OH81665] */
  IF ~~ THEN EXTERN ~OHRDALTN~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #81688 /* ~Slim pickings me arse. That belt is mine!~ [OH81688] */
  IF ~~ THEN EXTERN ~OHRJADEN~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #81716 /* ~I don't know what kind o' tripe that girlie will try to fill yer ears with, but th' agreement was only valid if there was other treasure to be had in th' damn tomb! I deserve the belt more than that manic pixie; I'm a far more talented spellcaster than she is!~ [OH81716] */
  IF ~~ THEN EXTERN ~OHRHOJAR~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #81726 /* ~Useless twit! The belt is enchanted; it allows the wearer t' be shielded from hostile magic. It won't make ye invincible, but it's a far sight better than the ox tail I've been usin' to keep my breeches up! ~ [OH81726] */
  IF ~~ THEN EXTERN ~OHRCLESS~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #81731 /* ~Why, ye insolent little... I'll kill ye for that remark! I'LL KILL YE ALL!~ [OH81731] */
  IF ~~ THEN DO ~AddexperienceParty(16000)
SetGlobal("OHR_CLESS_PLOT","global",3)
StartCutSceneMode()
StartCutScene("ohrcut12")
~ JOURNAL #81754 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and I intervened in helping them decide who should retain the belt. Unfortunately, my decision resulted in one of them going off the deep end and assaulting me.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #81740 /* ~Heh heh, a wise choice. I'll do far more with this belt than ye could ever have imagined! A young thing like you wouldn't know where to get started with some equipment like this.~ [OH81740] */
  IF ~~ THEN DO ~AddexperienceParty(16000)
SetGlobal("OHR_CLESS_PLOT","global",5)
StartCutSceneMode()
StartCutScene("ohrcut14")
~ JOURNAL #81754 /* ~I encountered a group of adventurers known as the Vagrant Blades. They were squabbling over a magical belt of some sort, and I intervened in helping them decide who should retain the belt. Unfortunately, my decision resulted in one of them going off the deep end and assaulting me.~ */ EXIT
  IF ~~ THEN EXTERN ~OHRJADEN~ 7
END
