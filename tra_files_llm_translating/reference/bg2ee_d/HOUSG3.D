// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOUSG3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOUSG3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7445 /* ~Mana Bow +4~ */
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7450 /* ~Tuigan Bow +1~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7451 /* ~I haven't seen Edwin, but I'll be watching for him.~ */ GOTO 2
  IF ~~ THEN REPLY #7452 /* ~Tansheron's Bow +3~ */ GOTO 3
  IF ~~ THEN REPLY #7453 /* ~Traitors! Traitorous filth! Of all the low-down, double-dealing, twisted, and perverted betrayals! I WILL MAKE YOU PAY! DO YOU HEAR ME?! I WILL MAKE YOU PAY!~ */ GOTO 3
  IF ~~ THEN REPLY #7454 /* ~It draws to a close, Edwin. Let your friends applaud. You've tempted the cold touch of fate once too often. The comedy is over; your day is done.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7446 /* ~Reward, eh? That's Edwin right there... the woman. Now that I've done a good turn, it's time to show me the money.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7447 /* ~If I should happen across this "Edwin," I'll be sure to seek you out and let you know where he is.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 0.3
  SAY #7448 /* ~Shortbow +2~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.4
  SAY #7449 /* ~Fantastic? Edwin is standing right here, disguised as a woman. Don't be fooled, it's him.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #7455 /* ~Composite Longbow +2~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9260 /* ~Exactly! You've got a knack for logical thinking, Yoshi. You could go far in the service of Gond. ~ */
  IF ~~ THEN EXIT
END
