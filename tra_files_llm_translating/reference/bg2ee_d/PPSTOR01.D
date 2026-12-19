// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPSTOR01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPSTOR01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #47550 /* ~Fresh customers? Good and good. The locals have seen my wares thrice over and are mighty shy with their coin.~ */
  IF ~~ THEN REPLY #47551 /* ~As am I. I'll pass for now. Good day.~ */ GOTO 1
  IF ~~ THEN REPLY #47552 /* ~I'm willing to spend. Let's see what you have.~ */ DO ~StartStore("ppstor01",LastTalkedToBy())~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.1
  SAY #47553 /* ~Bah, come back when you won't waste my time.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)~ THEN BEGIN 2 // from:
  SAY #47554 /* ~You again? Have you coin to spend, or are you just loitering?~ */
  IF ~~ THEN REPLY #47555 /* ~Let's see what you have available.~ */ DO ~StartStore("ppstor01",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #47556 /* ~Just looking for now. I'll leave you be.~ */ GOTO 1
END
