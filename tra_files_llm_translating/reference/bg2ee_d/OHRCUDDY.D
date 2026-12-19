// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRCUDDY.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRCUDDY~

IF ~  Global("ohr_cuddy_plot","global",6)
Global("ohr_cuddy_show","locals",0)
Global("ohr_attack_gate","oh4200",2)
Global("ohr_attack_bridge","oh4200",2)
Dead("ohrtallu")
Dead("ohrovs2")
Global("ohr_gate_locked","oh4200",1)
!PartyHasItem("ohrkey02")
~ THEN BEGIN 0 // from:
  SAY #84785 /* ~We'll never break through the doors. Follow me; I know another way in.~ [OH84785] */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",3)
IncrementGlobal("ohr_cuddy_show","locals",1)
MoveToPointNoInterrupt([535.1730])
FaceObject(Player1)
~ EXIT
END

IF ~  Global("ohr_cuddy_plot","global",3)
Global("ohr_cuddy_show","locals",1)
~ THEN BEGIN 1 // from:
  SAY #97299 /* ~This is a secret entrance I helped craft, for emergencies. I think this qualifies, don't ye? In we go!~ */
  IF ~~ THEN REPLY #24223 /* ~We shall accompany you. Lead on.~ */ DO ~SetGlobal("ohr_cuddy_show","locals",2)
TriggerActivation("oh4210d",TRUE)
SetGlobal("ohr_cuddy_plot","global",4)
StartCutSceneMode()
StartCutScene("ohrcut22")
~ EXIT
  IF ~~ THEN REPLY #88394 /* ~Actually, never mind—I shall return.~ */ DO ~SetGlobal("ohr_cuddy_show","locals",2)
SetGlobal("ohr_show_secret_way","oh4200",1)
~ EXIT
END

IF ~  Global("ohr_cuddy_plot","global",2)
~ THEN BEGIN 2 // from:
  SAY #82670 /* ~Follow me, and for the love of Moradin, stay quiet.~ [OH82670] */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",3)
SetGlobal("ohr_cuddy_show","locals",2)
SetGlobal("ohr_show_secret_way","oh4200",1)
StartCutSceneMode()
ActionOverride("ohrovs2",JumpToPoint([1055.1545]))
ActionOverride("ohrovs2",MoveToPoint([830.1765]))
Wait(5)
ActionOverride("ohrovs2",StartDialogNoSet(Player1))
~ EXIT
  IF ~  OR(2)
CheckStatGT(Player1,14,DEX)
Dead("ohrovs2")
~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",4)
SetGlobal("ohr_cuddy_show","locals",2)
TriggerActivation("oh4210d",TRUE)
StartCutSceneMode()
StartCutScene("ohrcut22")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #84780 /* ~What should we do?~ [OH84780] */
  IF ~~ THEN REPLY #84781 /* ~Your entrance—take me to it, quickly!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",5)
TriggerActivation("oh4210d",TRUE)
ActionOverride("ohrovs2",MoveBetweenAreas("oh4210",[1020.1680],SW))
SetGlobal("OHR_TOB_SHRN_ALARM","global",1)
StartCutSceneMode()
StartCutScene("ohrcut22")
~ EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84782 /* ~We can't use your entrance in front of the Sharrans. Wipe them out!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",6)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXTERN ~RASAA25J~ 208
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84782 /* ~We can't use your entrance in front of the Sharrans. Wipe them out!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",6)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXTERN ~OHROVS2~ 2
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84783 /* ~Subtlety's off the table now. Take the main entrance!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",6)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXTERN ~RASAA25J~ 208
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84783 /* ~Subtlety's off the table now. Take the main entrance!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",6)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXTERN ~OHROVS2~ 2
END

IF ~  Global("ohr_cuddy_plot","global",3)
!Global("ohr_cuddy_show","locals",1)
~ THEN BEGIN 4 // from:
  SAY #84780 /* ~What should we do?~ [OH84780] */
  IF ~  Dead("ohrovs2")
