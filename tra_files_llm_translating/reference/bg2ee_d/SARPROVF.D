// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARPROVF.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARPROVF~

IF ~Global("Vampires","LOCALS",0)
InPartySlot(LastTalkedToBy,0)
GENDER(LastTalkedToBy,MALE)~ THEN BEGIN 0 // from:
  SAY #71238 /* ~You look like a mighty fine piece of man-meat. Why don't we slip away alone? I promise a night you'll remember for the rest of your life. Only 50 gold coins.~ */
  IF ~PartyGoldGT(49)
!Global("AerieRomanceActive","GLOBAL",2)
!Global("JaheiraRomanceActive","GLOBAL",2)
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN REPLY #71244 /* ~Sounds good to me!~ */ DO ~TakePartyGold(50)
~ GOTO 1
  IF ~~ THEN REPLY #71245 /* ~Sorry, I'm not interested.~ */ GOTO 3
  IF ~PartyGoldGT(19)
~ THEN REPLY #71294 /* ~50? That's outrageous! I'll give you 20.~ */ DO ~TakePartyGold(20)
~ GOTO 5
  IF ~PartyGoldGT(49)
Global("AerieRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Aerie")
!Global("ToldVampires","GLOBAL",1)~ THEN REPLY #71339 /* ~Sounds good to me!~ */ DO ~TakePartyGold(50)
~ EXTERN ~AERIE25J~ 31
  IF ~PartyGoldGT(49)
Global("JaheiraRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Jaheira")
!Global("ToldVampires","GLOBAL",1)~ THEN REPLY #71340 /* ~Sounds good to me!~ */ DO ~TakePartyGold(50)
~ EXTERN ~JAHEI25J~ 37
  IF ~PartyGoldGT(49)
Global("ViconiaRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Viconia")
!Global("ToldVampires","GLOBAL",1)~ THEN REPLY #71341 /* ~Sounds good to me!~ */ DO ~TakePartyGold(50)
~ EXTERN ~VICON25J~ 31
END

IF ~~ THEN BEGIN 1 // from: 0.0 5.0
  SAY #71241 /* ~Come with me... I know a place we can be alone. It's not far.~ */
  IF ~~ THEN DO ~SetGlobal("VampPros25","GLOBAL",1)
SetGlobal("Vampires","LOCALS",1)
StartCutSceneMode()
StartCutScene("cut229a")
~ EXIT
END

IF ~Global("Vampires","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #71242 /* ~We've arrived. This should be enjoyable!~ */
  IF ~!Global("ToldVampires","GLOBAL",1)~ THEN REPLY #71540 /* ~Uh... where exactly is this?~ */ GOTO 8
  IF ~~ THEN REPLY #71541 /* ~What's going on here?! Who are you?~ */ GOTO 8
  IF ~Global("ToldVampires","GLOBAL",1)~ THEN REPLY #71717 /* ~Good. So the madman was right after all.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #71243 /* ~Suit yourself... but you have no idea what you're missing out on.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Vampires","LOCALS",0)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 4 // from:
  SAY #71246 /* ~Back off, lady... you're scaring away my customers.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #71295 /* ~Normally, I won't work for less than 50... but for you, I'll make an exception.~ */
  IF ~~ THEN DO ~
~ GOTO 1
END

IF ~Global("Vampires","LOCALS",0)
!InPartySlot(LastTalkedToBy,0)
GENDER(LastTalkedToBy,MALE)
GENDER(Player1,MALE)
~ THEN BEGIN 6 // from:
  SAY #71361 /* ~I am not interested in you... I wish only to speak with the leader of your group.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 7 // from:
  SAY #71468 /* ~I am not interested in you...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.0 2.1 2.2
  SAY #71542 /* ~Silence! The blood of Bhaal's children is a nectar we will risk much to claim! Overwhelm <PRO_HIMHER>, my brethren!~ */
  IF ~~ THEN DO ~CreateVisualEffect("SPFLESHS",[862.491])
CreateVisualEffect("SPFLESHS",[952.492])
CreateVisualEffect("SPFLESHS",[908.579])
CreateCreature("SARVAM03",[873.502],14)
CreateCreature("SARVAM02",[952.492],2)
CreateCreature("SARVAM02",[908.579],8)
Enemy()
ChangeAnimation("SARVAM03")
~ EXIT
END
