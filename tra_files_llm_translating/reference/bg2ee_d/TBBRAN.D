// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TBBRAN.DLG
// source   : data/ee.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TBBRAN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #39289 /* ~Greetings and goodwill. I am Branwen, and I follow the ways of Tempus, god of war. I am going to join your party and teach you how to use Cleric abilities.~ [TTBRAN01] */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",3)
JoinParty()
~ EXIT
END
