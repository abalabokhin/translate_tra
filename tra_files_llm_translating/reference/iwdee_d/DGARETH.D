// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGARETH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGARETH~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 25 even though they appear after this state */
~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3994 /* ~Greetings, I am Gareth. Oh my... You are armed and armored... Have you come to return us to slavery?~ */
  IF ~~ THEN REPLY #7835 /* ~No, I am not here to enslave you.~ */ GOTO 3
  IF ~  Global("Return_Slaves","GLOBAL",1)
~ THEN REPLY #7836 /* ~Yes, the salamanders want you back. You are to come with me.~ */ DO ~AddJournalEntry(34417,QUEST)
~ GOTO 18
END

IF WEIGHT #2 /* Triggers after states #: 25 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #4207 /* ~You have returned. What can I do for you?~ */
  IF ~  Global("Tell_Tale","GLOBAL",0)
~ THEN REPLY #7840 /* ~What is wrong?~ */ GOTO 4
  IF ~  GlobalGT("Return_Slaves","GLOBAL",0)
~ THEN REPLY #18627 /* ~The salamanders want you back. You are to come with me.~ */ GOTO 18
  IF ~  Global("Get_Key","GLOBAL",1)
~ THEN REPLY #18629 /* ~I said that I would consider helping you get the key to the exit from Kerish.~ */ GOTO 19
  IF ~  Global("Get_Key","GLOBAL",2)
~ THEN REPLY #18630 /* ~I have been thinking about helping you get the key to the exit from Kerish.~ */ GOTO 21
  IF ~  Global("Get_Key","GLOBAL",3)
~ THEN REPLY #18631 /* ~I have been trying to get the key to the exit from Kerish.~ */ GOTO 22
  IF ~  Global("Get_Key","GLOBAL",4)
~ THEN REPLY #18632 /* ~I am surprised to see you here, Gareth.~ */ GOTO 24
  IF ~  Global("SPRITE_IS_DEADHeard_Vera","GLOBAL",1)
Global("Know_Vera","GLOBAL",1)
~ THEN REPLY #18633 /* ~Gareth, I have seen Vera.~ */ GOTO 28
  IF ~~ THEN REPLY #7837 /* ~I will speak with you another time. Farewell.~ */ DO ~SetGlobal("Know_Gareth","GLOBAL",1)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 25 even though they appear after this state */
~  True()
Global("Know_Gareth","GLOBAL",1)
Global("Tell_Tale","GLOBAL",2)
~ THEN BEGIN 2 // from:
  SAY #4207 /* ~You have returned. What can I do for you?~ */
  IF ~~ THEN REPLY #7859 /* ~I see. Go on.~ */ GOTO 9
  IF ~  GlobalGT("Return_Slaves","GLOBAL",0)
~ THEN REPLY #18627 /* ~The salamanders want you back. You are to come with me.~ */ GOTO 18
  IF ~  Global("Get_Key","GLOBAL",1)
~ THEN REPLY #18629 /* ~I said that I would consider helping you get the key to the exit from Kerish.~ */ GOTO 19
  IF ~  Global("Get_Key","GLOBAL",2)
~ THEN REPLY #18630 /* ~I have been thinking about helping you get the key to the exit from Kerish.~ */ GOTO 21
  IF ~  Global("Get_Key","GLOBAL",3)
~ THEN REPLY #18631 /* ~I have been trying to get the key to the exit from Kerish.~ */ GOTO 22
  IF ~  Global("Get_Key","GLOBAL",4)
~ THEN REPLY #18632 /* ~I am surprised to see you here, Gareth.~ */ GOTO 24
  IF ~  Global("SPRITE_IS_DEADHeard_Vera","GLOBAL",1)
Global("Know_Vera","GLOBAL",1)
~ THEN REPLY #18633 /* ~Gareth, I have seen Vera.~ */ GOTO 28
  IF ~~ THEN REPLY #7837 /* ~I will speak with you another time. Farewell.~ */ DO ~SetGlobal("Know_Gareth","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #7839 /* ~Thank the gods. Then perhaps you would agree to help us? We are in a desperate situation.~ */
  IF ~  GlobalLT("Tell_Tale","GLOBAL",1)
