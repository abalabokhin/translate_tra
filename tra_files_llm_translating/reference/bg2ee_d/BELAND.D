// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BELAND.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BELAND~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 12 11 10 even though they appear after this state */
~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #2516 /* ~You were watching over Dynaheir? Is she trapped here too?~ */
  IF ~~ THEN REPLY #2524 /* ~Reconsider! I will rage as never before, and those in my path will fall left, right, and 'round the back! Dynaheir is... she is dead, and I will not rest...~ */ GOTO 3
  IF ~~ THEN REPLY #2525 /* ~If anything, I shall be even more single-minded in my focus! Minsc is Minsc, and it shall always be so. Come, Boo, we are among friends again!~ */ GOTO 8
  IF ~~ THEN REPLY #2526 /* ~Join with me, but you better serve me better than you did Dynaheir.~ */ DO ~TakePartyGold(1)
~ GOTO 7
END

IF WEIGHT #4 /* Triggers after states #: 12 11 10 even though they appear after this state */
~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #2517 /* ~I will leave you here if you do not compose yourself at once.~ */
  IF ~~ THEN REPLY #2527 /* ~Stand by my side, and our enemies will answer for what they have done.~ */ GOTO 8
  IF ~~ THEN REPLY #2528 /* ~Your very being here shows you are weak. I will leave you where you are.~ */ GOTO 5
  IF ~~ THEN REPLY #2529 /* ~I will release you, Minsc, but I think it best that we part ways. I've troubles of my own that must take precedence over your cause. ~ */ DO ~TakePartyGold(1)
~ GOTO 7
END

IF WEIGHT #5 /* Triggers after states #: 12 11 10 even though they appear after this state */
~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #2518 /* ~We must maintain our heads if we are to exit here alive.~ */
  IF ~~ THEN REPLY #2530 /* ~Come, we must go now. Yes, Minsc and Boo and you, together again. Beware villains! I will force justice down your evil, evil throats!~ */ GOTO 5
  IF ~~ THEN REPLY #2531 /* ~You are filth... that I called friend! Do not make me add your ass to the kicking list! I would do so reluctantly, but I will do it! Choose your path now!~ */ GOTO 5
  IF ~~ THEN REPLY #2532 /* ~You are quite clearly insane. You shall stay right here.~ */ DO ~TakePartyGold(1)
~ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.0 8.0
  SAY #2519 /* ~Dynaheir? Is she trapped here as well? I have not seen her.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2520 /* ~I will leave you here if you do not compose yourself.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.0 2.1
  SAY #2521 /* ~We must maintain our heads if we are to exit here alive.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #2522 /* ~Dynaheir? Was she trapped here as well?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2 1.2 2.2 3.0 8.2
  SAY #2523 /* ~I will leave you behind if you do not gain control of yourself.~ */
  IF ~~ THEN DO ~OpenDoor("DR0600")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.1 1.0
  SAY #2533 /* ~I shall try and release you, but I don't know how your cage opens.~ */
  IF ~~ THEN REPLY #2536 /* ~We've grown weary of this escapade. We've decided not to go to the tomb.~ */ GOTO 3
  IF ~~ THEN REPLY #2537 /* ~We hear your protest, Korgan. Don't worry. Let us go to the tomb.~ */ GOTO 9
  IF ~~ THEN REPLY #2538 /* ~Dragon Rain~ */ DO ~TakePartyGold(1)
~ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #6249 /* ~Quit your blubbering! We were attacked and had to defend ourselves.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #6250 /* ~It was all an illusion! These are paladins and knights of the Most Noble Order of the Radiant Heart. I know this man, Ajantis. He was a noble man, but now is dead by our hand.~ */
  IF ~~ THEN DO ~OpenDoor("DR0600")
~ EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 11 // from:
  SAY #6251 /* ~As did I, Anomen. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 12 // from:
  SAY #9301 /* ~Then we must give testimony to the courts. Come, I shall be at your side.~ */
  IF ~~ THEN EXIT
END
