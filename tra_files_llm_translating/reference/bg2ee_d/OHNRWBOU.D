// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNRWBOU.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNRWBOU~

IF ~  GlobalLT("OHN_PLOT","GLOBAL",4)
~ THEN BEGIN 0 // from:
  SAY #90728 /* ~Special clients only. Move along.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHN_PLOT","GLOBAL",4)
~ THEN BEGIN 1 // from:
  SAY #90729 /* ~You again! Look, I don't want any trouble. Go on in.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHN_PLOT","GLOBAL",3)
Global("OHN_RWB_CHARM","AR0700",0)
!StateCheck(Myself,STATE_CHARMED)
IfValidForPartyDialogue("NEERA")
See("NEERA")
~ THEN BEGIN 2 // from:
  SAY #88970 /* ~What're you looking at? Move along, and take that half-elf with you.~ */
  IF ~~ THEN REPLY #88971 /* ~Stand aside, mercenary. We have business with your paymasters.~ */ EXTERN ~NEERAJ~ 61
  IF ~~ THEN REPLY #88972 /* ~I know what this place is. I'd like to purchase some wares.~ */ GOTO 8
  IF ~~ THEN REPLY #88973 /* ~I'm afraid I can't do that. It's nothing personal, but no servant of the Red Wizards will leave here alive.~ */ EXTERN ~NEERAJ~ 60
END

IF ~~ THEN BEGIN 3 // from:
  SAY #88976 /* ~And what business would that be? If they were hiring girls like you to come visit, I'd have been told.~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 62
END

IF ~~ THEN BEGIN 4 // from:
  SAY #102530 /* ~Aye, all right. I'm not paid enough to take on the likes of you.~ */
  IF ~~ THEN DO ~Unlock("Dooroh63")
