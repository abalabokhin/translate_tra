// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARTRO03.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARTRO03~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #71364 /* ~Hey, nobody's allowed in here but Gromnir's men!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #71365 /* ~You have about five seconds to slink out of here before I turn my men loose on you!~ */
  IF ~~ THEN REPLY #71368 /* ~I'm sorry... we're not looking for trouble.~ */ GOTO 2
  IF ~~ THEN REPLY #71369 /* ~I go where I want, when I want!~ */ GOTO 3
  IF ~~ THEN REPLY #71370 /* ~Gromnir's days of bullying this town are over!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #71366 /* ~Get moving, then... I'm already counting those five seconds!~ */
  IF ~~ THEN DO ~SetGlobalTimer("SaradushBarracksTimer","GLOBAL",5)~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.2
  SAY #71367 /* ~So that's how you want it? Fine by me! Slaughtering civilians is always fun! ~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~!NumTimesTalkedTo(0)~ THEN BEGIN 4 // from:
  SAY #71371 /* ~I told you to get out of here! You don't listen so good, do you? Maybe a few extra holes in your head will help your hearing!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
