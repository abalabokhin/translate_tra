// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPLDR01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPLDR01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #58610 /* ~Wot's 'is? Look now, boys... looks like we've some volunteers to do some rowin' on the ships, aye?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #58611 /* ~So how about it, <PRO_GIRLBOY>? Ye goin' to come an' be a slave quietly, or do we have t' rough ye up a bit, hm?~ */
  IF ~~ THEN REPLY #58612 /* ~Let me think for a moment. Ummmm... no thanks.~ */ GOTO 2
  IF ~~ THEN REPLY #58613 /* ~Maybe you could just back off now and leave with your lives, scum.~ */ GOTO 2
  IF ~~ THEN REPLY #58614 /* ~I'm not looking for any trouble.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #58615 /* ~So be it. This one'll make us a fine slave, boys... take <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #58616 /* ~Well, ye've found it now, haven't ye? Enough yap, take <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
