// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OBSSOL03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OBSSOL03~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #33094 /* ~Strangers be wary. This twisted hell shows no mercy to the weak of spirit. I am Ancan, Knight of the Rose.~ */
  IF ~~ THEN REPLY #33097 /* ~Do not worry about my spirit. I am more than capable of handling whatever dangers may be held within these walls.~ */ GOTO 2
  IF ~~ THEN REPLY #33096 /* ~I appreciate your concern, but I'll be going now.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.0 2.2 4.0
  SAY #33098 /* ~Est Sularus Oth Mithas~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #33099 /* ~Your bravery is commendable, but the wiser <PRO_MANWOMAN> often lives long past <PRO_HISHER> more foolhardy comrades. May I offer you a little advice?~ */
  IF ~~ THEN REPLY #33100 /* ~I think not. So long.~ */ GOTO 1
  IF ~~ THEN REPLY #33102 /* ~I always welcome advice.~ */ GOTO 4
  IF ~~ THEN REPLY #33103 /* ~I've never listened to advice before. Why would I start now?~ */ GOTO 1
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 3 // from:
  SAY #33101 /* ~You've returned, and in one piece I see. What do you need of me?~ */
  IF ~~ THEN REPLY #33108 /* ~What does "Est Sularus Oth Mithas" mean?~ */ GOTO 6
  IF ~~ THEN REPLY #33109 /* ~Nothing. So long.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #33104 /* ~Directly north, you will find a room. Within its walls is an oceanic nightmare. Fish that walk as men live there. Be wary if you walk that way.~ */
  IF ~~ THEN REPLY #33105 /* ~Thank you for your advice. So long.~ */ UNSOLVED_JOURNAL #23551 /* ~Inside the planar sphere

Ancan, one of the knights in the sphere, warned me of an oceanic room to the north where "fish walk as men," and that I should be wary if I go there.~ */ GOTO 1
  IF ~~ THEN REPLY #33106 /* ~Anything else?~ */ UNSOLVED_JOURNAL #23551 /* ~Inside the planar sphere

Ancan, one of the knights in the sphere, warned me of an oceanic room to the north where "fish walk as men," and that I should be wary if I go there.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #33107 /* ~Wisdom I hold much of, but I suspect you would rather not sit here for hours listening to my lectures. You are young and have an adventurer's fire in your veins. You are not yet ready for true wisdom.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #33110 /* ~It means "My Honor is My Life" and is an oath that we Knights live with every day of our lives. You would be wise to embrace it yourself. Take care.~ */
  IF ~~ THEN EXIT
END