~ THEN REPLY #84781 /* ~Your entrance—take me to it, quickly!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",4)
TriggerActivation("oh4210d",TRUE)
StartCutSceneMode()
StartCutScene("ohrcut22")
~ EXIT
  IF ~  Dead("ohrovs2")
~ THEN REPLY #88394 /* ~Actually, never mind—I shall return.~ */ EXIT
  IF ~  !Dead("ohrovs2")
~ THEN REPLY #84781 /* ~Your entrance—take me to it, quickly!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",5)
TriggerActivation("oh4210d",TRUE)
ActionOverride("ohrovs2",MoveBetweenAreas("oh4210",[1020.1680],SW))
SetGlobal("OHR_TOB_SHRN_ALARM","global",1)
StartCutSceneMode()
StartCutScene("ohrcut22")
~ EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
!Dead("ohrovs2")
~ THEN REPLY #84782 /* ~We can't use your entrance in front of the Sharrans. Wipe them out!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",6)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXTERN ~RASAA25J~ 208
  IF ~  !IfValidForPartyDialogue("rasaad")
!Dead("ohrovs2")
~ THEN REPLY #84782 /* ~We can't use your entrance in front of the Sharrans. Wipe them out!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",6)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXTERN ~OHROVS2~ 2
  IF ~  IfValidForPartyDialogue("rasaad")
!Dead("ohrovs2")
~ THEN REPLY #84783 /* ~Subtlety's off the table now. Take the main entrance!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",6)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXTERN ~RASAA25J~ 208
  IF ~  !IfValidForPartyDialogue("rasaad")
!Dead("ohrovs2")
~ THEN REPLY #84783 /* ~Subtlety's off the table now. Take the main entrance!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",6)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
~ EXTERN ~OHROVS2~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #84693 /* ~It's good to see you again, cousin.~ [OH84693] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 130
END

IF ~~ THEN BEGIN 6 // from:
  SAY #82750 /* ~Your cowardice shames your kin, Killis Copperpot.~ [OH82750] */
  IF ~~ THEN EXTERN ~OHRKILLI~ 7
END

IF ~~ THEN BEGIN 7 // from:
  SAY #82755 /* ~Better to die fightin' for me home than run like a rat from those who stole it.~ [OH82755] */
  IF ~~ THEN EXTERN ~OHRKILLI~ 8
END

IF ~~ THEN BEGIN 8 // from:
  SAY #82766 /* ~That'd give us a veritable army to fight the Sharrans.~ [OH82766] */
  IF ~~ THEN REPLY #82767 /* ~I like it. Let's go.~ */ EXTERN ~OHRFILLI~ 9
  IF ~~ THEN REPLY #82768 /* ~You go and free your people in the mines. I'll keep Shar's servants... distracted.~ */ GOTO 9
  IF ~~ THEN REPLY #82769 /* ~You go to the mines and free your people. That should keep the Sharrans distracted while I do my work up here.~ */ GOTO 9
  IF ~~ THEN REPLY #82770 /* ~I need no army. I just need Sharrans to kill.~ */ EXTERN ~OHRKILLI~ 12
END

IF ~~ THEN BEGIN 9 // from: 8.1 8.2
  SAY #82771 /* ~May the Luckmaiden smile upon you, <CHARNAME>.~ [OH82771] */
  IF ~~ THEN DO ~AddJournalEntry(93958,INFO)
MoveToPointNoInterrupt([531.1697])
ChangeEnemyAlly(Myself,GOODBUTBLUE)
MoveBetweenAreas("OH4220",[2313.1410],NE)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #82774 /* ~The time for subtlety's over. Now's the time for caving in skulls!~ [OH82774] */
  IF ~~ THEN DO ~ClearAllActions()
AddJournalEntry(93961,INFO)
StartCutSceneMode()
StartCutScene("OHRCUT06")
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #82725 /* ~They'll not hold it much longer, Fillis.~ [OH82725] */
  IF ~~ THEN EXTERN ~OHRFILLI~ 2
