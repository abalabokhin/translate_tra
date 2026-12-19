// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : XANP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~XANP~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #15906 /* ~Nay! Arnolinus is being thinking you an arrogant piece of cracked ore! Arnolinus will nae being dealing with you!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #15907 /* ~Hmmph. Hm. Arnolinus being reluctantly accepting your apology, <PRO_RACE>. Ye may being looking at Arnolinus's armors, but only if ye not being staring too long.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #15908 /* ~Tavern Drunk~ */
  IF ~~ THEN REPLY #15911 /* ~Aha! Maheer thinks you are just the sort of customer he was waiting for. Perhaps you are interested in weaponry? Maheer thinks you are.~ */ DO ~~ GOTO 3
  IF ~~ THEN REPLY #15912 /* ~Tavern Patron~ */ DO ~~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15913 /* ~I take it that you are Maheer?~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #15914 /* ~Tavern Patron~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16678 /* ~You are a slave? Slaves are allowed here?~ */
  IF ~~ THEN DO ~~ EXIT
END
