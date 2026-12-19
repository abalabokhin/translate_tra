// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHARTP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHARTP~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #15856 /* ~Beggar~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #15857 /* ~What manner of shop is this?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #15858 /* ~I would like to take a look at your goods.~ */
  IF ~~ THEN REPLY #15859 /* ~~ */ DO ~~ GOTO 4
  IF ~~ THEN REPLY #15860 /* ~Garoll~ */ DO ~~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #15861 /* ~Nothing, I'll be on my way.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #15862 /* ~Well, ye won't being finding Arnolinus bawling like a human brat at yer loss, now.~ */
  IF ~~ THEN DO ~~ EXIT
END
