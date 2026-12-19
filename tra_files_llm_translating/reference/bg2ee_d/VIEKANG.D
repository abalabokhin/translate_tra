// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VIEKANG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VIEKANG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 8 even though they appear after this state */
~OR(2)
!See(Player1)
!Range(Player1,30)
NumTimesTalkedToLT(5)~ THEN BEGIN 0 // from:
  SAY #62060 /* ~Get away from me. Please. I don't want anyone hurt.~ */
  IF ~~ THEN REPLY #62061 /* ~I don't think I like being threatened, actually.~ */ GOTO 1
  IF ~~ THEN REPLY #62062 /* ~You seem rather grim... what's the problem?~ */ GOTO 2
  IF ~~ THEN REPLY #62063 /* ~You think you could hurt me? Hah!~ */ GOTO 3
  IF ~~ THEN REPLY #62064 /* ~All right, I'll leave you be.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #62065 /* ~I'm not threatening you, dear <MANWOMAN>. I just... I just seem to attract trouble, is all. The kind of trouble you don't want to be a part of, believe you me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #62066 /* ~I wish I could talk about it. It's nothing you would understand. Just... just leave me be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #62067 /* ~You'd be surprised. But I've no intention of hurting you... things just happen around me. They don't call me the Lightning Rod for nothing, heh...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #62068 /* ~Thank you. I just want to... to forget what I am. You wouldn't understand.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 8 even though they appear after this state */
~OR(2)
!See(Player1)
!Range(Player1,30)
NumTimesTalkedTo(5)~ THEN BEGIN 5 // from:
  SAY #62069 /* ~Look, I said I wanted to be left alone! Why can't you... oh... oh NO! NOT AGAIN!~ */
  IF ~~ THEN DO ~SetGlobal("ViekangSeesPC","LOCALS",1)
DialogInterrupt(FALSE)
DisplayStringHead(Myself,28250)
ApplySpell(Myself,VIEKANG_LIGHTNING)~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 8 even though they appear after this state */
~See(Player1)
Range(Player1,30)~ THEN BEGIN 6 // from:
  SAY #62070 /* ~What... no! No! A Bhaalspawn? Here?!~ */
  IF ~~ THEN REPLY #62071 /* ~Slow down... just who are you?~ */ GOTO 7
  IF ~~ THEN REPLY #62072 /* ~How do you know what I am?! Speak!~ */ GOTO 7
  IF ~~ THEN REPLY #62073 /* ~I mean you no harm, sir...~ */ GOTO 7
  IF ~~ THEN REPLY #62074 /* ~If you're another hunter, I swear I'll cut you open!~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1 6.2 6.3 8.0
  SAY #62075 /* ~No, no! Not after all this time! I won't... ah... AHHH, NOT AGAIN!~ */
  IF ~~ THEN DO ~DialogInterrupt(FALSE)
DisplayStringHead(Myself,28250)
ApplySpell(Myself,VIEKANG_LIGHTNING)~ EXIT
END

IF WEIGHT #0 ~Global("Attacked","LOCALS",1)~ THEN BEGIN 8 // from:
  SAY #62076 /* ~Hunters, here?! No!~ */
  IF ~~ THEN GOTO 7
END
