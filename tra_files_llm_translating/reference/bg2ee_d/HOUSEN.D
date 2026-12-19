// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOUSEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOUSEN~

IF ~~ THEN BEGIN 0 // from:
  SAY #7404 /* ~Why does the king protest? His forests are pilfered, leaving just hills and scrub, but what loss is it? How can it be of value when it was never put to use?~ */
  IF ~~ THEN REPLY #7406 /* ~Why do you stare so, Cernd? No doubt you are to laugh at my predicament, so get it over with!~ [EDWINW43] */ GOTO 1
  IF ~~ THEN REPLY #7407 /* ~Flail of Ages +3~ */ GOTO 1
  IF ~~ THEN REPLY #7408 /* ~(There is an insult in there somewhere, I am certain. Would that I could stop time and kill them ALL first.)~ */ DO ~Shout(1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #7405 /* ~Flail +2~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #7409 /* ~Ardulia's Fall +1~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9256 /* ~I'm open to all creative muses. Lately, I've been working on a turnip peeler. A magical device, of course, designed to peel a hundred turnips per minute. I'm really quite close to a breakthrough. Naturally, however, it does cost well over 100 gold pieces per day to run. But think of the uses!~ [JANJAN58] */
  IF ~~ THEN EXIT
END
