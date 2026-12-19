// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNGHALL.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNGHALL~

IF ~  Global("ohn_ghallus_plot","oh6300",8)
~ THEN BEGIN 0 // from:
  SAY #93201 /* ~I AM FREE, WITCH! Your death will make that even sweeter.~ [OH93201] */
  IF ~~ THEN DO ~SetGlobal("ohn_ghallus_plot","oh6300",9)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
FaceObject("ohnlanne")
~ EXTERN ~OHNLANNE~ 16
END

IF ~  Global("ohn_ghallus_plot","oh6300",1)
!Global("ohn_rws_dead","oh6300",1)
!Global("ohn_mercs_dead","oh6300",1)
!GlobalGT("ohn_fadell_plot","oh6300",6)
~ THEN BEGIN 1 // from:
  SAY #93227 /* ~You! Mercenary? A customer to buy me? I am champion! I am Ghallus! The bloodlust is on me; buy me and I eat your heart.~ [OH93227] */
  IF ~~ THEN REPLY #93228 /* ~I am <CHARNAME>. I am not a mercenary, nor do I want to purchase you. I would see you free.~ */ DO ~SetGlobal("ohn_ghallus_plot","oh6300",2)
~ GOTO 3
  IF ~~ THEN REPLY #93229 /* ~Who I am is not important. What are you doing in that cage, Ghallus?~ */ DO ~SetGlobal("ohn_ghallus_plot","oh6300",2)
~ GOTO 2
  IF ~~ THEN REPLY #93230 /* ~It is none of your concern. Farewell.~ */ DO ~SetGlobal("ohn_ghallus_plot","oh6300",2)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.1 3.0
  SAY #93231 /* ~For five years I fought. Fought, bled, and won! No gladiator in Thay dare face me. Then, I escaped. Fled. But they caught me. Now I am here. No master in Thay want me. I am powerful! Dangerous! No one dare face me. No one dare trust me.~ [OH93231] */
  IF ~~ THEN REPLY #93232 /* ~Let me help you. The lock is too intricate and the door too strong to open without a key. Do you know where it is?~ */ GOTO 6
  IF ~~ THEN REPLY #93233 /* ~I may be able to free you. I would like some information first, however.~ */ GOTO 4
  IF ~~ THEN REPLY #93234 /* ~I see. Thanks for the tale, but I have tasks I must do.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #93235 /* ~You would free me? Why?~ [OH93235] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #93236 /* ~I know nothing, only bars of cage and fights. ~ [OH93236] */
  IF ~~ THEN REPLY #93237 /* ~Very well. Perhaps I can help you. What must I do?~ */ GOTO 6
  IF ~~ THEN REPLY #93238 /* ~I could free you. But can I trust you?~ */ GOTO 5
  IF ~~ THEN REPLY #93239 /* ~In that case, speaking to you is a waste of my time. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #93240 /* ~I want freedom. Trust that. If you free me, you need not fear me.~ [OH93240] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.0 4.0 5.0
  SAY #93241 /* ~Find key. The witch Lanneth has one. There is at least one more. One of the wizards who watched me fight has key. I saw him put prisoner in cell.~ [OH93241] */
  IF ~~ THEN REPLY #93242 /* ~Perhaps I can steal it from him—or force it from him.~ */ DO ~SetGlobal("ohn_know_slave_key","OH6300",1)
~ GOTO 7
  IF ~~ THEN REPLY #93243 /* ~This sounds like too much trouble. Farewell.~ */ DO ~SetGlobal("ohn_know_slave_key","OH6300",1)
