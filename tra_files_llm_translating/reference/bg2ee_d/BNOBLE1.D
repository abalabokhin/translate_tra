// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BNOBLE1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BNOBLE1~

IF ~NumTimesTalkedTo(0)
!Dead("diana")
!StateCheck("diana",STATE_SLEEPING)
~ THEN BEGIN 0 // from:
  SAY #26280 /* ~Oh, look, my dear... it is a commoner, trying to speak to us.~ */
  IF ~~ THEN EXTERN ~BNOBLE2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #26285 /* ~But... but darling, it is so fun to make light of the peasantry.~ */
  IF ~~ THEN EXTERN ~BNOBLE2~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #26287 /* ~*sigh* Very well. My... apologies... commoner. Your smell offends me almost as much as your demeanor, but as a noble, I must learn to tolerate both. Now go away.~ */
  IF ~~ THEN EXTERN ~BNOBLE2~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #26292 /* ~How should I know, my dear Lady Diana? *sniff* These commoners all look alike to me.~ */
  IF ~~ THEN EXTERN ~BNOBLE2~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #26295 /* ~You are a brave, brave soul, my sweet.~ */
  IF ~~ THEN EXTERN ~BNOBLE2~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #26298 /* ~Not at all, not at all. Now do send the smelly peasant away, yes?~ */
  IF ~~ THEN EXTERN ~BNOBLE2~ 6
END

IF ~True()
~ THEN BEGIN 6 // from:
  SAY #26300 /* ~I... I'm sorry. Are you addressing us again? Do go away.~ */
  IF ~~ THEN EXIT
END
