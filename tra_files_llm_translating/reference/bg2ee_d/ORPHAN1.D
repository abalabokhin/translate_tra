// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ORPHAN1.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ORPHAN1~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #73264 /* ~Is you a Bhaalspawn?! Please don't eat me! Daddy said Bhaalspawns eat little boys! *sob* ~ */
  IF ~~ THEN REPLY #73265 /* ~Don't worry... I'm here to help you, not hurt you.~ */ GOTO 2
  IF ~  OR(2)
InPartySlot(LastTalkedToBy,0)
Name("Imoen2",LastTalkedToBy)
~ THEN REPLY #73266 /* ~I am a Bhaalspawn, but I don't eat little boys. My name is <GABBER>.~ */ GOTO 2
  IF ~  !InPartySlot(LastTalkedToBy,0)
!Name("Imoen2",LastTalkedToBy)
~ THEN REPLY #73991 /* ~I'm no Bhaalspawn, little boy. My name is <GABBER>.~ */ GOTO 2
  IF ~~ THEN REPLY #73267 /* ~Your daddy was right—I'm here to eat you! RARRR!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3 3.4
  SAY #73268 /* ~Eeek! Help me! The Bhaalspawn is going to eat me!~ */
  IF ~~ THEN DO ~ReputationInc(-1)
ApplySpellRES("runrun",Myself)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 0.2
  SAY #73269 /* ~You won't eat me? Promise? My name is Tazit. If you're not going to eat me, can you help my daddy?~ */
  IF ~~ THEN GOTO 3
END

IF ~  Global("FRaise","GLOBAL",0)
~ THEN BEGIN 3 // from: 2.0
  SAY #73321 /* ~Daddy got hit by the fire and fell down. I can't wake him up no matter what. Please help my daddy.~ */
  IF ~~ THEN REPLY #73334 /* ~Your daddy's dead. There's nothing I can do.~ */ GOTO 4
  IF ~  !Kit(LastTalkedToBy,Blackguard)
OR(3)
Class(LastTalkedToBy,CLERIC_ALL)
Class(LastTalkedToBy,DRUID_ALL)
Class(LastTalkedToBy,PALADIN_ALL)
OR(5)
Name("Jaheira",LastTalkedToBy)
PartyHasItem("scrl63")
HaveSpellParty(CLERIC_RAISE_DEAD)
HaveSpellParty(CLERIC_RESURRECTION)
HaveSpellParty(CLERIC_RECALL_SPIRIT)
!Name("Keldorn",LastTalkedToBy)
~ THEN REPLY #73335 /* ~I... might... be able to help you with a spell. Let's see...~ */ DO ~ClearAllActions()
StartCutSceneMode()
FadeToColor([20.0],0)
Wait(2)
MoveViewPoint([2402.1482],INSTANT)
ActionOverride(LastTalkedToBy,JumpToPoint([2386.1386]))
ActionOverride(LastTalkedToBy,Face(S))
FadeFromColor([20.0],0)
Wait(1)
ActionOverride(LastTalkedToBy,ForceSpellRES("jworphan","orphan2"))
Wait(5)
EndCutSceneMode()
~ EXIT
  IF ~  PartyHasItem("rods03")
~ THEN REPLY #73989 /* ~Perhaps the rod of resurrection might be able to restore him. Let's see...~ */ DO ~ClearAllActions()
StartCutSceneMode()
FadeToColor([20.0],0)
Wait(2)
MoveViewPoint([2402.1482],INSTANT)
ActionOverride(LastTalkedToBy,JumpToPoint([2386.1386]))
ActionOverride(LastTalkedToBy,Face(S))
FadeFromColor([20.0],0)
Wait(2)
ActionOverride(LastTalkedToBy,ReallyForceSpellRES("jworphan","orphan2"))
Wait(2)
EndCutSceneMode()
~ EXIT
  IF ~  !Class(LastTalkedToBy,CLERIC_ALL)
OR(12)
Class(Player1,CLERIC_ALL)
Class(Player2,CLERIC_ALL)
Class(Player3,CLERIC_ALL)
Class(Player4,CLERIC_ALL)
Class(Player5,CLERIC_ALL)
Class(Player6,CLERIC_ALL)
Class(Player1,DRUID_ALL)
Class(Player2,DRUID_ALL)
Class(Player3,DRUID_ALL)
Class(Player4,DRUID_ALL)
Class(Player5,DRUID_ALL)
Class(Player6,DRUID_ALL)
~ THEN REPLY #73990 /* ~I can't help you... but perhaps a cleric in my party could.~ */ GOTO 6
  IF ~~ THEN REPLY #73339 /* ~Get used to it, child. Life's tough. Now get lost.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #73337 /* ~Please help my daddy. You have magic powers, don't you? *sob!* Use your powers to help him, please! Why won't anyone help him?!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("FRaise","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #73343 /* ~You helped my daddy! Bhaalspawns is nice!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.3
  SAY #73992 /* ~Well... could you get them to help me? Could you, please? I... *sob* I just want my daddy back!~ */
  IF ~~ THEN EXIT
END
