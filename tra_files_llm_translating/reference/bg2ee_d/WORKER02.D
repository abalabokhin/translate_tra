// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WORKER02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WORKER02~

IF ~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #30150 /* ~ 'Tis a fine job working for the government. The overseer doesn't bother us... sleeps and drinks, mostly.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #30151 /* ~We've been starting on this building project for the council for sixty-three days now, and we've yet to start digging. Perfect job, isn't it?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #30152 /* ~We're a team... a team, that's what we are... and as long as we stick together, nobody can make us work!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #30154 /* ~If you have a problem, talk to the overseer. No, I don't know where he went... probably sleepin' somewhere.~ */
  IF ~~ THEN EXIT
END