END

IF ~~ THEN BEGIN 12 // from:
  SAY #82737 /* ~This is <CHARNAME>. I brought them here.~ [OH82737] */
  IF ~~ THEN EXTERN ~OHRFILLI~ 2
END

IF ~  Global("ohr_cuddy_plot","global",0)
Global("ohr_attack_lumber_camp","oh4200",2)
~ THEN BEGIN 13 // from:
  SAY #82583 /* ~Name's Dugdeep. Cuddy Dugdeep. Who are you?~ [OH82583] */
  IF ~~ THEN REPLY #82584 /* ~My name is <CHARNAME>.~ */ DO ~SetGlobal("ohr_dwarves_freed","global",1)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #82585 /* ~You've done Deepstone Clan a great service, <CHARNAME>. We'll not forget it.~ [OH82585] */
  IF ~~ THEN REPLY #82586 /* ~Your liberation is just the beginning. The Sharrans still hold your home.~ */ GOTO 21
  IF ~~ THEN REPLY #82587 /* ~Yeah, yeah. That's what they all say. They all forget me in the end.~ */ GOTO 17
  IF ~~ THEN REPLY #82588 /* ~You'll do more than remember it, dwarf. I expect to be well rewarded for this venture.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #82589 /* ~You will be, when we take back our home.~ [OH82589] */
  IF ~  Global("ohr_meems_tunnel_boom","global",1)
~ THEN REPLY #82590 /* ~To do that, we'll need a potion of explosions and rock salt.~ */ GOTO 27
  IF ~~ THEN REPLY #82591 /* ~Deepstone awaits! Let's hit the Sharrans now, before they know what's happened here.~ */ GOTO 41
  IF ~~ THEN REPLY #82592 /* ~I'll take my reward now, you squalid runt.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.2
  SAY #82593 /* ~I'll shove your reward down your stinking throat!~ [OH82593] */
  IF ~  False()
~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
SetGlobal("ohr_dwarves_hostile","global",2)
Enemy()
Shout(151)
~ EXIT
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_hostile_lumber","oh4200",1)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.1
  SAY #82594 /* ~What?~ */
  IF ~~ THEN GOTO 18
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 9
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #82596 /* ~We'd best get clear of here before the Sharrans figure out what happened.~ [OH82596] */
  IF ~  OR(2)
PartyHasItem("ohrgrog")
!Global("ohr_meems_tunnel_boom","global",1)
OR(2)
PartyHasItem("potn26")
!Global("ohr_meems_tunnel_boom","global",1)
~ THEN REPLY #82597 /* ~Agreed.~ */ GOTO 42
  IF ~  Global("ohr_meems_tunnel_boom","global",1)
