// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSAABLIC.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSAABLIC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 12 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2649 /* ~Proceed... no further, traveler, as... I would... speak with you.~ */
  IF ~~ THEN REPLY #8158 /* ~I didn't realize your kind COULD speak.~ */ GOTO 2
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #8160 /* ~I'm sorry, but I really must be on my way.~ */ GOTO 11
END

IF WEIGHT #2 /* Triggers after states #: 12 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #8161 /* ~Greetings... again, traveler.~ */
  IF ~  PartyHasItem("Krilag")
Global("SPRITE_IS_DEADChief","GLOBAL",1)
Global("Saablic_Quest","GLOBAL",1)
~ THEN REPLY #8162 /* ~I have disposed of the orog chieftain and acquired his badge.~ */ DO ~AddXP2DA("Level_9_Average")
DisplayStringNoNameDlg(Myself,8129)
~ GOTO 10
  IF ~  Global("SPRITE_IS_DEADChief","GLOBAL",1)
Global("Saablic_Quest","GLOBAL",1)
!PartyHasItem("Krilag")
~ THEN REPLY #8342 /* ~I have disposed of the orog chieftain.~ */ GOTO 13
  IF ~  Global("Saablic_Quest","GLOBAL",0)
~ THEN REPLY #8163 /* ~How is it that you are speaking to me?~ */ GOTO 2
  IF ~  Global("Saablic_Quest","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #8165 /* ~I'm just passing by.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 1.2 1.3
  SAY #8166 /* ~I... am not what... you see. I... was a master... transmuter. A red... wizard of Thay. My knowledge... vast and... aruu...~ */
  IF ~~ THEN REPLY #8168 /* ~You were a wizard?~ */ DO ~SetGlobal("Saablic_Known","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #8170 /* ~How is it that you came to be in your current form?~ */ DO ~SetGlobal("Saablic_Known","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #8171 /* ~I'm sorry, but I don't have the patience for this. Good day.~ */ GOTO 11
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 11.0
  SAY #8172 /* ~My name... is... was Saablic... Tan. Of my... mistakes... one grew tired... used my precious... magics to make... that which... I am. Having... much confusion as... days move on. Must... mm... tell you I... am frightened.~ */
  IF ~~ THEN REPLY #8173 /* ~Why are you frightened?~ */ GOTO 4
  IF ~~ THEN REPLY #8171 /* ~I'm sorry, but I don't have the patience for this. Good day.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #8175 /* ~Orogs that... roam these passages... my passages... are my... creation. They... have much contempt... for me. I cannot... leave. My form... my home... punishment for my... ambition. I... derived pleasure... for altering against... their will. I have... much regret.~ */
  IF ~~ THEN REPLY #8176 /* ~How can the situation be rectified?~ */ GOTO 5
  IF ~~ THEN REPLY #8177 /* ~Why should anyone feel sorry for you?~ */ GOTO 5
  IF ~~ THEN REPLY #8178 /* ~I will leave you to your regrets.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #8180 /* ~What is done... is done. I cannot... excuse my actions... or my... intents. I am... not alone in... guilt and I... am consumed with... hatred for one. Responsibility... rests not... on my soul... alone. I am... but a pawn.~ */
  IF ~~ THEN REPLY #8185 /* ~Tell me more of your situation.~ */ GOTO 6
  IF ~~ THEN REPLY #8186 /* ~I've heard enough and must be on my way.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #8187 /* ~I must... be brief as... I grow tired. You can... help others... and help me. Within... these caves... the orogs have... a leader. Not only... that role... but another he... fills.~ */
  IF ~~ THEN REPLY #8188 /* ~What is this other role?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #8189 /* ~He is one... of six. His presence... and others... here to prevent... intrusion. Placed... by the one... that would wrong... myself and many... many others. Without... his existence... his minions will... scatter... and the evil... drow weaker.~ */
  IF ~~ THEN REPLY #8190 /* ~You want me to dispose of this leader?~ */ GOTO 8
  IF ~  Global("SPRITE_IS_DEADChief","GLOBAL",1)
!PartyHasItem("Krilag")
~ THEN REPLY #8191 /* ~I believe I already disposed of this leader.~ */ GOTO 13
  IF ~  Global("SPRITE_IS_DEADChief","GLOBAL",1)
PartyHasItem("Krilag")
~ THEN REPLY #8191 /* ~I believe I already disposed of this leader.~ */ DO ~AddXP2DA("Level_8_Average")
DisplayStringNoNameDlg(Myself,8129)
~ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #8193 /* ~I'm afraid... there may be... no other way. I remain... overcome... with guilt. I... cannot excuse... my actions however... my relevance... in this world... flickers and a... far greater injustice... burns bright.~ */
  IF ~~ THEN REPLY #8194 /* ~I will see what I can do.~ */ DO ~SetGlobal("Saablic_Quest","GLOBAL",1)
~ GOTO 9
  IF ~~ THEN REPLY #8195 /* ~I won't do that. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0 14.1
  SAY #8197 /* ~I... am very... grateful and know... your actions extend... beyond my... plight. Before you... leave... he will be... in possession of... a symbol. A... badge. You must obtain... this. Return with... this and I... will know you... are true to... your word. I will... attempt to provide... more insight then.~ */
  IF ~~ THEN REPLY #8198 /* ~I will return.~ */ DO ~AddJournalEntry(7834,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.0 7.2
  SAY #8200 /* ~I am... forever in debt... to you. I... cannot speak much... longer. I must... tell you that... each of the six... have such a... badge. Should you... go in search of... him you will... need to obtain... each of them. I... must... rest.~ */
  IF ~~ THEN REPLY #8201 /* ~Goodbye, Saablic.~ */ DO ~SetGlobal("Saablic_Known","GLOBAL",2)
EscapeArea()
AddJournalEntry(5070,QUEST)
SetQuestDone(7834)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 0.2 2.2
  SAY #8202 /* ~Know this... traveler. Without... my knowledge... your continued existence... within this world... will be limited.~ */
  IF ~~ THEN REPLY #8203 /* ~All right, I'm listening.~ */ GOTO 3
  IF ~~ THEN REPLY #8204 /* ~I'll take my chances.~ */ EXIT
END

IF WEIGHT #0 ~  Global("Saablic_Known","GLOBAL",2)
~ THEN BEGIN 12 // from:
  SAY #8205 /* ~Thank you... again, traveler. I must... rest.~ */
  IF ~~ THEN REPLY #8206 /* ~Can I ask...~ */ EXIT
  IF ~~ THEN REPLY #8207 /* ~You're welcome, Saablic.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 1.1 7.1
  SAY #8343 /* ~If this... is to be... true, you will... have found... a badge. Do you... have such... an item?~ */
  IF ~~ THEN REPLY #8344 /* ~I'm afraid I do not.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #8345 /* ~It is very... important that you... obtain this item. Please... revisit your journey... and bring the badge... as only then... will you begin... and I... have closure.~ */
  IF ~  Global("Saablic_Known","GLOBAL",1)
~ THEN REPLY #8346 /* ~I will find it.~ */ GOTO 15
  IF ~  !Global("Saablic_Known","GLOBAL",1)
~ THEN REPLY #8346 /* ~I will find it.~ */ GOTO 9
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #8349 /* ~Thank you... again.~ */
  IF ~~ THEN REPLY #8350 /* ~Farewell, Saablic.~ */ EXIT
END
