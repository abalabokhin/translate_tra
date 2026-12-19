// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARDW01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARDW01~

IF ~Global("Violence","AR5000",0)
Global("StopFighting","AR5000",0)
~ THEN BEGIN 0 // from:
  SAY #71278 /* ~Outsiders ain't welcome in this town... that much is clear!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #71279 /* ~Ye're a stranger here, just like us... what say we teach these boys a lesson?~ */
  IF ~~ THEN REPLY #71288 /* ~I don't think violence is the answer here.~ */ GOTO 5
  IF ~~ THEN REPLY #71289 /* ~I don't want to get involved.~ */ GOTO 3
  IF ~~ THEN REPLY #71290 /* ~I'm sick of this town's attitude... let's teach them a lesson!~ */ GOTO 2
  IF ~~ THEN REPLY #73881 /* ~The real enemy is outside the gates, remember? You better stop this childish bickering before I lose my temper!~ */ EXTERN ~SARBUL01~ 6
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #71291 /* ~C'mon, lads! It's smashin' time!~ */
  IF ~~ THEN DO ~SetGlobal("Violence","AR5000",1)
ActionOverride("sarbul01",Enemy())
ActionOverride("sarbul02",Enemy())
ActionOverride("sarbul03",Enemy())~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #71292 /* ~I don't know how much more guff I can take from those lanky long-shanks.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Violence","AR5000",2)~ THEN BEGIN 4 // from:
  SAY #71293 /* ~They got what was coming to them, didn't they?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #73871 /* ~That's the only answer these tallfolk understand! They won't give us no peace!~ */
  IF ~~ THEN EXTERN ~SARBUL01~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #73872 /* ~We didn't bring trouble to this town... so quit treatin' us like we did!~ */
  IF ~~ THEN REPLY #73873 /* ~Like it or not, we're all in this siege together. Can't you just put aside your differences?~ */ GOTO 8
  IF ~~ THEN REPLY #73874 /* ~I'm done arguing! Clear the streets or I start cracking heads!~ */ EXTERN ~SARBUL01~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #73875 /* ~This <PRO_RACE> is a Bhaalspawn? Look, brawling in the streets is one thing, but none of us is looking to get killed. Come on, lads... you heard the <PRO_MANWOMAN>. Let's clear out.~ */
  IF ~~ THEN DO ~AddXP2DA("PLOT27A")
SetGlobal("StopFighting","AR5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #73876 /* ~It ain't that simple. Either pick a side or clear out... sooner or later, this is gonna get ugly.~ */
  IF ~~ THEN EXTERN ~SARBUL01~ 7
END
