// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRMTOW04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRMTOW04~

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 0 // from:
  SAY #43613 /* ~Gaaah! We're under attack! The druids have returned!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,75)~ EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #43614 /* ~Trademeet was set aside by Waukeen to be a place for peace and fairness in trade. But since the goddess left us, there's been nothing but problems. Thieves, genies, feuds... it's been awful.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #43615 /* ~You saved us from the animals, didn't you? Why don't you do something about those genies? Go... go and kick them out or something. Someone has to do something!~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatLT(LastTalkedToBy,13,CHR)~ THEN BEGIN 3 // from:
  SAY #43616 /* ~Get away from me! I don't know who you are, but... but I'm not about to associate with a druid spy!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,15)~ EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatGT(LastTalkedToBy,12,CHR)~ THEN BEGIN 4 // from:
  SAY #43617 /* ~You don't live here, do you? Then why have you come?! Don't you know the town's under siege by nature itself? We're all doomed!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 5 // from:
  SAY #43618 /* ~Ahh. It is nice to have some peace restored for once. I know it's thanks to you, but I can't help wondering if Waukeen has returned...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 6 // from:
  SAY #43619 /* ~You will always be welcome here. Perhaps Lord Logan will name you High Merchant so he can join his sister in Riatavin... stranger things have happened.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")~ THEN BEGIN 7 // from:
  SAY #43620 /* ~My wife will be pleased now. They had to salt her garden a month ago because it started to attack us. I never did like her bedelias anyway, but that was ridiculous.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")~ THEN BEGIN 8 // from:
  SAY #43621 /* ~Maybe things will start looking up for us now. If only there weren't those thieves around here... seeing them in Trademeet just churns my stomach.~ */
  IF ~~ THEN EXIT
END
