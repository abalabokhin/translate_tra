// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PROST4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PROST4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 7 6 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #8268 /* ~Cloak of Fear~ */
  IF ~~ THEN REPLY #8274 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #8275 /* ~Repulsing Undead~ */ GOTO 2
  IF ~Gender(LastTalkedToBy,MALE)
~ THEN REPLY #8276 /* ~Spell Deflection~ */ GOTO 3
  IF ~Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #8277 /* ~Fire Shield Red~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8269 /* ~Today, however, I fear the current nature of my duty bars me from letting anyone slip by unquestioned. So please, what brings you to this place?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8270 /* ~Iron Skins~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8271 /* ~Magic Resistance~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8272 /* ~Righteous Magic~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8273 /* ~Spell Turning~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #8278 /* ~~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 7 // from:
  SAY #9102 /* ~Nalia~ */
  IF ~~ THEN EXIT
END
