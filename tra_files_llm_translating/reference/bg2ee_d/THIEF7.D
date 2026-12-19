// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : THIEF7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~THIEF7~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
Global("TalkedToMaeVar","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21738 /* ~Why, hello there. Mmm, if it isn't a new face? How very thrilling.~ */
  IF ~Gender(Player1,MALE)
~ THEN REPLY #21739 /* ~Who are you?~ */ GOTO 1
  IF ~Gender(Player1,FEMALE)
~ THEN REPLY #21742 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #21740 /* ~I need to find Mae'Var. Where is he?~ */ GOTO 3
  IF ~~ THEN REPLY #21741 /* ~Excuse me, I have to be going.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #21743 /* ~Well, the real question here is what is your name, darling? I could tell you that my name is Anishai, but that would prevent me from hearing the delectable tones of your name first.~ */
  IF ~~ THEN REPLY #21744 /* ~My name is <CHARNAME>... pleased to meet you.~ */ GOTO 5
  IF ~~ THEN REPLY #21745 /* ~My name is my own business.~ */ GOTO 6
  IF ~~ THEN REPLY #21746 /* ~Never mind, I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.1
  SAY #21747 /* ~I am called Anishai, my dear. Assassin extraordinaire and Shadow Thief of good standing. You, however, are quite a stranger to me. New, are you? How delightful! What shall I call you?~ */
  IF ~~ THEN REPLY #21748 /* ~You can call me by my name: <CHARNAME>.~ */ GOTO 7
  IF ~~ THEN REPLY #21749 /* ~What I'm called is my own business.~ */ GOTO 8
  IF ~~ THEN REPLY #21750 /* ~Never mind, I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2 5.0 6.0 7.0 8.0
  SAY #21751 /* ~Well, just go down those stairs over there, and you'll find Mae'Var engaged in the business of information extraction. Forcible extraction, that is.~ */
  IF ~Gender(Player1,MALE)
~ THEN REPLY #21752 /* ~Who are you again?~ */ GOTO 1
  IF ~Gender(Player1,FEMALE)
~ THEN REPLY #21753 /* ~Who are you again?~ */ GOTO 2
  IF ~~ THEN REPLY #21754 /* ~Er... thanks. I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.2 2.2 3.2 5.1 6.1 7.1 8.1
  SAY #21755 /* ~Already? How sad.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #21756 /* ~<CHARNAME>... how utterly delicious. I shall recite it over and over to myself in between each of our meetings. Which, I do hope, will not be too far between, hm?~ */
  IF ~~ THEN REPLY #21757 /* ~Uh... could you direct me to Mae'Var?~ */ GOTO 3
  IF ~~ THEN REPLY #21758 /* ~I must be going now.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 1.1
  SAY #21759 /* ~Oooh, I love a man shrouded in mystery. As you wish, my sweet, I shall simply imagine a number of things to call you, each more succulent than the last.~ */
  IF ~~ THEN REPLY #21760 /* ~Er... could you direct me to Mae'Var, perhaps?~ */ GOTO 3
  IF ~~ THEN REPLY #21761 /* ~I'll be leaving now.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 2.0
  SAY #21762 /* ~Well, I am very pleased to meet you, <CHARNAME>. There truly aren't enough fellow sisters in the Shadow Thieves... although we are amongst the very best, aren't we?~ */
  IF ~~ THEN REPLY #21763 /* ~I'd like to know where Mae'Var is, please.~ */ GOTO 3
  IF ~~ THEN REPLY #21764 /* ~Yes, well, I'll be going.~ */ GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #21765 /* ~As you wish. Never let it be said that Anishai pries where she is not wanted. Life is so much longer that way, I find.~ */
  IF ~~ THEN REPLY #21766 /* ~Where will I find Mae'Var?~ */ GOTO 3
  IF ~~ THEN REPLY #21767 /* ~I'll be leaving now.~ */ GOTO 4
END

IF WEIGHT #1 ~NumTimesTalkedTo(0)
Global("TalkedToMaeVar","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #21768 /* ~Mae'Var says that you are to be our newest member. How delightful to see a new face for one... Lin's did tire me so dreadfully. I am Anishai, and I am most pleased to meet you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 14 13 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 10 // from:
  SAY #21769 /* ~We meet again? Oh, this is too precious.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 14 13 even though they appear after this state */
~RandomNum(3,2)
~ THEN BEGIN 11 // from:
  SAY #21770 /* ~I truly believe that Mae'Var has become a bit too big for himself. How very sad... I suppose it is only a matter of time now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 14 13 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 12 // from:
  SAY #21771 /* ~The few missions that Mae'Var has sent me on of late have been so dreadfully boring, alas.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~RandomNum(4,1)
Global("ChurchJob","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #21772 /* ~You collected that thing from the church, did you? I am sure Mae'Var is quite pleased. Zyntris has attempted to get it twice now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~RandomNum(4,1)
Global("EmbarlJob","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #21773 /* ~Embarl was a fool, and an ugly and tiresome one at that. Ah well, one gets what one deserves, yes?~ */
  IF ~~ THEN EXIT
END
