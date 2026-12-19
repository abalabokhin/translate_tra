// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAMEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAMEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 4 3 2 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7275 /* ~I will not remain like this! I will not "present a more wholesome image," nor will I acknowledge this form in any way! I will not be this way for long!~ */
  IF ~~ THEN REPLY #7276 /* ~And exactly WHAT is wrong with my "manner"?~ [EDWINW49] */ GOTO 1
  IF ~~ THEN REPLY #7277 /* ~You... well, the way you walk about, some might think you were... of little moral fiber. You should present a more wholesome image if you are to remain like this.~ */ GOTO 1
  IF ~~ THEN REPLY #7278 /* ~Very well then, but if we get too close to the docks, you might find the less upstanding members of society getting more... familiar than you would like.~ */ DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 4.0 4.1
  SAY #7274 /* ~Edwin, you should learn to walk a little more dignified... carry yourself in a better manner.~ [NALIA57] */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #7279 /* ~(When the time comes, I must kill her first. Slowly, but first.)~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 3 // from:
  SAY #9015 /* ~That would be a mistake on your part! I'll not tolerate your ultimatums!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~ReputationGT(LastTalkedToBy,8)
~ THEN BEGIN 4 // from:
  SAY #10633 /* ~I see laying with you has done nothing to increase your aptitude for discourse. Very well, waela karliik, drown in your silence if you must.~ */
  IF ~~ THEN REPLY #10634 /* ~You there, you are certainly on your way to visit the temple of the Morninglord. I would ask your service for a time, in exchange for the favor of the temple.~ */ DO ~ReputationInc(-1)
~ GOTO 1
  IF ~~ THEN REPLY #10635 /* ~Hmm, I am sure you have heard of the revolting illithids. I understand on the surface they are referred to as "mind flayers." An apt name for devourers of the mind.~ */ DO ~ReputationInc(-1)
~ GOTO 1
  IF ~~ THEN REPLY #10636 /* ~Meet me at the temple of Lathander, and we shall discuss this further. I must prepare the faithful for what must be done. Come soon.~ */ DO ~ReputationInc(-1)
Shout(99)
Enemy()
~ EXIT
END
