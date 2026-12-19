// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLFARM06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLFARM06~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #37092 /* ~I shoulda headed north instead of hiding around here. You spotted me clear as day. You're too bright to be Metrich's men... are you hired swords sent to kill us off?~ */
  IF ~~ THEN REPLY #37094 /* ~What grievance have you with the baron? I was told he has been attacked.~ */ GOTO 3
  IF ~~ THEN REPLY #37095 /* ~I am supposed to move you, not necessarily kill you. I will do what I must.~ */ GOTO 1
  IF ~~ THEN REPLY #37096 /* ~I was sent to restore order, and your death will help. All squatters will be terminated.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #37097 /* ~As do I. Why should I be any different than you? Oh, that's right. I'm poor, so I must be a brigand. Do you even care what has been really going on here?~ */
  IF ~~ THEN REPLY #37098 /* ~And what, exactly, has been going on? I was told only of attacks on the baron's men.~ */ GOTO 3
  IF ~~ THEN REPLY #37099 /* ~No. I have my orders.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.1
  SAY #37100 /* ~We will fight! We fought the baron's tyranny, and we'll fight you too! We have nothing else we can do!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.0
  SAY #37103 /* ~Oh, we attacked his men when they burned our fields! Lanka won't even acknowledge it happened. She's not the woman she once was.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #37105 /* ~Baron Metrich took over just recently. He's been trying to run us out, preferring private hunting grounds to our farms. He's taxed, burned, and raided! ~ */
  IF ~~ THEN DO ~IncrementGlobal("BaronExposed","GLOBAL",1)~ UNSOLVED_JOURNAL #55560 /* ~Paladin stronghold duties: Baron not what he seems?

I have spoken with Moreno, a hostile young man that claims the baron only took control of this land recently. Perhaps it is not the "squatters" that are attempting to steal the land.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #37110 /* ~I'd be at the meeting now, but the baron's men have orders to kill me on sight... don't like me organizing people. I was surprised to find the Order siding with him.~ */
  IF ~~ THEN REPLY #37111 /* ~It seems we have been given only half the story. I will discuss this at the meeting.~ */ GOTO 6
  IF ~~ THEN REPLY #37112 /* ~It is not my decision to make. I will side with the group I have been told to support.~ */ GOTO 7
  IF ~~ THEN REPLY #37113 /* ~It's not surprising. You are probably lying to protect yourself, and I will believe no more.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #37115 /* ~Discuss it until you're blue in the face. We'll continue to fight. We will oust this pretender. Violent talk, but there is little left we can do.~ */
  IF ~~ THEN DO ~EscapeArea()
SetGlobal("FarmerFight","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1 5.2
  SAY #37117 /* ~Then we shall be on opposite sides when the inevitable confrontation happens. I had hoped for more, but it is obvious we must take care of ourselves.~ */
  IF ~~ THEN DO ~EscapeArea()
SetGlobal("FarmerFight","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #37652 /* ~We'll fight you! Here and now if we have to! ~ */
  IF ~~ THEN EXTERN ~PLFARM04~ 8
END

IF ~~ THEN BEGIN 9 // from:
  SAY #37653 /* ~But we can win! We...~ */
  IF ~~ THEN EXTERN ~PLFARM04~ 9
END

IF ~~ THEN BEGIN 10 // from:
  SAY #37673 /* ~What Brunson is trying to say is, thanks for killing that son of a bi...~ */
  IF ~~ THEN EXTERN ~PLFARM05~ 11
END
