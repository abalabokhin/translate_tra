// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : QCIRC01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~QCIRC01~

IF ~RandomNum(4,1)
!GlobalTimerExpired("CircusEnded","GLOBAL")~ THEN BEGIN 0 // from:
  SAY #58876 /* ~I am very grateful to you for rescuing us from that... that horrible little gnome. He killed so many of us... so casually... it was horrible!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)
!GlobalTimerExpired("CircusEnded","GLOBAL")~ THEN BEGIN 1 // from:
  SAY #58877 /* ~I am very glad that whole ordeal is over! I didn't think it was ever going to end!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)
!GlobalTimerExpired("CircusEnded","GLOBAL")~ THEN BEGIN 2 // from:
  SAY #58878 /* ~Is... is it safe now? Are we free?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
!GlobalTimerExpired("CircusEnded","GLOBAL")~ THEN BEGIN 3 // from:
  SAY #58879 /* ~I... I laughed at Kalah along with everyone else, but... but I never thought it would come to this...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,1)
GlobalTimerExpired("CircusEnded","GLOBAL")~ THEN BEGIN 4 // from:
  SAY #58880 /* ~Quayle has decided to keep the circus going... at least for a while longer. We're going to have to replace everyone who died before we can move on, anyway.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
GlobalTimerExpired("CircusEnded","GLOBAL")~ THEN BEGIN 5 // from:
  SAY #58881 /* ~I'd ask you to play a game or two, my <LADYLORD>, but Quayle says we aren't to cheat you. One has to make a living, you know...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
GlobalTimerExpired("CircusEnded","GLOBAL")~ THEN BEGIN 6 // from:
  SAY #58882 /* ~Business has been pretty good, considering what happened. We should have enough money to leave the city soon...~ */
  IF ~~ THEN EXIT
END