OR(2)
!PartyHasItem("ohrgrog")
!PartyHasItem("potn26")
~ THEN REPLY #82598 /* ~I agree. Do you know where I can find some some potion of explosions and rock salt?~ */ GOTO 27
  IF ~~ THEN REPLY #82599 /* ~We'd best press our advantage and attack Deepstone before they figure out what happened.~ */ GOTO 41
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82600 /* ~Let them. I thirst for Sharran blood.~ */ EXTERN ~HEXXA25J~ 10
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82600 /* ~Let them. I thirst for Sharran blood.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.4
  SAY #82602 /* ~You'll look long and hard to find someone who hates the Sharrans more than I.~ [OH82602] */
  IF ~~ THEN GOTO 20
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 236
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #82604 /* ~But I'll not stand around waitin' for them to strike me down. Farewell, <CHARNAME>.~ [OH82604] */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",1)
SetGlobal("ohr_dwarves_freed","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 14.0
  SAY #82605 /* ~Oh, aye? And you've got a way to manage that, have you?~ [OH82605] */
  IF ~  Global("ohr_meems_tunnel_boom","global",1)
OR(3)
!PartyHasItem("ohrsalt")
!PartyHasItem("ohrgrog")
!PartyHasItem("potn26")
~ THEN REPLY #82606 /* ~Your kinswoman Meems has been working on a tunnel under the river. We need a potion of explosions and rock salt to clear it, as well as some of her special grog.~ */ GOTO 29
  IF ~  Global("ohr_meems_tunnel_boom","global",1)
OR(2)
!PartyHasItem("ohrsalt")
!PartyHasItem("potn26")
~ THEN REPLY #82607 /* ~Two ways, though I've yet to decide whether I want to enter the mountain through the front door or your cousin Meems's tunnel.~ */ GOTO 22
  IF ~  Global("ohr_meems_tunnel_boom","global",0)
~ THEN REPLY #82608 /* ~I'm working on it.~ */ GOTO 23
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82609 /* ~I plan to knock on the door and politely ask them to vacate the premises. If they don't, I'll slaughter the lot of them. If they do, I'll still slaughter the lot of them.~ */ GOTO 35
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82609 /* ~I plan to knock on the door and politely ask them to vacate the premises. If they don't, I'll slaughter the lot of them. If they do, I'll still slaughter the lot of them.~ */ GOTO 36
END

IF ~~ THEN BEGIN 22 // from: 21.1
  SAY #82610 /* ~Meems has tunneled into the mines?~ [OH82610] */
  IF ~~ THEN REPLY #82611 /* ~She's working on it. That's why I need the potion of explosions and rock salt.~ */ GOTO 30
END

IF ~~ THEN BEGIN 23 // from: 21.2
  SAY #82612 /* ~I can help you out there. I know of a way into the mountain, one the Sharrans probably haven't discovered yet.~ [OH82612] */
  IF ~~ THEN REPLY #82613 /* ~Is there a way to reach it without alerting the bridge or main entry guards?~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ GOTO 31
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82614 /* ~The key word here is "probably."~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ EXTERN ~RASAA25J~ 237
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82614 /* ~The key word here is "probably."~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ GOTO 25
  IF ~~ THEN REPLY #82615 /* ~I'll enter the mountains the same way the Sharrans did: through the front door.~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.3 41.3
  SAY #82617 /* ~The Sharrans didn't use the front door. They found another way in.~ [OH82617] */
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82618 /* ~Makes sense.~ */ EXTERN ~RASAA25J~ 238
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82618 /* ~Makes sense.~ */ GOTO 25
  IF ~~ THEN REPLY #82619 /* ~Maybe they found your secret entrance.~ */ GOTO 26
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82620 /* ~Oh. Well, I'll still be going in through the front.~ */ GOTO 35
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82620 /* ~Oh. Well, I'll still be going in through the front.~ */ GOTO 36
END

IF ~~ THEN BEGIN 25 // from: 23.2 24.1 41.2
  SAY #82622 /* ~We've a better chance with this than a direct assault.~ [OH82622] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 26 // from: 24.2
  SAY #82623 /* ~The thought occurred to me, but no. They didn't come at us from the kitchens. I'm telling ya, this is the best chance we have.~ [OH82623] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 27 // from: 15.0 18.1
  SAY #82624 /* ~Aye, there's some of both in the camp. Sounds like you plan to blow something up.~ [OH82624] */
  IF ~~ THEN REPLY #82625 /* ~Your kinswoman Meems has been working on a tunnel under the river. We need a barrel of rock salt and a potion of explosions to clear it.~ */ GOTO 29
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82626 /* ~Your kinswoman Meems does. For myself, I think I'll just meander over the bridge and slaughter every Sharran that crosses my path.~ */ GOTO 35
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82626 /* ~Your kinswoman Meems does. For myself, I think I'll just meander over the bridge and slaughter every Sharran that crosses my path.~ */ GOTO 36
END

IF ~~ THEN BEGIN 28 // from: 29.0
  SAY #82627 /* ~No. I don't have that. What I've got is better!~ [OH82627] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 21.0 27.0
  SAY #82628 /* ~Perhaps, perhaps not.~ [OH82628] */
  IF ~~ THEN REPLY #82629 /* ~You have another way to clear the tunnel?~ */ GOTO 28
  IF ~~ THEN REPLY #82630 /* ~I'll bite. What are you talking about?~ */ GOTO 30
  IF ~~ THEN REPLY #82631 /* ~Don't play coy with me, dwarf.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 22.0 28.0 29.1 29.2
  SAY #82632 /* ~There's another way into the mountain—one that doesn't put us in danger of drowning.~ [OH82632] */
  IF ~~ THEN REPLY #82633 /* ~Is there a way to reach it without alerting the bridge or main entry guards?~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ GOTO 31
  IF ~~ THEN REPLY #82634 /* ~Where?~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ GOTO 37
  IF ~~ THEN REPLY #82635 /* ~What danger does it put us in?~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ GOTO 38
END

IF ~~ THEN BEGIN 31 // from: 23.0 25.0 26.0 30.0 37.0
  SAY #82636 /* ~With a little luck, we might be able to escape the guards' notice by riding the logs downstream.~ [OH82636] */
  IF ~~ THEN REPLY #82637 /* ~Worth a try. Let's do it.~ */ DO ~AddJournalEntry(93952,INFO)
~ GOTO 33
  IF ~~ THEN REPLY #82638 /* ~Are you feeling lucky, Cuddy? Because I'm not.~ */ DO ~AddJournalEntry(93952,INFO)
~ GOTO 32
  IF ~~ THEN REPLY #82639 /* ~I don't trust luck.~ */ DO ~AddJournalEntry(93952,INFO)
~ GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 31.1 43.1
  SAY #82640 /* ~We're due a little luck, I think.~ [OH82640] */
  IF ~~ THEN REPLY #82641 /* ~You're right there. All right. Let's go ride some logs.~ */ GOTO 33
  IF ~~ THEN REPLY #82642 /* ~I'm due a small fortune and an estate in the countryside, but I don't expect to get either any time soon.~ */ GOTO 34
  IF ~~ THEN REPLY #82643 /* ~Luck? No. What we're due is blood.~ */ GOTO 39
END

IF ~~ THEN BEGIN 33 // from: 31.0 32.0 34.0 39.0 43.0
  SAY #82644 /* ~You know how to swim, <CHARNAME>? If not, I hope you're a quick learner.~ [OH82644] */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",2)
SetGlobal("ohr_dwarves_freed","global",1)
StartCutSceneMode()
StartCutScene("ohrcut20")
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 31.2 32.1
  SAY #82645 /* ~The tunnel or the river, you're in fickle fortune's hands either way. If things go badly on the river, you'll only drown. The tunnel could get you blown up, crushed, and then drowned.~ [OH82645] */
  IF ~~ THEN REPLY #82646 /* ~The river it is, then.~ */ GOTO 33
  IF ~~ THEN REPLY #82647 /* ~But if it doesn't, it's pretty much certain to take Alorgoth's people by surprise. You'd have to be insane to try and tunnel under a bloody river.~ */ GOTO 40
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82648 /* ~Then I'll take my chances on the bridge.~ */ GOTO 35
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82648 /* ~Then I'll take my chances on the bridge.~ */ GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 21.3 24.3 27.1 34.2 39.2 44.1
  SAY #82649 /* ~A direct assault is the last thing the Sharrans will expect, and with good reason. But after what you've done for us, we'll not let you take the risk alone.~ [OH82649] */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",6)
SetGlobal("ohr_dwarves_freed","global",2)
AddJournalEntry(93956,INFO)
StartCutSceneMode()
StartCutScene("ohrcut21")
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 21.4 24.4 27.2 34.3 39.3 44.2
  SAY #82650 /* ~I wish you the best of luck, <CHARNAME>. I'd back you up if I could, but we've lost too many people already. I'll not see the rest of us dashed on the rocks of our own home.~ [OH82650] */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",1)
SetGlobal("ohr_dwarves_freed","global",1)
AddJournalEntry(93956,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 30.1 38.0
  SAY #82651 /* ~It's not far from where the Sharrans pick up the lumber we sent across the river.~ [OH82651] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 38 // from: 30.2
  SAY #82652 /* ~We've a better chance with this than a direct assault.~ [OH82652] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 39 // from: 32.2
  SAY #82653 /* ~There'll be plenty of that soon enough, I think. So what's it going to be? The river or the tunnel?~ [OH82653] */
  IF ~~ THEN REPLY #82654 /* ~The river is our best chance for success.~ */ GOTO 33
  IF ~~ THEN REPLY #82655 /* ~Meems put so much work into the tunnel. It'd be a shame to see it go to waste.~ */ GOTO 40
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82656 /* ~Neither. There's a perfectly good door on the side of that mountain, and I mean to use it.~ */ GOTO 35
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82656 /* ~Neither. There's a perfectly good door on the side of that mountain, and I mean to use it.~ */ GOTO 36
END

IF ~~ THEN BEGIN 40 // from: 34.1 39.1
  SAY #82657 /* ~All right, then. Let's go clear us a tunnel.~ [OH82657] */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",1)
SetGlobal("ohr_dwarves_freed","global",1)
AddJournalEntry(93953,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 15.1 18.2
  SAY #82658 /* ~I'm with you, <CHARNAME>. And I know just how to attack. There's a way into the mountain, one the Sharrans probably haven't discovered yet.~ [OH82658] */
  IF ~~ THEN REPLY #82659 /* ~Is there a way to reach it without alerting the bridge or main entry guards?~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ GOTO 43
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82660 /* ~The key word there is "probably."~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ EXTERN ~RASAA25J~ 237
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82660 /* ~The key word there is "probably."~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ GOTO 25
  IF ~~ THEN REPLY #82661 /* ~I'll enter the mountains the same way the Sharrans did: through the front door.~ */ DO ~SetGlobal("ohr_know_kitchen","global",1)
~ GOTO 24
END

IF ~~ THEN BEGIN 42 // from: 18.0
  SAY #82662 /* ~Let's be away from here!~ [OH82662] */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",1)
SetGlobal("ohr_dwarves_freed","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 41.0
  SAY #82663 /* ~With a little luck, we might escape the guards' notice by riding the logs downstream.~ [OH82663] */
  IF ~~ THEN REPLY #82664 /* ~Worth a try. Let's do it.~ */ DO ~AddJournalEntry(93952,INFO)
~ GOTO 33
  IF ~~ THEN REPLY #82665 /* ~Are you feeling lucky, Cuddy? Because I'm really, really not.~ */ DO ~AddJournalEntry(93952,INFO)
~ GOTO 32
  IF ~~ THEN REPLY #82666 /* ~I don't trust luck.~ */ DO ~AddJournalEntry(93952,INFO)
~ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.2
  SAY #82667 /* ~Then trust me, <CHARNAME>. This is the best chance we've got.~ [OH82667] */
  IF ~~ THEN REPLY #82668 /* ~All right, Cuddy. I'm with you.~ */ DO ~SetGlobal("ohr_cuddy_plot","global",2)
SetGlobal("ohr_dwarves_freed","global",1)
StartCutSceneMode()
StartCutScene("ohrcut20")
~ EXIT
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82669 /* ~I'll take my chances at the main entry.~ */ GOTO 35
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82669 /* ~I'll take my chances at the main entry.~ */ GOTO 36
END

IF ~  Global("ohr_cuddy_plot","global",6)
Global("ohr_attack_gate","oh4200",2)
Global("ohr_attack_bridge","oh4200",2)
Dead("ohrtallu")
Dead("ohrovs2")
OR(2)
Global("ohr_gate_locked","oh4200",0)
PartyHasItem("ohrkey02")
~ THEN BEGIN 45 // from:
  SAY #82702 /* ~The Sharrans are crushed beneath the Deepstone! We must press on!~ */
  IF ~~ THEN REPLY #82703 /* ~Death to the intruders!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",8)
SetGlobal("ohr_dwarves_freed","global",4)
~ EXIT
  IF ~~ THEN REPLY #82704 /* ~No. Wait here.~ */ GOTO 46
  IF ~~ THEN REPLY #82705 /* ~No. Assemble your people outside. I'll take care of the Sharrans.~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.1 45.2
  SAY #82706 /* ~Thou'rt mad, <PRO_RACE>! We've barely begun to clear our mountain of the Sharran scourge.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82707 /* ~We'll clear it faster—and with less risk to your people—if you stay here and await my call. ~ */ GOTO 47
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82707 /* ~We'll clear it faster—and with less risk to your people—if you stay here and await my call. ~ */ GOTO 49
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #82708 /* ~You've spent weeks under the heel of the Sharrans. You're weak, unprepared. I don't need you dragging me down. Go back to the forest and await word.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #82708 /* ~You've spent weeks under the heel of the Sharrans. You're weak, unprepared. I don't need you dragging me down. Go back to the forest and await word.~ */ GOTO 49
  IF ~~ THEN REPLY #82709 /* ~You're right. Forward!~ */ DO ~SetGlobal("ohr_cuddy_plot","global",8)
SetGlobal("ohr_dwarves_freed","global",4)
~ EXIT
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #82710 /* ~All right. We'll play it your way—for now.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",7)
SetGlobal("ohr_dwarves_freed","global",3)
SetGlobalTimer("ohr_dwarves_assault","global",300)
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 46.2
  SAY #82711 /* ~I don't like leaving the fate of my home in the hands of a stranger. But I'll do as you say—for now.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",1)
SetGlobal("ohr_dwarves_freed","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 46.1 46.3
  SAY #82712 /* ~We've waited long enough—too long—already. My dwarves of Deepstone—FORWARD!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_cuddy_plot","global",8)
SetGlobal("ohr_dwarves_freed","global",4)
~ EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,1)
~ THEN BEGIN 50 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,2)
~ THEN BEGIN 51 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,3)
~ THEN BEGIN 52 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,4)
~ THEN BEGIN 53 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,5)
~ THEN BEGIN 54 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
OR(2)
RandomNum(10,6)
RandomNum(10,7)
~ THEN BEGIN 55 // from:
  SAY #84593 /* ~You must rid Deepstone of the Dark Moon.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,8)
