// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VAMPIRE1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VAMPIRE1~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #11903 /* ~Ah, excellent. I see I am to be provided fresh blood, for once.~ */
  IF ~~ THEN DO ~SetGlobal("StartingDialogue","LOCALS",1)~ EXTERN ~IRETHF03~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #11906 /* ~We shall see, shall we not? Come, my captor has fed me nothing but the lifeless, and I hunger.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #11908 /* ~I am given little choice, my succulent mortal. I am imprisoned here to serve the task of guardian. You shall proceed no further.~ */
  IF ~~ THEN REPLY #11909 /* ~You are a prisoner here? Why not help me, and we can escape together?~ */ GOTO 3
  IF ~~ THEN REPLY #12615 /* ~You are a slave? Ha ha ha! Obviously, I have nothing to worry about!~ */ GOTO 5
  IF ~~ THEN REPLY #12617 /* ~How is it that you came to be imprisoned here, vampire? ~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #12132 /* ~There is no escape, foolish one. And I am afraid you are far too tasty a meal for me to pass up.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #12134 /* ~Really? Well, I am impressed. Fortunately, all your work has left you a physique which has stirred my hunger. ~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #12616 /* ~Better a slave than a slave's dinner, as you shall find out quickly enough!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #12618 /* ~Indeed, Irenicus is powerful. I would kill him if I could, for he feeds me nothing but scraps and corpses. Come, mortal, and let me feast upon the fresh blood of the living!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #52387 /* ~Already am I dead, thief. Join me in darkness...~ */
  IF ~~ THEN EXTERN ~IRETHF03~ 1
END
