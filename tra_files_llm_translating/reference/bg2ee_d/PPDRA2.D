// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDRA2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDRA2~

IF ~~ THEN BEGIN 0 // from:
  SAY #45105 /* ~Silence yourself, diminutive one! Do you not hear the howling?! Around on all sides they are!~ [PPDRAD12] */
  IF ~~ THEN EXTERN ~PPTIAX2~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45120 /* ~I would prefer to face the dogs of fire themselves! This Irenicus is surely a tool of the Gibbering Twelve!~ [PPDRAD13] */
  IF ~~ THEN EXTERN ~PPWANEV2~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45126 /* ~DOWN to the dogs! Bad dogs! ~ [PPDRAD14] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut41l")~ UNSOLVED_JOURNAL #5802 /* ~Escaping the asylum

I have set the inmates free and goaded them into turning on Irenicus. They have gone downstairs en masse, and I will have to move quickly to catch up to them. Hopefully this will be enough to defeat the wizard... but I have the feeling this is far, far from over.~ */ EXIT
END
