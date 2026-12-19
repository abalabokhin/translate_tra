// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GIRLBE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GIRLBE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 3 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #8192 /* ~With my knighthood, I shall be above the petty concerns of a field officer for the Order. That is where I shall command more respect.~ */
  IF ~~ THEN REPLY #8193 /* ~Becoming a knight seems quite important to you.~ */ GOTO 2
  IF ~~ THEN REPLY #8194 /* ~I'm not in the mood for your complaining. Silence yourself and fall back into line.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #8195 /* ~I pity your father, Gorion, that he would have to put up with such foul moods. I shall leave you to fester.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #8196 /* ~With my knighthood, I shall be above the petty concerns of a field officer for the Order. That is where I shall command more respect.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8197 /* ~Becoming a knight seems quite important to you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 4 // from:
  SAY #9027 /* ~You're a man who looks like he could use a few extra coins. How about I pay you to let me in, and you go get Deril? Good idea? Let's say, oh, 1,000 gold?~ */
  IF ~~ THEN EXIT
END
