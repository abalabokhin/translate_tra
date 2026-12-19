// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDTRAP03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDTRAP03~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #50596 /* ~Thhh! The battle has been so long coming! G"lth na dok! I will not be enslaved again!~ */
  IF ~~ THEN REPLY #50597 /* ~What? Wait! We don't have to do this!~ */ GOTO 1
  IF ~~ THEN REPLY #50600 /* ~I will defend myself if I must, githyanki!~ */ GOTO 1
  IF ~~ THEN REPLY #50601 /* ~Finally, a fight worth having! Let's go!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #50602 /* ~The living death must be erased! I fight for a place at the side of Gith! ~ */
  IF ~~ THEN DO ~Enemy()~ SOLVED_JOURNAL #57553 /* ~Victims of imprisonment

I freed a githyanki from a strange crystal I found, but it barely bothered with a few words before attacking. It seemed to want to make up for being imprisoned by battling whomever it could find. If there're any more creatures in this crystal, I hope they are more reasonable.~ */ EXIT
END
