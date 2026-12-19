// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SURAAM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SURAAM~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #57750 /* ~At last! Guard duty grows tedious. Let's get down to killing you.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #57759 /* ~Oh, I suppose I should be official about this... uh... You there! All citizens must stay indoors under threat of death. ~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #57772 /* ~The high priestess is being punished for her part in our master's curse. You shall be slain for even thinking to approach her house.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
