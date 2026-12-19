// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RANGER1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RANGER1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #19257 /* ~You! You're one of those wizard-folk looking for Valygar, aren't you?!~ */
  IF ~~ THEN REPLY #19258 /* ~No, I'm nothing of the sort!~ */ GOTO 1
  IF ~~ THEN REPLY #19261 /* ~No, I'm nothing of the sort!~ */ GOTO 2
  IF ~~ THEN REPLY #19259 /* ~Valygar who?~ */ GOTO 1
  IF ~~ THEN REPLY #19260 /* ~I'm looking for Valygar, yes, but I'm not interested in a fight.~ */ GOTO 3
  IF ~~ THEN REPLY #19262 /* ~Stand aside and you'll not be hurt.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #19263 /* ~Liar! We'll not allow our employer to be hounded in this manner!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19264 /* ~Well, move on, then! Get out of here!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #19265 /* ~Well, you have one! We'll not allow our friend to be hounded in this manner!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.4
  SAY #19266 /* ~Attack! Attack, quickly!~ */
  IF ~~ THEN EXIT
END
