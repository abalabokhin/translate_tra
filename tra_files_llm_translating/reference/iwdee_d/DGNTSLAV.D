// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGNTSLAV.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGNTSLAV~

IF ~  RandomNum(5,1)
GlobalLT("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #16923 /* ~A horrible fate awaits us! We are all doomed!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
GlobalLT("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 1 // from:
  SAY #16985 /* ~No! Not me! I don't want to be next! Get away from me!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
GlobalLT("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 2 // from:
  SAY #16986 /* ~I would rather kill myself than be sacrificed to some... creature!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
GlobalLT("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 3 // from:
  SAY #16987 /* ~I—I—I don't want to be sacrificed. Can you help me?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNumLT(4,5)
GlobalLT("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 4 // from:
  SAY #16911 /* ~Leave me be. I have nothing to say.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,1)
Global("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 5 // from:
  SAY #16989 /* ~I hear you are trying to help us? I wish you the luck of Tymora, friend.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
Global("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 6 // from:
  SAY #16913 /* ~May the gods bless your quest.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
Global("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 7 // from:
  SAY #16914 /* ~Don't fail us. Our lives are in your hands.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
Global("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 8 // from:
  SAY #16992 /* ~If you fail, we will all surely die... but then I guess you'll be dead as well... Sorry.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNumLT(4,5)
Global("Kill_Frost","GLOBAL",3)
~ THEN BEGIN 9 // from:
  SAY #16993 /* ~You're going to try to kill the beast? You are either brave or foolish... Oh, sorry. Thank you for your help.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,1)
Global("Kill_Frost","GLOBAL",4)
~ THEN BEGIN 10 // from:
  SAY #16917 /* ~You did it! You have my eternal gratitude!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
Global("Kill_Frost","GLOBAL",4)
~ THEN BEGIN 11 // from:
  SAY #16918 /* ~I'm sorry I doubted you. You did it!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
Global("Kill_Frost","GLOBAL",4)
~ THEN BEGIN 12 // from:
  SAY #16919 /* ~I can never repay you for what you have done.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
Global("Kill_Frost","GLOBAL",4)
~ THEN BEGIN 13 // from:
  SAY #16920 /* ~You have earned my undying gratitude and respect. Thank you.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNumLT(4,5)
Global("Kill_Frost","GLOBAL",4)
~ THEN BEGIN 14 // from:
  SAY #16921 /* ~I don't know how you did it, and I don't care. You did it and that's all that matters!~ */
  IF ~~ THEN EXIT
END