~ THEN REPLY #7840 /* ~What is wrong?~ */ GOTO 4
  IF ~~ THEN REPLY #7837 /* ~I will speak with you another time. Farewell.~ */ DO ~SetGlobal("Know_Gareth","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0 3.0
  SAY #7842 /* ~The people you see here are all slaves. Recently we escaped our masters and fled here to this room.~ */
  IF ~~ THEN REPLY #7843 /* ~Who enslaved you?~ */ DO ~AddJournalEntry(34418,INFO)
~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #7844 /* ~I believe they are called frost salamanders. They have humanoid torsos, reptilian heads, and serpentine tails. They have an aura of cold about them and seem to thrive here in the glacier.~ */
  IF ~~ THEN REPLY #7845 /* ~I see. So how did you manage your escape?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #7846 /* ~That is a long tale... Will you listen?~ */
  IF ~~ THEN REPLY #7847 /* ~Yes, please begin.~ */ DO ~SetGlobal("Tell_Tale","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #7848 /* ~No, I don't have the time right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0 25.0
  SAY #7855 /* ~Very well... We were held captive in the building directly above this one. It appears to be some sort of museum. There are numerous display cases showing specimens of aquatic life, all of which have succumbed to the cold of the glacier and frozen solid.~ */
  IF ~~ THEN REPLY #7856 /* ~Wait. If your former masters are so close, why do they not just come and get you?~ */ DO ~AddJournalEntry(34416,INFO)
~ GOTO 8
  IF ~~ THEN REPLY #7857 /* ~Go on.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #7858 /* ~The temperature here is hot enough to cause them pain, and thus, they shun this place.~ */
  IF ~~ THEN REPLY #7859 /* ~I see. Go on.~ */ DO ~SetGlobal("Tell_Tale","GLOBAL",2)
~ GOTO 9
  IF ~~ THEN REPLY #7860 /* ~I have heard enough for now. We can speak of this again later. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.0 7.1 8.0
  SAY #7861 /* ~There was one room within the museum the salamanders avoided, and we were ordered never to enter there. So naturally, we began to wonder why. We did our best to try and sneak in to see what it was the salamanders feared, but with little success. Finally, a woman named Vera managed to do it!~ */
  IF ~~ THEN REPLY #7862 /* ~What did she find there?~ */ GOTO 10
  IF ~~ THEN REPLY #7860 /* ~I have heard enough for now. We can speak of this again later. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #7864 /* ~Ancient machinery—really old stuff, most of it in ruin. However, there was one device that emitted a soft glow and warmth! Vera realized that the warmth must be why the salamanders avoided the area. She also concluded the displays of the museum had not always been frozen—perhaps this machinery was what kept the cold at bay in the past.~ */
  IF ~~ THEN REPLY #7865 /* ~Interesting conclusion. Please continue.~ */ GOTO 11
  IF ~~ THEN REPLY #7860 /* ~I have heard enough for now. We can speak of this again later. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #7867 /* ~Vera felt that this was the chance of a lifetime. There was no way to know if either she or anyone else would ever gain access to this room again so she decided to take action. She began to fiddle with dials and knobs until suddenly an indicator began to pulse with a steady light. At once the room filled with a warm glow and the hum of power. Quietly she returned to tell us of her discovery.~ */
  IF ~~ THEN REPLY #7868 /* ~I see. So what happened next?~ */ DO ~AddJournalEntry(34413,INFO)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #7869 /* ~At first, nothing. For days we waited, always expecting the temperature to rise, but it never did. We had finally given up hope when, just yesterday, a commotion started and the salamanders fled this room in a flurry of confusion. Vera saw this as our one chance at freedom. We could not allow the salamanders time to reorganize and cut off our access to this room. So, she yelled for all of us to run to the stairs that led here. Many died in the attempt. We are the few who survived. If only Vera were here...~ */
  IF ~~ THEN REPLY #7870 /* ~Well done... Now, what is this desperate situation you said you were in?~ */ DO ~SetGlobal("Tell_Tale","GLOBAL",4)
~ GOTO 13
  IF ~  Global("Know_Vera","GLOBAL",0)
