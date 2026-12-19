// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DPURVIS.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DPURVIS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~  Global("Body_Count","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #26031 /* ~You needs a hole?~ */
  IF ~~ THEN REPLY #26050 /* ~I beg your pardon?~ */ DO ~SetGlobal("Spoke_To_Purvis","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #26051 /* ~Uh... no thanks. Farewell.~ */ DO ~SetGlobal("Spoke_To_Purvis","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #26032 /* ~I digs a hole for you? I digs good... good an' deep so's there is no stink.~ */
  IF ~~ THEN REPLY #26052 /* ~Maybe some other time. Right now we'd like to ask you some questions.~ */ GOTO 2
  IF ~~ THEN REPLY #26053 /* ~I'll keep that in mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #26033 /* ~Queshuns? I knows nothing... just digs holes. You needs a hole?~ */
  IF ~~ THEN REPLY #26054 /* ~Have you received any sharp blows to the head recently?~ */ GOTO 3
  IF ~~ THEN REPLY #10654 /* ~Forget it. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 5.0 7.0
  SAY #26034 /* ~Huh?~ */
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 10 even though they appear after this state */
~  Global("Body_Count","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #26035 /* ~See? I digs holes good.~ */
  IF ~~ THEN REPLY #26057 /* ~Who was it that you buried here?~ */ DO ~SetGlobal("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #26058 /* ~Yes, very nice. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #26036 /* ~I digs hole for trapper killed in woods. I thinks him called Digby. He sleeps now... happy in hole I digs for him.~ */
  IF ~~ THEN REPLY #26059 /* ~You're an odd man, Purvis. You know that?~ */ GOTO 3
  IF ~~ THEN REPLY #4731 /* ~I see. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 10 even though they appear after this state */
~  Global("Body_Count","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #26037 /* ~I digs another hole today. Lots of holes lately. Soon I runs out of room.~ */
  IF ~~ THEN REPLY #26061 /* ~Who was it this time?~ */ DO ~SetGlobal("SPRITE_IS_DEADKnow_Dolan","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #26062 /* ~Glad to see you're keeping busy. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #26038 /* ~Other trapper... Dolan. Wolf kills him too. Not much left after wolf eats him. But I digs him a good hole anyway.~ */
  IF ~~ THEN REPLY #26063 /* ~You truly love your work, don't you?~ */ GOTO 3
  IF ~~ THEN REPLY #4731 /* ~I see. Farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 10 even though they appear after this state */
~  Global("Body_Count","GLOBAL",3)
~ THEN BEGIN 8 // from:
  SAY #26039 /* ~No! I digs no more holes! I gets blisters from so many holes!~ */
  IF ~~ THEN REPLY #26065 /* ~Don't worry, we don't need you to dig us a hole. We just want to know who died.~ */ GOTO 9
  IF ~~ THEN REPLY #26066 /* ~Sorry to bother you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #26040 /* ~Hole for Doogal. Him dies just like the others. This place bad. More holes than peoples.~ */
  IF ~~ THEN REPLY #26067 /* ~So it would seem. Farewell, Purvis.~ */ EXIT
END

IF WEIGHT #0 ~  Global("Thurlow_Murder","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #26041 /* ~Ah, the saviors of Lonelywood have returned. I'm glad you're here, actually. It saves me the trouble of having to track you down.~ */
  IF ~  Global("Spoke_To_Purvis","GLOBAL",1)
~ THEN REPLY #26068 /* ~Purvis? What are you doing here?~ */ GOTO 11
  IF ~  Global("Spoke_To_Purvis","GLOBAL",0)
Global("Know_Purvis","GLOBAL",1)
~ THEN REPLY #26813 /* ~Wait a minute... you're Purvis, the gravedigger aren't you? What are you doing here?~ */ GOTO 11
  IF ~  Global("Spoke_To_Purvis","GLOBAL",0)
Global("Know_Purvis","GLOBAL",0)
~ THEN REPLY #26814 /* ~What are you doing here? And what have you done to the Thurlows?~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2
  SAY #26042 /* ~Just tying up a few loose ends. Disposing of that bumbling wagon maker and his snobbish wife was hardly worth the effort, but in my line of work it pays to keep things nice and tidy.~ */
  IF ~~ THEN REPLY #26069 /* ~You killed the Thurlows? Why?~ */ GOTO 12
  IF ~~ THEN REPLY #26070 /* ~I don't understand. I thought you were a gravedigger?~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #26043 /* ~I had no choice. They knew too much. If word got out that someone else had fulfilled my contract for me, my reputation as an assassin would be tarnished. It's bad for business, you see.~ */
  IF ~  Global("Spoke_To_Purvis","GLOBAL",1)
~ THEN REPLY #26071 /* ~"Assassin"? I thought you were a gravedigger.~ */ GOTO 13
  IF ~  Global("Spoke_To_Purvis","GLOBAL",0)
Global("Know_Purvis","GLOBAL",1)
~ THEN REPLY #26071 /* ~"Assassin"? I thought you were a gravedigger.~ */ GOTO 13
  IF ~  Global("Spoke_To_Purvis","GLOBAL",0)
Global("Know_Purvis","GLOBAL",0)
~ THEN REPLY #26816 /* ~Contract?~ */ GOTO 19
END

IF ~~ THEN BEGIN 13 // from: 11.1 12.0 12.1
  SAY #26044 /* ~Clever disguise, was it not? Although, I must say I was growing rather tired of the charade. All that digging was giving me blisters. And that stupid girl child! If that little brat only knew how close she came to death. One more briarcone lobbed in my direction, and I swear I would've sliced her throat.~ */
  IF ~~ THEN REPLY #26072 /* ~Why would you pretend to be a gravedigger?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #26045 /* ~Because I'm an assassin, you dolt. I needed to keep a low profile while in town. A proper assassination takes time, you know. There's a lot of planning involved. You have to lie low, gather information on the mark, then strike when they least expect it.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 19.0
  SAY #26046 /* ~I was just about to make my move when that delegate from the Ten Towns arrived in Lonelywood. That buffoon Baldemar mistook him for the assassin hired to kill the barbarian king. The two morons nearly ruined it for me.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #26047 /* ~After the barbarians tortured and killed the delegate, they doubled the guards around the camp, making it next to impossible for me to sneak in and make the kill. Fortunately for me, you arrived and did the job for me.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #26048 /* ~Thank you. Now that Wylfdene is dead and gone, all that remains for me to do is collect my fee. Of course, you understand that I'll have to dispose of you as well. I can't have you running about, telling everyone that it was you who killed the barbarian king, now can I?~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #26049 /* ~But... there is a time and place for everything. I fear now I must take my leave of you. I have a few "errands" to run before I leave town. But I'll be seeing you soon, I promise. Very soon. Farewell.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("lwprvesc")
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 12.2
  SAY #26817 /* ~Yes, I was contracted to kill that barbarian king, Wylfdene. And for quite a nice bit of gold, too—gold which I intend to collect.~ */
  IF ~~ THEN GOTO 15
END