OpenDoor("Dooroh63")
ActionOverride("OHNRWBOU",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #88983 /* ~You think you can just—~ */
  IF ~~ THEN DO ~SetGlobal("OHN_RWB_NAHAL","AR0700",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT07")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #88989 /* ~If you put it that way, I think—~ */
  IF ~~ THEN DO ~SetGlobal("OHN_RWB_NAHAL","AR0700",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT07")
~ EXIT
END

IF ~  OR(2)
Global("OHN_RWB_CHARM","AR0700",1)
StateCheck(Myself,STATE_CHARMED)
IfValidForPartyDialogue("neera")
See("NEERA")
~ THEN BEGIN 7 // from:
  SAY #88990 /* ~Yes, I understand.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_RWB_NAHAL","AR0700",2)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT07")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #88991 /* ~We're not open for business at the moment.~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 69
END

IF ~  OR(2)
Global("OHN_RWB_CHARM","AR0700",1)
StateCheck(Myself,STATE_CHARMED)
OR(2)
!IfValidForPartyDialogue("neera")
!See("NEERA")
~ THEN BEGIN 9 // from:
  SAY #91607 /* ~...I, ah... Forgive my earlier rudeness, friend. Head on in!~ */
  IF ~~ THEN DO ~SetGlobal("OHN_RWB_CHARM","AR0700",2)
AddexperienceParty(5000)
MoveToPointNoInterrupt([3287.930])
Face(S)
~ EXIT
END

IF ~  Global("OHN_RWB_CHARM","AR0700",2)
~ THEN BEGIN 10 // from:
  SAY #91607 /* ~...I, ah... Forgive my earlier rudeness, friend. Head on in!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHN_PLOT","GLOBAL",3)
Global("OHN_RWB_CHARM","AR0700",0)
!StateCheck(Myself,STATE_CHARMED)
OR(2)
!IfValidForPartyDialogue("NEERA")
!See("NEERA")
~ THEN BEGIN 11 // from:
  SAY #91580 /* ~What is it? I don't recognize you. Move along.~ */
  IF ~~ THEN REPLY #91581 /* ~Stand aside, mercenary. I have business with your paymasters.~ */ GOTO 13
  IF ~~ THEN REPLY #91582 /* ~I know what this place is. I want to purchase some wares.~ */ GOTO 14
  IF ~~ THEN REPLY #91583 /* ~I'm not here to talk. Nothing personal, but no servant of the Red Wizards leaves here alive.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.2 13.3 14.7
  SAY #93671 /* ~We'll just see about that!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #91584 /* ~Business? What business would that be? I was told none of it.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #91585 /* ~I have business with Lanneth. You know the name, yes? She'll not take kindly to my being delayed.~ */ GOTO 16
  IF ~~ THEN REPLY #91586 /* ~Uh, I'm here to make... arrangements. Arrangements for... services.~ */ GOTO 15
  IF ~~ THEN REPLY #91587 /* ~I merely want to buy some magical wares.~ */ GOTO 14
  IF ~~ THEN REPLY #91588 /* ~My business? To see them dead.~ */ GOTO 12
END

IF ~~ THEN BEGIN 14 // from: 11.1 13.2 15.0
  SAY #91589 /* ~We're not open to folks just strolling through the promenade.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #91590 /* ~Stand aside, doorman. I have an extraordinary talent for killing all those who stand before me.~ */ GOTO 16
  IF ~~ THEN REPLY #91591 /* ~Perhaps we could come to an arrangement?~ */ GOTO 17
  IF ~  Range(Player1,30)
OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91592 /* ~I'm not just anyone? Look, I'll prove it. Watch this enchantment spell—it'll only take a second... ~ */ DO ~RemoveSpell(WIZARD_CHARM_PERSON)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  Range(Player1,30)
OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91592 /* ~I'm not just anyone? Look, I'll prove it. Watch this enchantment spell—it'll only take a second... ~ */ DO ~RemoveSpell(WIZARD_DIRE_CHARM)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(WIZARD_DOMINATION)
!HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91592 /* ~I'm not just anyone? Look, I'll prove it. Watch this enchantment spell—it'll only take a second... ~ */ DO ~RemoveSpell(WIZARD_DOMINATION)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  Range(Player1,30)
OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(CLERIC_CHARM_PERSON)
!HaveSpellParty(WIZARD_DOMINATION)
!HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91592 /* ~I'm not just anyone? Look, I'll prove it. Watch this enchantment spell—it'll only take a second... ~ */ DO ~RemoveSpell(CLERIC_CHARM_PERSON)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  Range(Player1,30)
OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(CLERIC_MENTAL_DOMINATION)
!HaveSpellParty(CLERIC_CHARM_PERSON)
!HaveSpellParty(WIZARD_DOMINATION)
!HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91592 /* ~I'm not just anyone? Look, I'll prove it. Watch this enchantment spell—it'll only take a second... ~ */ DO ~RemoveSpell(CLERIC_MENTAL_DOMINATION)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~~ THEN REPLY #91593 /* ~Forget it, then. I suppose we'll have to do this the hard way.~ */ GOTO 12
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #91594 /* ~Arrangements for services, eh?~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 16 // from: 13.0 14.0 20.1
  SAY #91595 /* ~All right, I get it. There's the door all open for you now. Go on, then.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_RWE_ENTRANCE","AR0700",1)
MoveToPointNoInterrupt([3287.930])
Face(S)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.1 20.0
  SAY #91596 /* ~Perhaps. If you're looking to buy something here, you must have plenty to spare... 250 gold pieces will get you in the door.~ */
  IF ~~ THEN REPLY #91597 /* ~250 gold pieces? Are you mad? That's got to be more than you make in a month!~ */ GOTO 18
  IF ~  PartyGoldGT(249)
~ THEN REPLY #91598 /* ~You drive a hard bargain. Very well. Here's the money.~ */ DO ~TakePartyGold(250)
~ GOTO 19
  IF ~~ THEN REPLY #91599 /* ~Perhaps I can persuade you another way, then.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #91600 /* ~And then some! I'll take no less, though.~ */
  IF ~  PartyGoldGT(249)
~ THEN REPLY #91598 /* ~You drive a hard bargain. Very well. Here's the money.~ */ DO ~TakePartyGold(250)
~ GOTO 19
  IF ~~ THEN REPLY #91599 /* ~Perhaps I can persuade you another way, then.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 17.1 18.0
  SAY #91601 /* ~Ha! You've just made my day. I'm through with this job... And, just to be on the safe side, this town—Thayans tend to make life miserable for those who cross them. Many thanks, stranger.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_RWE_ENTRANCE","AR0700",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 17.2 18.1
  SAY #91602 /* ~You're welcome to try. I've got at least another day and night ahead of me out here.~ */
  IF ~~ THEN REPLY #91603 /* ~Perhaps we could come to an arrangement?~ */ GOTO 17
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #91605 /* ~Think again. You've only got a few seconds before you're standing in a pool of your own blood.~ */ GOTO 16
  IF ~  OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91604 /* ~A day and night? That won't be necessary. This enchantment spell only takes seconds... ~ */ DO ~RemoveSpell(WIZARD_CHARM_PERSON)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91604 /* ~A day and night? That won't be necessary. This enchantment spell only takes seconds... ~ */ DO ~RemoveSpell(WIZARD_DIRE_CHARM)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(WIZARD_DOMINATION)
!HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91604 /* ~A day and night? That won't be necessary. This enchantment spell only takes seconds... ~ */ DO ~RemoveSpell(WIZARD_DOMINATION)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(CLERIC_CHARM_PERSON)
!HaveSpellParty(WIZARD_DOMINATION)
!HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91604 /* ~A day and night? That won't be necessary. This enchantment spell only takes seconds... ~ */ DO ~RemoveSpell(CLERIC_CHARM_PERSON)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(CLERIC_MENTAL_DOMINATION)
!HaveSpellParty(CLERIC_CHARM_PERSON)
!HaveSpellParty(WIZARD_DOMINATION)
!HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #91604 /* ~A day and night? That won't be necessary. This enchantment spell only takes seconds... ~ */ DO ~RemoveSpell(CLERIC_MENTAL_DOMINATION)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~~ THEN REPLY #91606 /* ~Forget it, then. I suppose we'll have to do this the hard way.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.7
  SAY #93672 /* ~You are a gift from the gods, stranger. I was about to die of boredom.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
