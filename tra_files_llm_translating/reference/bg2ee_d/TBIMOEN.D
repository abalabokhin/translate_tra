// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TBIMOEN.DLG
// source   : data/ee.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TBIMOEN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #39305 /* ~Heya! How are things going? You know, ever since you fought that Sarevok, you're all that the monks back at the keep can talk about.~ [TTIMOE90] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #39307 /* ~Anyway, I'm supposed to teach you about how to use Thief skills, but only after I join your party.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",3)
JoinParty()
~ EXIT
END
