// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNWAR07.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNWAR07~

IF ~NumTimesTalkedTo(0)
Global("TalkedDedral","ar0329",0)~ THEN BEGIN 0 // from:
  SAY #39226 /* ~Intruders! Disable the guillotines! I need to come through!~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1332.955])
TriggerActivation("Guillotine1",TRUE)
TriggerActivation("Guillotine2",TRUE)
SetGlobal("TalkedDedral","ar0329",1)
DestroySelf()~ EXIT
END

IF ~Global("TalkedDedral","ar0329",1)~ THEN BEGIN 1 // from:
  SAY #39229 /* ~You've walked right into our web, fool! Take no prisoners! We must protect Aran!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
