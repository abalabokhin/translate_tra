// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DDAVIN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDAVIN~

IF ~  NumberOfTimesTalkedTo(0)
Global("7004_Slave_Run","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #9765 /* ~So the giants have new lackeys. What is it that you want of me?~ */
  IF ~~ THEN REPLY #9816 /* ~I do not serve the giants.~ */ GOTO 2
  IF ~~ THEN REPLY #9817 /* ~Nothing. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("7004_Slave_Run","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #9815 /* ~So you return. What do you want of me?~ */
  IF ~~ THEN REPLY #8806 /* ~I would ask you some questions.~ */ DO ~AddJournalEntry(34294,QUEST)
~ GOTO 3
  IF ~  Global("Free_Davin","GLOBAL",1)
~ THEN REPLY #9818 /* ~You asked me to free you from slavery. I will make an effort to do so, although I foresee this as a difficult task.~ */ DO ~SetGlobal("Free_Davin","GLOBAL",3)
~ GOTO 10
  IF ~  Global("Free_Davin","GLOBAL",2)
~ THEN REPLY #9818 /* ~You asked me to free you from slavery. I will make an effort to do so, although I foresee this as a difficult task.~ */ DO ~SetGlobal("Free_Davin","GLOBAL",3)
~ GOTO 10
  IF ~  Global("Free_Davin","GLOBAL",3)
~ THEN REPLY #9820 /* ~I have been working toward earning you your freedom.~ */ GOTO 19
  IF ~  Global("Kill_Frost","GLOBAL",1)
~ THEN REPLY #9821 /* ~You asked me to kill the creature that the slaves are being sacrificed to. I will do it.~ */ DO ~SetGlobal("Kill_Frost","GLOBAL",3)
~ GOTO 21
  IF ~  Global("Kill_Frost","GLOBAL",2)
~ THEN REPLY #9821 /* ~You asked me to kill the creature that the slaves are being sacrificed to. I will do it.~ */ DO ~SetGlobal("Kill_Frost","GLOBAL",3)
~ GOTO 21
  IF ~  Global("Kill_Frost","GLOBAL",3)
~ THEN REPLY #9825 /* ~I have been working toward slaying the beast that the slaves are being sacrificed to.~ */ GOTO 22
  IF ~~ THEN REPLY #9817 /* ~Nothing. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #9827 /* ~I find that hard to believe... but let us suppose for the moment that it is true. What is it that you want of me?~ */
  IF ~~ THEN REPLY #8806 /* ~I would ask you some questions.~ */ GOTO 3
  IF ~~ THEN REPLY #9817 /* ~Nothing. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0 4.0 15.0 16.0 17.1 18.0
  SAY #9829 /* ~Then ask them.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 4
  IF ~  GlobalLT("Kill_Frost","GLOBAL",4)
~ THEN REPLY #1500 /* ~What are you doing here?~ */ DO ~AddJournalEntry(16528,INFO)
~ GOTO 5
  IF ~~ THEN REPLY #9831 /* ~Do you know anything about these caverns?~ */ GOTO 15
  IF ~~ THEN REPLY #9832 /* ~Is there anything you can tell me about the giants?~ */ GOTO 16
  IF ~~ THEN REPLY #9833 /* ~That skeleton over there. I find it fascinating. Do you know anything about it?~ */ GOTO 17
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #9835 /* ~My name is Davin Berenson. I am at your service. Is there something else you would ask of me?~ */
  IF ~~ THEN REPLY #9836 /* ~Yes, I have more questions.~ */ GOTO 3
  IF ~~ THEN REPLY #9837 /* ~No, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #9838 /* ~I am a slave. As a matter of fact, all the people that you see here are slaves. However, we will not be slaves for much longer.~ */
  IF ~~ THEN REPLY #9839 /* ~Why do you say that?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #9840 /* ~Every day, the giants come here and take one of us away. Whoever is taken is never seen again. Our numbers are dwindling, so it is only a matter of time before we are slaves no more.~ */
  IF ~~ THEN REPLY #9841 /* ~What happens to the ones who are taken away?~ */ DO ~AddJournalEntry(15744,INFO)
~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #9842 /* ~They are sacrificed to some... creature that lives here in the caverns. I know this because the giants gloat over our fate as they lead their chosen victim off.~ */
  IF ~  Global("SPRITE_IS_DEADFrostbite","GLOBAL",1)
~ THEN REPLY #9843 /* ~The creature you speak of is dead. There will be no more sacrifices.~ */ DO ~AddXP2DA("Level_10_Hard")
DisplayStringNoNameDlg(Myself,9793)
SetGlobal("Kill_Frost","GLOBAL",4)
AddJournalEntry(34291,QUEST_DONE)
EraseJournalEntry(34294)
EraseJournalEntry(2097)
EraseJournalEntry(2119)
EraseJournalEntry(3422)
EraseJournalEntry(19286)
EraseJournalEntry(20256)
EraseJournalEntry(23442)
~ GOTO 8
  IF ~~ THEN REPLY #9844 /* ~That is a terrible fate that none should suffer. I would end it if it were in my power.~ */ DO ~AddJournalEntry(34290,INFO)
~ GOTO 20
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #9845 /* ~Oh? How do you know this to be true?~ */
  IF ~~ THEN REPLY #9846 /* ~I am the slayer of the creature.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 21.0 22.0
  SAY #9847 /* ~That is excellent news. You have saved us from a horrible fate. However, we are still in a desperate situation since the giants hold us captive here. I would ask that you free us.~ */
  IF ~~ THEN REPLY #9848 /* ~Yes, I will make an effort to do so. I foresee this as a difficult task, though.~ */ DO ~SetGlobal("Free_Davin","GLOBAL",3)
AddJournalEntry(34294,QUEST)
~ GOTO 10
  IF ~~ THEN REPLY #9849 /* ~No, I have no desire to fight the frost giants. Farewell for now.~ */ DO ~SetGlobal("Free_Davin","GLOBAL",2)
AddJournalEntry(6951,INFO)
~ EXIT
  IF ~~ THEN REPLY #9850 /* ~I will consider it. Farewell for now.~ */ DO ~SetGlobal("Free_Davin","GLOBAL",1)
AddJournalEntry(2098,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.1 1.2 9.0
  SAY #9851 /* ~Yes... but I think I know how it may be accomplished...~ */
  IF ~~ THEN REPLY #9853 /* ~Oh? Please tell me.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #9855 /* ~There are only two paths out of here. One lies through the heart of the giants' domain, and they know we cannot pass through without being seen. The other is a small cave to the north of here. The giants only place one guard upon us to prevent us from entering that cave and gaining our freedom.~ */
  IF ~~ THEN REPLY #9864 /* ~Do you know what lies within this cave?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #9867 /* ~Well... no. Perhaps you should start your quest by scouting the cave and removing any... *hazards* there before removing the guard.~ */
  IF ~  Global("SPRITE_IS_DEADKontik","GLOBAL",0)
~ THEN REPLY #9869 /* ~Very well. I shall do so. Farewell.~ */ DO ~SetGlobal("Explore_Cave","GLOBAL",3)
AddJournalEntry(2097,QUEST)
~ EXIT
  IF ~  Global("SPRITE_IS_DEADKontik","GLOBAL",1)
~ THEN REPLY #9872 /* ~I have done so already. You need fear nothing in the cave.~ */ DO ~AddJournalEntry(2119,QUEST)
~ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #9878 /* ~That is good news indeed. Then you need only eliminate the guard without alerting the giants.~ */
  IF ~  Global("SPRITE_IS_DEADGorg","GLOBAL",0)
~ THEN REPLY #9869 /* ~Very well. I shall do so. Farewell.~ */ DO ~SetGlobal("Kill_Gorg","GLOBAL",3)
AddJournalEntry(3422,QUEST)
~ EXIT
  IF ~  Global("SPRITE_IS_DEADGorg","GLOBAL",1)
~ THEN REPLY #9879 /* ~I have done so already. It seems there are no obstacles to your freedom. Leave now, while you can.~ */ DO ~SetGlobal("Free_Davin","GLOBAL",4)
AddJournalEntry(2083,QUEST_DONE)
EraseJournalEntry(34294)
EraseJournalEntry(2097)
EraseJournalEntry(2119)
EraseJournalEntry(3422)
EraseJournalEntry(19286)
EraseJournalEntry(20256)
EraseJournalEntry(23442)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.1 19.1
  SAY #9880 /* ~You... I... my friend, that is excellent news! I thank you from the bottom of my heart. Forgive me for cutting our conversation short, but we will be leaving now. Thank you for all that you have done for us.~ */
  IF ~~ THEN REPLY #9881 /* ~Farewell, Davin.~ */ DO ~AddXP2DA("Level_10_Very_hard")
DisplayStringNoNameDlg(Myself,9806)
SetGlobal("7004_Slave_Run","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 3.2
  SAY #9882 /* ~I am sorry, but there is nothing I can tell you. My experience in these caverns has been limited to this small area you see here.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 3.3
  SAY #9892 /* ~The giants have shown themselves to be brutal, cruel, and stupid. However, at times they show cunning that astounds me considering their lack of intelligence. I know nothing more of them.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 3.4
  SAY #9897 /* ~That skeleton... I feel shivers travel up my spine every time I lay eyes upon it... but I have no idea what it is. I suppose it could be the remains of a great wyrm. Perhaps that is why this is known as Wyrm's Tooth Glacier. Who is to say?~ */
  IF ~~ THEN REPLY #9898 /* ~Why does it frighten you so?~ */ GOTO 18
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #9901 /* ~A man spends a lifetime hearing tales of such creatures and in that lifetime he will see nary a one. Tales of the boogieman, ghosts, and dragons—in time you begin to think they are nothing but tales spun to frighten small children... I never believed in dragons till I saw that skeleton. Now I wonder just how many of those other tales may be true and what really lies out there in the world...~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 3
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 1.3
  SAY #9911 /* ~Yes, and we are all very grateful. How goes the task?~ */
  IF ~  Global("SPRITE_IS_DEADJoril","GLOBAL",1)
~ THEN REPLY #9912 /* ~I have slain the giant leader, Joril. You are free to leave by that path.~ */ DO ~SetGlobal("7004_Slave_Run","GLOBAL",2)
AddJournalEntry(34287,QUEST_DONE)
EraseJournalEntry(34294)
EraseJournalEntry(2097)
EraseJournalEntry(2119)
EraseJournalEntry(3422)
EraseJournalEntry(19286)
EraseJournalEntry(20256)
EraseJournalEntry(23442)
~ GOTO 24
  IF ~  Global("SPRITE_IS_DEADKontik","GLOBAL",1)
Global("SPRITE_IS_DEADGorg","GLOBAL",1)
~ THEN REPLY #9922 /* ~I have cleared the north cave of any *hazards* and slain the guard. You are free to go now.~ */ DO ~SetGlobal("7004_Slave_Run","GLOBAL",1)
AddJournalEntry(23535,QUEST_DONE)
EraseJournalEntry(34294)
EraseJournalEntry(2097)
EraseJournalEntry(2119)
EraseJournalEntry(3422)
EraseJournalEntry(19286)
EraseJournalEntry(20256)
EraseJournalEntry(23442)
~ GOTO 14
  IF ~  Global("SPRITE_IS_DEADKontik","GLOBAL",1)
Global("SPRITE_IS_DEADGorg","GLOBAL",0)
~ THEN REPLY #9924 /* ~I have cleared the north cave of any *hazards* for you. I will go and slay the guard now. Farewell.~ */ DO ~SetGlobal("Kill_Gorg","GLOBAL",3)
AddJournalEntry(23442,QUEST)
~ EXIT
  IF ~  Global("SPRITE_IS_DEADGorg","GLOBAL",1)
Global("SPRITE_IS_DEADKontik","GLOBAL",0)
~ THEN REPLY #9929 /* ~I have slain the guard. I will go and clear the north cave for you now. Farewell.~ */ DO ~AddJournalEntry(19286,QUEST)
~ EXIT
  IF ~~ THEN REPLY #9933 /* ~I am working on it. I will return when I have completed the task.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 7.1
  SAY #9935 /* ~I pray that this is not some evil game of deception that you are playing with me... If what you say is true, then by all means go and slay the beast.~ */
  IF ~~ THEN REPLY #9936 /* ~Yes, I will make an effort to do so. Where can this creature be found?~ */ DO ~SetGlobal("Kill_Frost","GLOBAL",3)
AddJournalEntry(20256,QUEST)
~ GOTO 23
  IF ~~ THEN REPLY #9937 /* ~No, I have no desire to fight some unknown beast. Farewell for now.~ */ DO ~SetGlobal("Kill_Frost","GLOBAL",2)
AddJournalEntry(20214,INFO)
~ EXIT
  IF ~~ THEN REPLY #9850 /* ~I will consider it. Farewell for now.~ */ DO ~SetGlobal("Kill_Frost","GLOBAL",1)
AddJournalEntry(34234,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 1.4 1.5
  SAY #9942 /* ~A heroic task that I am certain you can accomplish. Good luck to you and thank you.~ */
  IF ~  Global("SPRITE_IS_DEADFrostbite","GLOBAL",1)
~ THEN REPLY #9944 /* ~I have already slain the beast. You need no longer fear it.~ */ DO ~AddXP2DA("Level_12_Hard")
DisplayStringNoNameDlg(Myself,9793)
SetGlobal("Kill_Frost","GLOBAL",4)
~ GOTO 9
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 1.6
  SAY #9947 /* ~Yes, and we are all very grateful. How goes the task?~ */
  IF ~  Global("SPRITE_IS_DEADFrostbite","GLOBAL",1)
~ THEN REPLY #9948 /* ~I have slain the beast. You need no longer fear it.~ */ DO ~AddXP2DA("Level_12_Hard")
DisplayStringNoNameDlg(Myself,9793)
SetGlobal("Kill_Frost","GLOBAL",4)
AddJournalEntry(34281,QUEST_DONE)
EraseJournalEntry(34294)
EraseJournalEntry(2097)
EraseJournalEntry(2119)
EraseJournalEntry(3422)
EraseJournalEntry(19286)
EraseJournalEntry(20256)
EraseJournalEntry(23442)
~ GOTO 9
  IF ~  Global("SPRITE_IS_DEADFrostbite","GLOBAL",0)
~ THEN REPLY #9952 /* ~I have yet to complete the quest but I am working on it. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.0
  SAY #17354 /* ~I am not certain. I have seen the giants lead their victim to the south upon leaving this cavern. The beast must lie in that direction.~ */
  IF ~~ THEN REPLY #17355 /* ~I see. I will begin my search there. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 19.0
  SAY #18355 /* ~You... I... my friend, that is excellent news! I thank you from the bottom of my heart. Forgive me for cutting our conversation short, but we will be leaving now. Thank you for all that you have done for us.~ */
  IF ~~ THEN REPLY #9881 /* ~Farewell, Davin.~ */ DO ~AddXP2DA("Level_10_Very_hard")
DisplayStringNoNameDlg(Myself,9806)
~ EXIT
END
