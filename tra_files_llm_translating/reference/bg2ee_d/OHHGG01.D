// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHGG01.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHGG01~

IF ~  Global("OHH_mummyattack","OH7100",1)
~ THEN BEGIN 0 // from:
  SAY #83385 /* ~Beware, <PRO_RACE>. Touch nothing beyond this room. Nan Kung Chi will destroy you for your trespasses soon enough. But his wrath towards those who would defile his resting place will be amplified threefold.~ */
  IF ~~ THEN REPLY #83386 /* ~I'll bear that in mind.~ */ EXTERN ~HEXXATJ~ 412
  IF ~~ THEN REPLY #83388 /* ~One fold is one fold too many for my tastes. But thanks for the warning.~ */ DO ~SetGlobal("OH_mummyattack","OH7100",2)
~ EXIT
  IF ~~ THEN REPLY #83389 /* ~You fear your master's wrath. You should fear mine.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #83391 /* ~You won't live to feel the master's fury!~ */
  IF ~~ THEN DO ~SetGlobal("OH_mummyattack","OH7100",2)
Enemy()
Shout(66)
~ EXIT
END
