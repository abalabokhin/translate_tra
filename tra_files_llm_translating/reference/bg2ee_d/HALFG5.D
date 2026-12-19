// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HALFG5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HALFG5~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 10 9 8 7 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7881 /* ~Speak then, and tell me exactly what it is you fear is going on here.~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7890 /* ~Speak then, and I shall decide whether to help for free after I know what is going on.~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7891 /* ~Perhaps if there was possibility of loot... Tell me what you believe is going on.~ */ GOTO 2
  IF ~~ THEN REPLY #7892 /* ~I will require much more time if I must do this alone. Here is the grove on your map in case you change your mind. Think about it. Fare ye well for now.~ */ GOTO 3
  IF ~~ THEN REPLY #7893 /* ~Playhouse Deed~ */ GOTO 4
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7894 /* ~I cannot help at this time. I am truly sorry, but I must decline.~ */ GOTO 5
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7895 /* ~This holds no interest for me and neither does your company. Go on your way. ~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7882 /* ~Please, you must see through the briar and realize that reaching the other side will benefit everyone, even if not with cold coins at the front.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7883 /* ~I will listen, though my mind is made up.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7884 /* ~I am not quite sure, but I have suspicions. I will try to tell you what I know of this.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7885 /* ~Yes, I will help as best I can. Join with me, and we shall do what must be done.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7886 /* ~I will participate in this little endeavor, but only so long as there is benefit for me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7887 /* ~I will help as best I can, but I do not wish any more traveling companions. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~~ THEN BEGIN 7 // from:
  SAY #7888 /* ~I cannot help at this time. I am truly sorry, but I must decline.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 8 // from:
  SAY #7889 /* ~This holds no interest for me and neither does your company. Go on your way. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #7896 /* ~You will decide your own path. I will be near the druid grove if you change your mind. Here, I shall mark it on your map. That is all I can do for you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~~ THEN BEGIN 10 // from:
  SAY #9297 /* ~Jon Irenicus~ */
  IF ~~ THEN EXIT
END
