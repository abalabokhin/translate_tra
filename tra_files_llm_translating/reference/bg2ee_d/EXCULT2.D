// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EXCULT2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EXCULT2~

IF ~Global("TalkedToSassar","GLOBAL",0)
!Dead("sassar")
!StateCheck("sassar",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #23135 /* ~Oh! Oh my! I hear something! It is the cult coming to get us, oh I know it is! Sassar?~ */
  IF ~~ THEN EXTERN ~SASSAR~ 0
END

IF ~Global("SassarJob","GLOBAL",0)
!Dead("sassar")
!StateCheck("sassar",STATE_SLEEPING)
~ THEN BEGIN 1 // from:
  SAY #23137 /* ~Oh, please! Now that we have run from the cult, we are truly blinded! I have been helping Sassar research the rod, but we cannot retrieve it!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #23138 /* ~The cult will come for us... they'll throw us in the Pit of the Faithless! Please help us, kind <LADYLORD>! Speak to Sassar again and tell him you'll help us!~ */
  IF ~~ THEN REPLY #23154 /* ~Perhaps I will at that.~ */ GOTO 3
  IF ~~ THEN REPLY #23156 /* ~I don't know. I will have to think about it.~ */ GOTO 4
  IF ~~ THEN REPLY #23157 /* ~I make my own way, and I do nobody's errands. Begone!~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #23158 /* ~Oh, I'm so grateful! You have no idea what it is like to be blind and hunted!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #23159 /* ~Oh, please help us! You are the only one we can turn to... the only one the entire city can turn to! You would save so many! Ooooh!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #23160 /* ~You... you would turn us away? But how will we ever get the rod? Oh, the beholder will come first for it, I just know he will!~ */
  IF ~~ THEN EXIT
END

IF ~Global("SassarJob","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #23161 /* ~I am Zaelas, and I have been assisting Sassar in researching the rod below... I truly thank you for helping us!~ */
  IF ~~ THEN EXIT
END
