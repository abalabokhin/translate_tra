// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRNOBF02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRNOBF02~

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 0 // from:
  SAY #44477 /* ~Oh! It's the druid that was arrested! He's going to kill us all!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,100)~ EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")~ THEN BEGIN 1 // from:
  SAY #44478 /* ~Oh, dear... more strangers here in town?! Have you no sense?!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,30)~ EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
CheckStatGT(LastTalkedToBy,13,CHR)~ THEN BEGIN 2 // from:
  SAY #44479 /* ~You are the one who saved us from those dreadful beasts! Please... speak to the merchant guildmistress now and do something about those genies. All my wealth and I can buy nothing... awful!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
CheckStatGT(LastTalkedToBy,13,CHR)
Global("feudplot","GLOBAL",0)~ THEN BEGIN 3 // from:
  SAY #44480 /* ~I do so hope that Lord Coprith recognizes you now as the proper hero that you are. You have my personal thanks for all that you have done for us! We are all very grateful!~ */
  IF ~~ THEN EXIT
END

IF ~Global("feudplot","GLOBAL",1)
CheckStatGT(LastTalkedToBy,13,CHR)~ THEN BEGIN 4 // from:
  SAY #44481 /* ~Hmm. It would be troubling to choose between the Lurraxols and the Alibakkars. The Alibakkars are wealthier by far, but Lady Lilith does have a certain grace, no? Take care with them both is my advice.~ */
  IF ~~ THEN EXIT
END

IF ~Global("feudplot","GLOBAL",3)
CheckStatGT(LastTalkedToBy,13,CHR)~ THEN BEGIN 5 // from:
  SAY #44482 /* ~Eeek! Murderer! Murderer!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,100)~ EXIT
END

IF ~Global("feudplot","GLOBAL",2)
!Global("loganmantle","GLOBAL",2)
CheckStatGT(LastTalkedToBy,13,CHR)~ THEN BEGIN 6 // from:
  SAY #44483 /* ~*sigh* It is sad that two such great families should come to such an ignoble end... but it does not reflect on you, my <LADYLORD>. Truly, you are a hero in this town and worthy of praise.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
CheckStatLT(LastTalkedToBy,14,CHR)~ THEN BEGIN 7 // from:
  SAY #44484 /* ~Do you really think I would associate with such a base commoner such as yourself? I am a woman of refinement and taste, good <MANWOMAN>.~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,15)~ EXIT
END
