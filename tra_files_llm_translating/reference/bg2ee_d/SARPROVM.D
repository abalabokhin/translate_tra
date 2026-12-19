// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARPROVM.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARPROVM~

IF ~Global("Vampires","LOCALS",0)
InPartySlot(LastTalkedToBy,0)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 0 // from:
  SAY #71247 /* ~Well, aren't you a succulent specimen of the female persuasion? Why don't we slip away alone together? Only 50 gold coins. I promise you won't regret it tomorrow. ~ */
  IF ~PartyGoldGT(49)
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN REPLY #71252 /* ~Sounds good to me!~ */ DO ~TakePartyGold(50)
~ GOTO 1
  IF ~~ THEN REPLY #71253 /* ~Sorry, I'm not interested.~ */ GOTO 3
  IF ~PartyGoldGT(19)
~ THEN REPLY #71296 /* ~50? That's outrageous! I'll give you 20.~ */ DO ~TakePartyGold(20)
~ GOTO 5
  IF ~PartyGoldGT(49)
Global("AnomenRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Anomen")
!Global("ToldVampires","GLOBAL",1)~ THEN REPLY #71358 /* ~Sounds good to me!~ */ DO ~TakePartyGold(50)
~ EXTERN ~ANOME25J~ 31
END

IF ~~ THEN BEGIN 1 // from: 0.0 5.0
  SAY #71248 /* ~Come with me... I know a place we can be alone. It's not far.~ */
  IF ~~ THEN DO ~SetGlobal("VampPros25","GLOBAL",1)
SetGlobal("Vampires","LOCALS",1)
StartCutSceneMode()
StartCutScene("cut229b")
~ EXIT
END

IF ~Global("Vampires","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #71249 /* ~We've arrived. This should be entertaining.~ */
  IF ~!Global("ToldVampires","GLOBAL",1)~ THEN REPLY #71543 /* ~Uh... where are we? This doesn't seem right.~ */ DO ~
~ GOTO 8
  IF ~~ THEN REPLY #71544 /* ~What's going on here? What is this place?~ */ GOTO 8
  IF ~Global("ToldVampires","GLOBAL",1)~ THEN REPLY #71718 /* ~So the madman was right.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #71250 /* ~Suit yourself... but you have no idea what you're missing out on.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Vampires","LOCALS",0)
Gender(LastTalkedToBy,MALE)~ THEN BEGIN 4 // from:
  SAY #71251 /* ~Move along, buddy... you're scaring away my customers.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #71297 /* ~Normally, I won't work for less than 50... but for you, I'll make an exception.~ */
  IF ~~ THEN GOTO 1
END

IF ~Global("Vampires","LOCALS",0)
!InPartySlot(LastTalkedToBy,0)
GENDER(LastTalkedToBy,FEMALE)
GENDER(Player1,FEMALE)
~ THEN BEGIN 6 // from:
  SAY #71362 /* ~I have no interest in you... I only wish to speak to the leader of your group.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 7 // from:
  SAY #71474 /* ~I have no interest in you...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.0 2.1 2.2
  SAY #71545 /* ~Silence! The blood of Bhaal's children is a nectar we will risk much to claim! Overwhelm <PRO_HIMHER>, my brethren!~ */
  IF ~~ THEN DO ~CreateVisualEffect("SPFLESHS",[862.491])
CreateVisualEffect("SPFLESHS",[952.492])
CreateVisualEffect("SPFLESHS",[908.579])
CreateCreature("SARVAM02",[873.502],14)
CreateCreature("SARVAM03",[952.492],2)
CreateCreature("SARVAM03",[908.579],8)
Enemy()
ChangeAnimation("SARVAM02")~ EXIT
END
