// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCHALC.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCHALC~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27519 /* ~It is said that fortune favors the brave. Let us see if you possess the courage of true heroes.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27520 /* ~The prize you seek is contained in one of these six chests. The others hold only death. Choose... if you dare.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("csGBrdEx")
~ EXIT
END