~ THEN BEGIN 56 // from:
  SAY #84595 /* ~What're you standin' round here for, then? Git to the mountain and finish the bloody job!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,9)
~ THEN BEGIN 57 // from:
  SAY #84596 /* ~The Sharrans have no idea what's coming for them.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,10)
~ THEN BEGIN 58 // from:
  SAY #84597 /* ~Deepstone will have its revenge on the servants of Shar.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,6)
~ THEN BEGIN 59 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,7)
~ THEN BEGIN 60 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,8)
~ THEN BEGIN 61 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,9)
~ THEN BEGIN 62 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,10)
~ THEN BEGIN 63 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,1)
~ THEN BEGIN 64 // from:
  SAY #84598 /* ~Cheers for <CHARNAME>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,2)
~ THEN BEGIN 65 // from:
  SAY #84599 /* ~<CHARNAME>! Huzzah!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,3)
~ THEN BEGIN 66 // from:
  SAY #84600 /* ~Deepstone has crushed the defilers!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,4)
~ THEN BEGIN 67 // from:
  SAY #84601 /* ~The day belongs to Deepstone!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,5)
~ THEN BEGIN 68 // from:
  SAY #84602 /* ~This is so great.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,6)
~ THEN BEGIN 69 // from:
  SAY #84603 /* ~Well done, <CHARNAME>. Deepstone is forever in your debt.~ */
  IF ~~ THEN EXIT
END
