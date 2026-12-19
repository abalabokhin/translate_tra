// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : QUAYLP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~QUAYLP~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #15849 /* ~Mrs. Harrold~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #15850 /* ~Fearghus~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #15851 /* ~Fearghus~ */
  IF ~~ THEN REPLY #15852 /* ~Announcer~ */ DO ~~ GOTO 3
  IF ~~ THEN REPLY #15853 /* ~Announcer~ */ DO ~~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15854 /* ~Gah! Must Arnolinus being disturbed at every opportunity?! What is it you being wanting? ~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #15855 /* ~Beggar~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END
