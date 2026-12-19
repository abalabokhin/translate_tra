// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BUBBLES.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BUBBLES~

IF ~~ THEN BEGIN 0 // from:
  SAY #26338 /* ~Boys, boys! *sigh* Don't fight over me, please!~ [BUBBLE01] */
  IF ~~ THEN EXTERN ~CARBOS~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #26349 /* ~*sigh* Well, fine. Go ahead, then. If that's what you boys have to do.~ */
  IF ~~ THEN DO ~ActionOverride("Carbos",DialogueInterrupt(FALSE))
ActionOverride("Shank",DialogueInterrupt(FALSE))
ActionOverride("Carbos",Attack("Shank"))
ActionOverride("Shank",Attack("Carbos"))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #26355 /* ~You splattered blood on my dress, you ignorant dolt! I'm not going anywhere with you!~ */
  IF ~~ THEN EXTERN ~SHANK~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #26360 /* ~Whatever. I'm out of here.~ */
  IF ~~ THEN EXTERN ~CARBOS~ 5
END
