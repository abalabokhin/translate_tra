// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRFTOW04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRFTOW04~

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 0 // from:
  SAY #43644 /* ~The druid! Oh!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,90)~ EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #43645 /* ~You are a great <MANWOMAN> to have saved us from the druids, but things are still not right. People are... disappearing. And those genies... I'm tempted to go back to halfling lands.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #43646 /* ~We had always gotten along so well with the druids of the grove. To think it could all have changed so quickly...~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatLT(LastTalkedToBy,13,CHR)~ THEN BEGIN 3 // from:
  SAY #43647 /* ~I am a simple halfling lass... I—I have nothing you want!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,45)~ EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatGT(LastTalkedToBy,12,CHR)~ THEN BEGIN 4 // from:
  SAY #43648 /* ~You aren't working with the druids, are you? Oh, I know it sounds silly, but it is hard not to be fearful when the world has turned against us!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 5 // from:
  SAY #43649 /* ~It has been quite some time since I felt safe to walk the streets of Trademeet. I suppose I have you to thank for that.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 6 // from:
  SAY #43650 /* ~Those genies are gone? Oh good... they were so, so frightening! I went to them once, and the way they looked down at me... I might as well have been an insect to them.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")~ THEN BEGIN 7 // from:
  SAY #43651 /* ~I cannot believe that we all were so ready to kill that poor druid. We forced Lord Logan to arrest him and everything! I suppose we were very desperate to blame... somebody.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")~ THEN BEGIN 8 // from:
  SAY #43652 /* ~I wonder why they maintain the church here for Waukeen. She... she's dead, is she not? And Lliira is her regent. Why do they not turn the church over to her?~ */
  IF ~~ THEN EXIT
END