SetGlobal("ohn_ghallus_key_journal","locals",1)
AddJournalEntry(94487,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #93244 /* ~Yes. But even if doors are open, we are not free. The mercenaries kill us. I am strong. Others are weak.~ [OH93244] */
  IF ~~ THEN REPLY #93245 /* ~You would prefer that I got rid of the mercenaries first somehow.~ */ DO ~SetGlobal("ohn_ghallus_key_journal","locals",1)
AddJournalEntry(94485,QUEST)
~ GOTO 8
  IF ~~ THEN REPLY #93246 /* ~But what if I can't find a way to get rid of the mercenaries?~ */ DO ~SetGlobal("ohn_ghallus_key_journal","locals",1)
AddJournalEntry(94485,QUEST)
~ GOTO 9
  IF ~~ THEN REPLY #93243 /* ~This sounds like too much trouble. Farewell.~ */ DO ~SetGlobal("ohn_ghallus_key_journal","locals",1)
AddJournalEntry(94485,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #93248 /* ~Yes. I kill many already. Will kill more if needed. But other slaves not so strong of arm or hard of heart.~ [OH93248] */
  IF ~  !IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("korgan")
!IfValidForPartyDialogue("keldorn")
!IfValidForPartyDialogue("neera")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXIT
  IF ~  !IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("korgan")
!IfValidForPartyDialogue("keldorn")
IfValidForPartyDialogue("neera")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~NEERAJ~ 98
  IF ~  !IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("korgan")
IfValidForPartyDialogue("keldorn")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~KELDORJ~ 290
  IF ~  !IfValidForPartyDialogue("aerie")
IfValidForPartyDialogue("korgan")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~KORGANJ~ 245
  IF ~  IfValidForPartyDialogue("aerie")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~AERIEJ~ 238
  IF ~~ THEN REPLY #93250 /* ~But what if I can't find a way to get rid of the mercenaries?~ */ GOTO 9
  IF ~~ THEN REPLY #93243 /* ~This sounds like too much trouble. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1 8.5
  SAY #93248 /* ~Yes. I kill many already. Will kill more if needed. But other slaves not so strong of arm or hard of heart.~ [OH93248] */
  IF ~  !IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("korgan")
!IfValidForPartyDialogue("keldorn")
!IfValidForPartyDialogue("neera")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXIT
  IF ~  !IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("korgan")
!IfValidForPartyDialogue("keldorn")
IfValidForPartyDialogue("neera")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~NEERAJ~ 98
  IF ~  !IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("korgan")
IfValidForPartyDialogue("keldorn")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~KELDORJ~ 290
  IF ~  !IfValidForPartyDialogue("aerie")
IfValidForPartyDialogue("korgan")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~KORGANJ~ 245
  IF ~  IfValidForPartyDialogue("aerie")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~AERIEJ~ 238
  IF ~~ THEN REPLY #93252 /* ~But you would prefer that I somehow got rid of the mercenaries first?~ */ GOTO 10
  IF ~~ THEN REPLY #93243 /* ~This sounds like too much trouble. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.5
  SAY #102527 /* ~Yes. Crush them.~ */
  IF ~  !IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("korgan")
!IfValidForPartyDialogue("keldorn")
!IfValidForPartyDialogue("neera")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXIT
  IF ~  !IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("korgan")
!IfValidForPartyDialogue("keldorn")
IfValidForPartyDialogue("neera")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~NEERAJ~ 98
  IF ~  !IfValidForPartyDialogue("aerie")
!IfValidForPartyDialogue("korgan")
IfValidForPartyDialogue("keldorn")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~KELDORJ~ 290
  IF ~  !IfValidForPartyDialogue("aerie")
IfValidForPartyDialogue("korgan")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~KORGANJ~ 245
  IF ~  IfValidForPartyDialogue("aerie")
~ THEN REPLY #93249 /* ~I will do what I can. I'll be back shortly.~ */ EXTERN ~AERIEJ~ 238
  IF ~~ THEN REPLY #93243 /* ~This sounds like too much trouble. Farewell.~ */ EXIT
END

IF ~  Global("ohn_ghallus_plot","oh6300",1)
OR(2)
Global("ohn_rws_dead","oh6300",1)
GlobalGT("ohn_fadell_plot","oh6300",6)
OR(2)
Global("ohn_mercs_dead","oh6300",1)
GlobalGT("ohn_fadell_plot","oh6300",6)
~ THEN BEGIN 11 // from:
  SAY #93264 /* ~You! You have come to free me?!~ [OH93264] */
  IF ~  PartyHasItem("ohnkey02")
~ THEN REPLY #93265 /* ~Yes. Here is the key.~ */ DO ~SetCutSceneLite(TRUE)
SetInterrupt(FALSE)
FadeToColor([20.0],0)
Wait(1)
SetGlobal("ohn_ghallus_plot","oh6300",3)
SetGlobal("ohn_release_slaves","oh6300",1)
TakePartyItemNum("ohnkey02",1)
Unlock("Door0010")
OpenDoor("Door0010")
ChangeEnemyAlly(Myself,GOODBUTBLUE)
JumpToPoint([1280.1725])
Wait(3)
FadeFromColor([20.0],0)
SetInterrupt(TRUE)
StartDialogNoSet(Player1)
~ EXIT
  IF ~~ THEN REPLY #93266 /* ~Not yet. Where might I find the key?~ */ DO ~SetGlobal("ohn_ghallus_plot","oh6300",2)
~ GOTO 16
  IF ~~ THEN REPLY #93267 /* ~Not yet.~ */ DO ~SetGlobal("ohn_ghallus_plot","oh6300",2)
~ EXIT
END

IF ~  Global("ohn_ghallus_plot","oh6300",2)
~ THEN BEGIN 12 // from:
  SAY #93264 /* ~You! You have come to free me?!~ [OH93264] */
  IF ~  PartyHasItem("ohnkey02")
~ THEN REPLY #93265 /* ~Yes. Here is the key.~ */ DO ~SetCutSceneLite(TRUE)
SetInterrupt(FALSE)
FadeToColor([20.0],0)
Wait(1)
SetGlobal("ohn_ghallus_plot","oh6300",3)
SetGlobal("ohn_release_slaves","oh6300",1)
TakePartyItemNum("ohnkey02",1)
Unlock("Door0010")
OpenDoor("Door0010")
SetGlobal("ohn_ghallus_key","oh6300",2)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
JumpToPoint([1280.1725])
Wait(3)
FadeFromColor([20.0],0)
SetInterrupt(TRUE)
StartDialogNoSet(Player1)
~ EXIT
  IF ~~ THEN REPLY #93266 /* ~Not yet. Where might I find the key?~ */ GOTO 16
  IF ~~ THEN REPLY #93267 /* ~Not yet.~ */ EXIT
END

IF ~  Global("ohn_ghallus_plot","oh6300",3)
~ THEN BEGIN 13 // from:
  SAY #93268 /* ~Ah! This is good! ~ [OH93268] */
  IF ~  GlobalGT("ohn_fadell_plot","oh6300",6)
~ THEN GOTO 14
  IF ~  Global("ohn_fadell_plot","oh6300",1)
Global("ohn_rws_dead","oh6300",1)
Global("ohn_mercs_dead","oh6300",1)
~ THEN GOTO 14
  IF ~  !GlobalGT("ohn_fadell_plot","oh6300",5)
OR(2)
!Global("ohn_rws_dead","oh6300",1)
!Global("ohn_mercs_dead","oh6300",1)
~ THEN GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1
  SAY #93269 /* ~You have cleared our way. This too is good! Come, friends! We do not taste freedom now. We drink it!~ [OH93269] */
  IF ~  Global("ohn_ghallus_key","oh6300",2)
~ THEN DO ~AddJournalEntry(94488,QUEST_DONE)
SetGlobal("ohn_ghallus_plot","oh6300",4)
~ EXIT
  IF ~  !Global("ohn_ghallus_key","oh6300",2)
~ THEN DO ~AddJournalEntry(94488,QUEST_DONE)
SetCutSceneLite(TRUE)
SetInterrupt(FALSE)
FadeToColor([20.0],0)
Wait(1)
SetGlobal("ohn_ghallus_plot","oh6300",3)
SetGlobal("ohn_release_slaves","oh6300",1)
OpenDoor("Door0010")
ChangeEnemyAlly(Myself,GOODBUTBLUE)
JumpToPoint([1280.1725])
Wait(3)
FadeFromColor([20.0],0)
SetGlobal("ohn_ghallus_plot","oh6300",4)
SetInterrupt(TRUE)
SetCutSceneLite(FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.2
  SAY #93270 /* ~The mercenaries still carry on nearby. Too bad for them. We will fight. Come, friends! We have a taste of freedom now. Soon, we drink deep of it!~ [OH93270] */
  IF ~  Global("ohn_ghallus_key","oh6300",2)
~ THEN DO ~EraseJournalEntry(94484)
EraseJournalEntry(94485)
EraseJournalEntry(94486)
EraseJournalEntry(94487)
EraseJournalEntry(94488)
AddJournalEntry(94489,QUEST_DONE)
SetGlobal("ohn_ghallus_plot","oh6300",5)
~ EXIT
  IF ~  !Global("ohn_ghallus_key","oh6300",2)
~ THEN DO ~EraseJournalEntry(94484)
EraseJournalEntry(94485)
EraseJournalEntry(94486)
EraseJournalEntry(94487)
EraseJournalEntry(94488)
AddJournalEntry(94489,QUEST_DONE)
SetCutSceneLite(TRUE)
SetInterrupt(FALSE)
FadeToColor([20.0],0)
Wait(1)
SetGlobal("ohn_ghallus_plot","oh6300",3)
SetGlobal("ohn_release_slaves","oh6300",1)
OpenDoor("Door0010")
ChangeEnemyAlly(Myself,GOODBUTBLUE)
JumpToPoint([1280.1725])
Wait(3)
FadeFromColor([20.0],0)
SetGlobal("ohn_ghallus_plot","oh6300",5)
SetInterrupt(TRUE)
SetCutSceneLite(FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 11.1 12.1
  SAY #93271 /* ~Lanneth has one key. There is at least one other held by a Red Wizard.~ [OH93271] */
  IF ~  Global("ohn_ghallus_key_journal","locals",1)
~ THEN REPLY #93272 /* ~I have another question for you.~ */ GOTO 17
  IF ~  Global("ohn_ghallus_key_journal","locals",0)
~ THEN REPLY #93272 /* ~I have another question for you.~ */ DO ~SetGlobal("ohn_ghallus_key_journal","locals",1)
AddJournalEntry(94487,QUEST)
~ GOTO 17
  IF ~  Global("ohn_ghallus_key_journal","locals",1)
~ THEN REPLY #93273 /* ~Thank you. Farewell, Ghallus.~ */ EXIT
  IF ~  Global("ohn_ghallus_key_journal","locals",0)
~ THEN REPLY #93273 /* ~Thank you. Farewell, Ghallus.~ */ DO ~SetGlobal("ohn_ghallus_key_journal","locals",1)
AddJournalEntry(94487,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #93274 /* ~No more talk. Get key!~ [OH93274] */
  IF ~~ THEN EXIT
END

IF ~  Global("ohn_ghallus_plot","oh6300",9)
Global("ohn_rws_lann_dead","oh6300",1)
Global("ohn_lanneth_teleport","oh6300",1)
!Dead("ohnlanne")
!Detect([ENEMY])
~ THEN BEGIN 18 // from:
  SAY #93161 /* ~You are surprised to see me?~ [OH93161] */
  IF ~~ THEN REPLY #93162 /* ~Pleasantly surprised. How did you manage to find reinforcements?~ */ GOTO 19
  IF ~~ THEN REPLY #93163 /* ~Not so surprised. But how did you convince these guards to come?~ */ GOTO 19
  IF ~~ THEN REPLY #93164 /* ~Not at all. Thank you, Ghallus, and farewell.~ */ GOTO 21
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.1
  SAY #93165 /* ~It was not so hard. A minotaur attracts much attention in marketplace. Ha ha ha ha!~ [OH93165] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #93166 /* ~I told guards I was an escaped slave. They followed me back here. No, not followed—chased. But it work out in end.~ [OH93166] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 18.2 20.0
  SAY #93167 /* ~When in cage, I dreamed of the land called Silver Marches. That is where I go now.~ [OH93167] */
  IF ~~ THEN GOTO 22
  IF ~  Dead("ohnlanne")
~ THEN DO ~SetGlobal("ohn_ghallus_plot","oh6300",10)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #93168 /* ~I trust you can finish off the witch. My part is done. Farewell!~ [OH93168] */
  IF ~~ THEN DO ~SetGlobal("ohn_ghallus_plot","oh6300",10)
~ EXIT
END