~ THEN REPLY #18635 /* ~Vera is not here? She did not escape with the rest of you?~ */ DO ~SetGlobal("Tell_Tale","GLOBAL",4)
~ GOTO 17
  IF ~  Global("Know_Vera","GLOBAL",1)
~ THEN REPLY #18636 /* ~Gareth, I have seen Vera.~ */ DO ~SetGlobal("Tell_Tale","GLOBAL",4)
~ GOTO 26
END

IF ~~ THEN BEGIN 13 // from: 12.0 17.0 27.0
  SAY #7871 /* ~We have no food or water. We are in the heart of enemy lands. We will surely die if we stay here... the maddening thing is, we *have* discovered another exit that leads back to the surface, but it is locked and we do not have the key.~ */
  IF ~~ THEN REPLY #7872 /* ~It is probably in the hands of the salamanders.~ */ GOTO 14
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #7873 /* ~It is probably in the possession of the salamanders. I suppose this is where you ask me to risk life and limb to get this key for you.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1
  SAY #7874 /* ~Yes. We believe that Kerish, their leader, has the key. Will you recover it for us?~ */
  IF ~~ THEN REPLY #7875 /* ~Hmm. Yes, I will try to get this key for you.~ */ DO ~SetGlobal("Get_Key","GLOBAL",3)
AddJournalEntry(34407,QUEST)
~ GOTO 15
  IF ~~ THEN REPLY #7876 /* ~Fight a building full of frost salamanders? I think not.~ */ DO ~SetGlobal("Get_Key","GLOBAL",2)
AddJournalEntry(34399,QUEST)
~ GOTO 16
  IF ~~ THEN REPLY #7877 /* ~I will think about it.~ */ DO ~SetGlobal("Get_Key","GLOBAL",1)
AddJournalEntry(34391,INFO)
~ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #7878 /* ~Your bravery and compassion are beyond compare. I do not know what to say other than thank you... which seems hardly enough under the circumstances. Please recover the key quickly. Our fate is in your hands.~ */
  IF ~~ THEN REPLY #7880 /* ~I will. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.1 14.2
  SAY #7881 /* ~I understand your reluctance to do this but you are our only hope. Please think the matter through and let me know if you change your mind.~ */
  IF ~~ THEN REPLY #7880 /* ~I will. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 12.1
  SAY #7884 /* ~I am sorry, but no. Vera never made it down here with the rest of us. The last I saw, there was a wave of salamanders between her and escape. I fear she is dead.~ */
  IF ~~ THEN REPLY #7885 /* ~I am sorry to hear that, Gareth. You mentioned being in a desperate situation. Can you tell me about it?~ */ DO ~SetGlobal("SPRITE_IS_DEADHeard_Vera","GLOBAL",1)
~ GOTO 13
END

IF ~~ THEN BEGIN 18 // from: 0.1 1.1 2.1
  SAY #7887 /* ~Never! We would rather die than return to slavery!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 1.2 2.2
  SAY #7888 /* ~Yes. Have you given any more thought to helping us? We desperately need the key to the exit.~ */
  IF ~~ THEN REPLY #7875 /* ~Hmm. Yes, I will try to get this key for you.~ */ DO ~SetGlobal("Get_Key","GLOBAL",3)
AddJournalEntry(34407,QUEST)
~ GOTO 20
  IF ~~ THEN REPLY #7889 /* ~Fight a building full of frost salamanders? I think not. Farewell.~ */ DO ~SetGlobal("Get_Key","GLOBAL",2)
AddJournalEntry(34399,QUEST)
~ EXIT
  IF ~~ THEN REPLY #7890 /* ~I am still thinking about it. Farewell for now.~ */ DO ~SetGlobal("Get_Key","GLOBAL",1)
