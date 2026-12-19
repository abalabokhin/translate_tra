// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDACT01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDACT01~

IF ~Global("BardPlot1","GLOBAL",30)
~ THEN BEGIN 0 // from:
  SAY #40970 /* ~I just love this Turmish play! I wonder where the curse came from... maybe the sorcerer in it is real? Do you think, perhaps?~ */
  IF ~~ THEN EXIT
END

IF ~Global("BardPlot1","GLOBAL",20)~ THEN BEGIN 1 // from:
  SAY #40971 /* ~Things are quite different now that Higgold has the playhouse. We're preparing for a very large production that's going to run most of next year... Higgold says he's going to make me the star!~ */
  IF ~~ THEN EXIT
END

IF ~Global("BardPlot1","GLOBAL",25)~ THEN BEGIN 2 // from:
  SAY #40972 /* ~This is just wonderful! The official playhouse of Athkatla! What an honor! I am so glad I listened to Higgold and came here! Oooh... what play are we going to do next?! I can't wait!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41069 /* ~Greetings, <PRO_LADYLORD> patron.~ */
  IF ~~ THEN EXTERN ~BDACT02~ 5
END

IF ~Global("BardPlot1","GLOBAL",47)~ THEN BEGIN 4 // from:
  SAY #41653 /* ~I can't wait! This is... this is so exciting!~ */
  IF ~~ THEN EXTERN ~BDACT02~ 16
END

IF ~~ THEN BEGIN 5 // from:
  SAY #42054 /* ~I... I can't believe we actually got booed!~ */
  IF ~~ THEN EXTERN ~BDACT04~ 38
END

IF ~~ THEN BEGIN 6 // from:
  SAY #42088 /* ~Oh, this is so exciting! The official playhouse! We could all become stars of the theater!~ */
  IF ~~ THEN EXTERN ~BDACT03~ 23
END

IF ~~ THEN BEGIN 7 // from:
  SAY #42098 /* ~I... I saw the councilor storming out of the theater... he was SO angry!~ */
  IF ~~ THEN EXTERN ~BDACT02~ 19
END

IF ~GlobalLT("PlayQuality","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #42103 /* ~This... this play is not going well at all! Everyone is so angry and upset... oh, I don't know if anything's going to improve! I... I can barely remember my lines!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalLT("PlayQuality","GLOBAL",6)
GlobalGT("PlayQuality","GLOBAL",0)~ THEN BEGIN 9 // from:
  SAY #42104 /* ~Oh! Excuse me... I'm trying to rehearse my lines. I've got so many little parts to play, you know...~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("PlayQuality","GLOBAL",9)~ THEN BEGIN 10 // from:
  SAY #42105 /* ~Everything is going so well! This... this is going to be a wonderful play, I just know it! I'm so excited I could pee!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("PlayQuality","GLOBAL",5)
GlobalLT("PlayQuality","GLOBAL",10)~ THEN BEGIN 11 // from:
  SAY #42109 /* ~Ohhh, I've got to get these last lines down pat! Why do I keep forgetting them? Everything's got to be perfect!~ */
  IF ~~ THEN EXIT
END
