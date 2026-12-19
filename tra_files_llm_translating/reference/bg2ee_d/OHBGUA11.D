// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBGUA11.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBGUA11~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #92936 /* ~What's the matter, slaves? Nowhere to go? That whole rebellion thing doesn't look so good now, does it?~ */
  IF ~  Global("OHB_LEOKAS_BRIBE","GLOBAL",5)
~ THEN GOTO 1
  IF ~  GlobalLT("OHB_LEOKAS_BRIBE","GLOBAL",5)
~ THEN DO ~CreateCreature("ohbbrodl",[1530.2240],NW)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #92937 /* ~When reinforcements arrive, you'll be sorry. Then we'll—argh!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohbcut21")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #92939 /* ~When reinforcements arrive, you'll be sorry. Then we'll—~ */
  IF ~~ THEN EXTERN ~OHBBRODL~ 76
END
