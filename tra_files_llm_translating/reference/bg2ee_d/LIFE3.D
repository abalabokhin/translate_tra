// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LIFE3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LIFE3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #11873 /* ~Master! You must hurry! The prisoner will break soon, and you will have the answers that you seek.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #11874 /* ~No, master. I have not had the golem open the cells. He has no key.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #11881 /* ~I beg your forgiveness, master, but did you not leave the cell key at the table in the jailor's room?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #11888 /* ~Thank you, master. I shall return to the prison.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Life03Timer","AR0602",5)
DestroySelf()
~ EXIT
END
