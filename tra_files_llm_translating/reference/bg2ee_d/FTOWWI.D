// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOWWI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOWWI~

IF ~Global("kaishas1","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21234 /* ~I see. And what would I be paid for performing such a service for you?~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("KAROUG")
RandomNum(3,1)
~ THEN BEGIN 1 // from:
  SAY #21235 /* ~Ah yes, we all arrive at this point eventually. What's in it for you? Well, since this is a rather delicate mission, I have a rather unusual offer for you.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("KAROUG")
RandomNum(3,2)
~ THEN BEGIN 2 // from:
  SAY #21236 /* ~If it does, and Mae'Var proves to be guilty... and of that I have little doubt... then you will have proven yourself to me fully.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("KAROUG")
RandomNum(3,3)
~ THEN BEGIN 3 // from:
  SAY #21237 /* ~At that point, I would offer you the position which poor Mae'Var would be forced to vacate. How about it, <CHARNAME>? Interested in running your own guild house?~ */
  IF ~~ THEN REPLY #21256 /* ~Very well, I'll do as you ask.~ */ GOTO 4
  IF ~~ THEN REPLY #21257 /* ~No, I'm not interested in working for you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #21238 /* ~Why would you not want one of your own men to perform this task?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #21239 /* ~I would like to know more details about this task before I agree to anything.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("KAROUG")
RandomNum(3,1)
~ THEN BEGIN 6 // from:
  SAY #21240 /* ~Mmm. Interesting. Very well... I agree to do as you ask.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("KAROUG")
RandomNum(3,2)
~ THEN BEGIN 7 // from:
  SAY #21241 /* ~No. I've no interest in doing this.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("KAROUG")
RandomNum(3,3)
~ THEN BEGIN 8 // from:
  SAY #21242 /* ~You are interested in acquiring more than the simple goodwill of the Shadow Thieves, I see. I do not blame you... I would feel the same way.~ */
  IF ~~ THEN EXIT
END