AddJournalEntry(34391,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0 21.0
  SAY #7891 /* ~Your bravery and compassion are beyond compare. I do not know what to say other than thank you... which seems hardly enough under the circumstances. Please recover the key quickly. Our fate is in your hands.~ */
  IF ~~ THEN REPLY #7892 /* ~I will be going now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 1.3 2.3
  SAY #7893 /* ~Oh? I know you declined to help us, but we desperately need the key to the exit. Will you get it for us?~ */
  IF ~~ THEN REPLY #7875 /* ~Hmm. Yes, I will try to get this key for you.~ */ DO ~SetGlobal("Get_Key","GLOBAL",3)
AddJournalEntry(34407,QUEST)
~ GOTO 20
  IF ~~ THEN REPLY #7876 /* ~Fight a building full of frost salamanders? I think not.~ */ DO ~SetGlobal("Get_Key","GLOBAL",2)
AddJournalEntry(34399,QUEST)
~ EXIT
  IF ~~ THEN REPLY #7890 /* ~I am still thinking about it. Farewell for now.~ */ DO ~SetGlobal("Get_Key","GLOBAL",1)
AddJournalEntry(34391,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 1.4 2.4
  SAY #7897 /* ~Yes. Have you found the key? We desperately need it.~ */
  IF ~  PartyHasItem("KeyDug")
~ THEN REPLY #7898 /* ~Yes, I have the key.~ */ DO ~SetGlobal("Get_Key","GLOBAL",4)
SetGlobal("Slaves_Free_1","GLOBAL",1)
TakePartyItem("KeyDug")
AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,8560)
~ JOURNAL #34387 /* ~We gave Gareth the key that unlocks the door to the passage leading to the surface. Now he and the other slaves can escape to safety.~ */ GOTO 23
  IF ~  !PartyHasItem("KeyDug")
~ THEN REPLY #7899 /* ~No, not yet. I am still searching. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #7900 /* ~Oh my... You have done it! I will tell everyone to prepare to leave here immediately. Thank you so much for what you have done.~ */
  IF ~~ THEN REPLY #7901 /* ~You are welcome, Gareth. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 1.5 2.5
  SAY #7905 /* ~We are preparing to leave at this very moment. Thank you for your help, friend.~ */
  IF ~~ THEN REPLY #7906 /* ~You are welcome, Gareth.~ */ EXIT
END

IF WEIGHT #0 ~  Global("Tell_Tale","GLOBAL",1)
~ THEN BEGIN 25 // from:
  SAY #7907 /* ~Hello again. Have you come to finish our conversation?~ */
  IF ~~ THEN REPLY #7908 /* ~Yes, please start at the beginning and relate your tale to me again.~ */ GOTO 7
  IF ~~ THEN REPLY #7909 /* ~No, not at this time. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 12.2
  SAY #18358 /* ~What? Where is she? Is she all right?~ */
  IF ~  Global("SPRITE_IS_DEADVera","GLOBAL",0)
~ THEN REPLY #18359 /* ~She is safe and in hiding. That is all that I can say.~ */ DO ~AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,18366)
~ GOTO 27
  IF ~  Global("SPRITE_IS_DEADVera","GLOBAL",1)
~ THEN REPLY #7886 /* ~I am sorry to say that she is dead, Gareth.~ */ DO ~AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,18639)
~ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0 26.1
  SAY #18360 /* ~I see... Well, thank you for telling me. I will let the others know the news.~ */
  IF ~~ THEN REPLY #18640 /* ~You are welcome, Gareth. You mentioned a desperate situation that you are in. Can you tell me about it?~ */ DO ~SetGlobal("SPRITE_IS_DEADHeard_Vera","GLOBAL",4)
~ GOTO 13
END

IF ~~ THEN BEGIN 28 // from: 1.6 2.6
  SAY #18641 /* ~What? Where is she? Is she all right?~ */
  IF ~  Global("SPRITE_IS_DEADVera","GLOBAL",0)
~ THEN REPLY #18359 /* ~She is safe and in hiding. That is all that I can say.~ */ DO ~AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,18366)
~ GOTO 29
  IF ~  Global("SPRITE_IS_DEADVera","GLOBAL",1)
~ THEN REPLY #7886 /* ~I am sorry to say that she is dead, Gareth.~ */ DO ~AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,18639)
~ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0 28.1
  SAY #18644 /* ~I see... Well, thank you for telling me. I will let the others know the news.~ */
  IF ~~ THEN REPLY #18645 /* ~You are welcome, Gareth. Farewell.~ */ DO ~SetGlobal("SPRITE_IS_DEADHeard_Vera","GLOBAL",4)
~ EXIT
END
