// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPGITH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPGITH~

IF ~~ THEN BEGIN 0 // from:
  SAY #45939 /* ~The githyanki demand! You have the relic of holies!~ [SIMYAZ15] */
  IF ~~ THEN EXTERN ~PPSAEM3~ 49
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45941 /* ~Understand! We see all that you do! Say mon HaVaran, you have trespassed and taken what is not yours!~ */
  IF ~~ THEN EXTERN ~PPSAEM3~ 50
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45943 /* ~Your name will be spoken with blades for tongues! You took the relic of holies! We will follow as we must!~ */
  IF ~~ THEN EXTERN ~PPSAEM3~ 51
END

IF ~~ THEN BEGIN 3 // from:
  SAY #45946 /* ~That is the intent! Inside and out!~ */
  IF ~~ THEN REPLY #45947 /* ~Just a minute, here! I protest!~ */ EXTERN ~PPSAEM3~ 53
  IF ~~ THEN REPLY #45948 /* ~Search if you must. We delay our journey needlessly!~ */ EXTERN ~PPSAEM3~ 53
  IF ~~ THEN REPLY #45949 /* ~I will not have anyone going through my possessions!~ */ EXTERN ~PPSAEM3~ 53
END

IF ~~ THEN BEGIN 4 // from:
  SAY #45957 /* ~The blade belonging to the githyanki is aboard! Detection does not lie! All will perish for this insult!~ */
  IF ~~ THEN EXTERN ~PPSAEM3~ 57
END

IF ~~ THEN BEGIN 5 // from:
  SAY #45959 /* ~Examples must be set! None must tempt such a crime again! Destroy them all!~ */
  IF ~~ THEN EXTERN ~PPSAEM3~ 58
END

IF ~Global("flee","LOCALS",1)~ THEN BEGIN 6 // from:
  SAY #56653 /* ~Sahuagin? I did not anticipate this. Back to the ship!~ [SIMYAZ14] */
  IF ~~ THEN DO ~ApplySpell(Myself,DRYAD_TELEPORT)~ EXIT
END
