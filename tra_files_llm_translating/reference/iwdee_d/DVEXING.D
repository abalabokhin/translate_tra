// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DVEXING.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DVEXING~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #24257 /* ~More natives come to die?! Very well. Know this: I am Vexing Thoughts, glabrezu and commander of the six thousand and twenty-first mane battalion.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Vexing","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #24259 /* ~What are you doing in a suit of armor?~ */ DO ~SetGlobal("Know_Vexing","GLOBAL",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #24260 /* ~I have already given my identity. You shall know me as Vexing Thoughts. My true name is for me alone. No weaklings shall command me!~ */
  IF ~~ THEN REPLY #24259 /* ~What are you doing in a suit of armor?~ */ GOTO 2
  IF ~~ THEN REPLY #24262 /* ~I would not *dare* to insult so powerful a being.~ */ GOTO 4
  IF ~~ THEN REPLY #24263 /* ~I shall command you, Vexing Thoughts!~ */ GOTO 5
  IF ~~ THEN REPLY #24264 /* ~Farewell, creature.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #24265 /* ~I am not *in* a suit of armor, you jesting ape! I *am* this suit of armor. A stupid relative of yours called me here and bade me change into this form.~ */
  IF ~~ THEN DO ~AddJournalEntry(23547,INFO)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #24266 /* ~Over time, he forgot my true name, and I turned him into a splattering of viscera on the walls. Muhahahaha! THE SAME SHALL HAPPEN TO ALL WHO SLIGHT ME! Let this be a warning to you, tiny fleshlings.~ */
  IF ~~ THEN REPLY #24262 /* ~I would not *dare* to insult so powerful a being.~ */ GOTO 4
  IF ~~ THEN REPLY #24263 /* ~I shall command you, Vexing Thoughts!~ */ GOTO 5
  IF ~~ THEN REPLY #24264 /* ~Farewell, creature.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 3.0
  SAY #24270 /* ~Flattery will get you nowhere. You prance about like apes with your metal skins and your primitive weapons and think that you know how to deal with power. Fools!~ */
  IF ~~ THEN REPLY #24271 /* ~Very well, then I *shall* command you, Vexing Thoughts!~ */ GOTO 5
  IF ~~ THEN REPLY #24264 /* ~Farewell, creature.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2 3.1 4.0 9.0 10.3
  SAY #24273 /* ~Bwahahaha! And how do you propose to do that?~ */
  IF ~~ THEN REPLY #24274 /* ~I will wear you, demon. You will submit to my will.~ */ GOTO 6
  IF ~  Global("Know_Truename","GLOBAL",1)
~ THEN REPLY #24275 /* ~I call you forth, by the true name of Chalimandren, and demand that you submit to my will!~ */ DO ~GiveItemCreate("Vexed3",LastTalkedToBy,1,1,1)
EraseJournalEntry(23544)
AddJournalEntry(23546,INFO)
~ GOTO 7
  IF ~~ THEN REPLY #24276 /* ~I don't know, but I'll find a way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #24277 /* ~That is your challenge? Very well... I submit to your will. Hehehe. Are you certain you wish to wear me?~ */
  IF ~~ THEN REPLY #24278 /* ~Yes! Do not question me again!~ */ DO ~GiveItemCreate("Vexed",LastTalkedToBy,1,1,1)
EraseJournalEntry(23544)
AddJournalEntry(23545,INFO)
~ GOTO 8
  IF ~~ THEN REPLY #19527 /* ~No, not right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #24280 /* ~What?! RAAAGH! Fine, you despicable creature. Wear me now, and when your time comes, I will wear your soul like a prized gem around my neck.~ */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #24281 /* ~Oh, yes, yes, "master." I do whatever you desire.~ */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 9 // from:
  SAY #24282 /* ~The ape has returned. Do you wish to enter into my service?~ */
  IF ~~ THEN REPLY #24283 /* ~I wish for you to enter into my service, demon. I shall command you!~ */ GOTO 5
  IF ~~ THEN REPLY #24284 /* ~Why would I want to enter into your service?~ */ GOTO 10
  IF ~  Global("Vexed_Quest","GLOBAL",1)
GlobalGT("Kill_Innocent","GLOBAL",2)
~ THEN REPLY #24285 /* ~I have done as you asked, Vexing Thoughts. The innocents are slain.~ */ GOTO 13
  IF ~~ THEN REPLY #24264 /* ~Farewell, creature.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #24287 /* ~There is a foe in your future. I could be of great help to you in defeating this foe.~ */
  IF ~  Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #40810 /* ~My soul is already spoken for. Find yourself another slave.~ */ EXIT
  IF ~  !Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #24288 /* ~I do not require your assistance.~ */ GOTO 11
  IF ~  !Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #24289 /* ~Very well. What must I do?~ */ DO ~SetGlobal("Vexed_Quest","GLOBAL",1)
AddJournalEntry(23544,QUEST)
~ GOTO 12
  IF ~~ THEN REPLY #24290 /* ~I will do nothing for you. I will make you serve me.~ */ GOTO 5
END

IF ~~ THEN BEGIN 11 // from: 10.1 12.2 13.1
  SAY #24291 /* ~The choice is yours to make, of course. Farewell, mortal.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.2
  SAY #24292 /* ~You must slay an innocent for me and return here. I will need no evidence of the deed—I will know by sight if you have completed the task.~ */
  IF ~  GlobalGT("Kill_Innocent","GLOBAL",0)
~ THEN REPLY #24293 /* ~I have already done so, Vexing Thoughts.~ */ GOTO 13
  IF ~  Global("Kill_Innocent","GLOBAL",0)
~ THEN REPLY #24294 /* ~I will do as you ask.~ */ EXIT
  IF ~~ THEN REPLY #24295 /* ~I will have no part in this!~ */ GOTO 11
END

IF ~~ THEN BEGIN 13 // from: 9.2 12.0
  SAY #24296 /* ~You must swear now that you dedicate the murder to the tanar'ri.~ */
  IF ~~ THEN REPLY #24297 /* ~I swear it.~ */ DO ~GiveItemCreate("Vexed2",LastTalkedToBy,1,1,1)
AddJournalEntry(23485,QUEST_DONE)
EraseJournalEntry(23544)
~ GOTO 14
  IF ~~ THEN REPLY #24298 /* ~I will do no such thing.~ */ GOTO 11
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #24299 /* ~Excellent. Our pact is complete. You may wear me now without fear. I will answer your summons once and *only* once. Farewell... partner.~ */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END
