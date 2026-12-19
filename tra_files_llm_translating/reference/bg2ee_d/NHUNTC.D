// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NHUNTC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NHUNTC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #937 /* ~An oil painting of a troll. The work is amateurish at best.

STATISTICS:

Weight: 0~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #938 /* ~An oil painting of a djinn. The work is amateurish at best.

STATISTICS:

Weight: 0~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6319 /* ~Since you put it like that, I'm on my way. It's only a simple theft, after all.~ */
  IF ~~ THEN JOURNAL #7090 /* ~Allies recruited for the struggle against Bodhi

I asked Aran Linvail for the help of the Shadow Thieves against Bodhi, but he does not trust me enough, and the guild is too weak to give me any aid. His decision is certainly final.~ */ EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 3 // from:
  SAY #9147 /* ~They could write a book about you. "Irritable Dwarven Responses," they'd call it. It would be a bestseller amongst the smelly-old-drunk market. What say you?~ */
  IF ~~ THEN EXIT
END
