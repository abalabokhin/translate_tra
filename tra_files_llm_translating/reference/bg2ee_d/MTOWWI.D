// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOWWI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOWWI~

IF ~Global("kaishas1","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21265 /* ~What was it that you wanted me to do again?~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("KAROUG")
RandomNum(3,1)
~ THEN BEGIN 1 // from:
  SAY #21266 /* ~I'd like to know why one of your own men doesn't do it for you. ~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("KAROUG")
RandomNum(3,2)
~ THEN BEGIN 2 // from:
  SAY #21267 /* ~I'm interested in knowing what the reward is for your task.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("KAROUG")
RandomNum(3,3)
~ THEN BEGIN 3 // from:
  SAY #21268 /* ~I'm interested in knowing what the reward is for your task.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("KAROUG")
RandomNum(3,1)
~ THEN BEGIN 4 // from:
  SAY #21269 /* ~No, I haven't.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("KAROUG")
RandomNum(3,2)
~ THEN BEGIN 5 // from:
  SAY #21271 /* ~Aha! It is <CHARNAME>, our good friend returned to us! Excuse me while I rub my hands in anticipation. I trust you have the evidence I am looking for?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 8.0
  SAY #21279 /* ~What are you doing back here, then? You may have been followed by Mae'Var's men. Go back to his guild and find me the proof I need.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 8.1
  SAY #21283 /* ~In Arvoreen's name, I shall do all I can to lead you through these perilous times.~ [MAZZY07] */
  IF ~~ THEN EXIT
END

IF ~Dead("KAROUG")
RandomNum(3,3)
~ THEN BEGIN 8 // from:
  SAY #21288 /* ~No, I don't have any evidence yet.~ */
  IF ~~ THEN REPLY #21291 /* ~You won't make that smile disappear, will you? You've brought news, perhaps? You've brought some evidence of Mae'Var's foulness? Do tell, <CHARNAME>.~ */ GOTO 6
  IF ~~ THEN REPLY #21292 /* ~Yes, I have the evidence you need in these writings. It seems that Mae'Var has been making overtures to the Night Knives. ~ */ GOTO 7
END
