// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPFARM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPFARM01~

IF ~Global("KeepPlot","GLOBAL",8)
~ THEN BEGIN 0 // from:
  SAY #40581 /* ~<PRO_LADYLORD> <CHARNAME>! You're here t' protect folks like us... we were assured that the dikes would be fixed, so there'd be no more floods!~ */
  IF ~~ THEN EXTERN ~KPFARM03~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #40585 /* ~Need <PRO_HISHER> help?! We demand <PRO_HISHER> help! You want to be our <PRO_LADYLORD>, then you need to fix this problem!~ */
  IF ~~ THEN EXTERN ~KPFARM02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #40594 /* ~You're... very generous, my <PRO_LADYLORD>. That will go a long way towards restoring things to the way they were.~ */
  IF ~~ THEN EXTERN ~KPFARM02~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #40604 /* ~Indeed. I do not think Lord de'Arnise himself would have been as generous to his people...~ */
  IF ~~ THEN EXTERN ~KPFARM04~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #40609 /* ~Bah! What I would not give to have Lord de'Arnise back amongst us! At least he was a fair man who treated us well!~ */
  IF ~~ THEN EXTERN ~KPFARM03~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #40612 /* ~That's it! We've had enough of your tyranny, <PRO_LADYLORD> <CHARNAME>!~ */
  IF ~~ THEN EXTERN ~KPFARM03~ 4
END

IF ~~ THEN BEGIN 6 // from:
  SAY #40626 /* ~What?! This is an outrage!~ */
  IF ~~ THEN EXTERN ~KPFARM03~ 5
END

IF ~~ THEN BEGIN 7 // from:
  SAY #40633 /* ~Hardly! We've been left with plenty to try an' come up with on our own!~ */
  IF ~~ THEN EXTERN ~KPFARM04~ 1
END

IF ~~ THEN BEGIN 8 // from:
  SAY #40635 /* ~That's it?! That's all you're going to give us?! That will barely cover any of the expense!~ */
  IF ~~ THEN EXTERN ~KPFARM03~ 7
END
