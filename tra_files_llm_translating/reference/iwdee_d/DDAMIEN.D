// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DDAMIEN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDAMIEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 12 10 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
Global("Damien_Quest","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #18249 /* ~Quick, we've got to go get Hrothgar! There are monsters in town! They almost ate me!~ */
  IF ~~ THEN REPLY #18250 /* ~Whoa, slow down there. What are you talking about?~ */ GOTO 1
  IF ~~ THEN REPLY #18251 /* ~Out of the way, boy. We've business to attend to.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.0
  SAY #18252 /* ~Monsters! A whole bunch of them. They came down to the shore while I was fishing. I dropped everything and ran when I saw them, but they didn't chase me. I thought they were going to eat me, but I guess they were just after my fish.~ */
  IF ~~ THEN REPLY #18253 /* ~Where are these monsters now?~ */ GOTO 2
  IF ~~ THEN REPLY #18254 /* ~You best be telling the truth. You know what happens to little boys who cry orc.~ */ GOTO 3
  IF ~~ THEN REPLY #18255 /* ~Go bother someone else with your tall tales. We've no time for such nonsense.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #18256 /* ~Just over the bridge... down by the lake. My da told me not to fish so far out by myself, but I can't help it. That's where I catch the big ones. He's gonna kill me when he finds out I've lost today's catch. All because of those stupid monsters!~ */
  IF ~  PartyHasItem("fish")
~ THEN REPLY #18257 /* ~Don't worry... we'll deal with these thieving monsters. In the meantime, take this knucklehead. It'll keep you out of trouble with your da.~ */ DO ~TakePartyItem("fish")
AddJournalEntry(34144,QUEST)
~ GOTO 5
  IF ~  !PartyHasItem("fish")
~ THEN REPLY #18258 /* ~Don't worry... we'll deal with these thieving monsters and get you your fish back.~ */ DO ~AddJournalEntry(34144,QUEST)
~ EXIT
  IF ~~ THEN REPLY #18259 /* ~All right, we'll go check it out. But if we find out you're lying to us, we'll send you to the bottom of the lake.~ */ DO ~AddJournalEntry(34144,QUEST)
~ EXIT
  IF ~~ THEN REPLY #18260 /* ~Tough luck, kid. Maybe next time you'll listen to your old man. Farewell.~ */ DO ~AddJournalEntry(34144,QUEST)
~ GOTO 9
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.2
  SAY #18261 /* ~It's the truth. I swear! They're ugly and mean with pointy teeth and green skin. Go see for yourself!~ */
  IF ~~ THEN REPLY #18262 /* ~Very well. Where are these monsters of yours?~ */ GOTO 2
  IF ~~ THEN REPLY #18263 /* ~I think you've heard one too many bedtime stories. Run along now.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #18264 /* ~Okay, but don't say I didn't warn you. Those monsters looked hungry. They'll probably eat you up just like they did my fish.~ */
  IF ~~ THEN REPLY #18265 /* ~Monsters ate your fish? What in the Nine Hells are you talking about?~ */ GOTO 1
  IF ~~ THEN REPLY #18266 /* ~We'll take our chances. Farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 2.0 6.0 7.1 8.0
  SAY #18267 /* ~Thanks. I'd best be getting home now. My da's probably worrying about me.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("Damien_Quest","GLOBAL",2)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,17345)
AddJournalEntry(34119,QUEST_DONE)
EraseJournalEntry(34144)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 12 10 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Damien_Quest","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #18273 /* ~You're back. Were you able to get my fish back from those monsters?~ */
  IF ~  PartyHasItem("fish")
~ THEN REPLY #18274 /* ~Today is your lucky day, boy. Here is your fish... at least what is left of it.~ */ DO ~TakePartyItem("fish")
~ GOTO 5
  IF ~  PartyHasItem("fish")
~ THEN REPLY #18278 /* ~As a matter of fact, we did. But before we hand it over... how about a little something for our efforts?~ */ GOTO 7
  IF ~  !PartyHasItem("fish")
~ THEN REPLY #18279 /* ~Sorry, boy. No luck yet. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #18280 /* ~But I don't have anything. I'm very poor... that fish was all I had. I was going to sell it to Pomab. Knucklehead bones are worth a lot. They use them for scrimshaw and stuff.~ */
  IF ~~ THEN REPLY #18281 /* ~In that case, we'll keep the fish and sell it ourselves.~ */ GOTO 8
  IF ~~ THEN REPLY #18282 /* ~Please, you're breaking my heart. Here, take your precious fishbone.~ */ DO ~TakePartyItem("fish")
~ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #18283 /* ~Hey! That's my fish! You're no better than the monsters. I'm telling my da.~ */
  IF ~~ THEN REPLY #18284 /* ~Oh, all right. Take the fish. The damn thing stinks anyway.~ */ DO ~TakePartyItem("fish")
~ GOTO 5
  IF ~~ THEN REPLY #18285 /* ~You do that. Farewell.~ */ DO ~SetGlobal("Damien_Quest","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.3 3.1 4.1
  SAY #18286 /* ~Well, if you do run into those monsters, try and get my fish back for me. I'll be in big trouble with my da if I go home without any fish today.~ */
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  Global("Damien_Quest","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #18287 /* ~Go away. I don't want to talk to you. You're mean.~ */
  IF ~~ THEN REPLY #18288 /* ~Have it your way, you little brat. Farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 12 even though they appear after this state */
~  Global("Damien_Quest","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #18289 /* ~Thank you again for getting my fish back. I told my da all about you.~ */
  IF ~~ THEN REPLY #18290 /* ~That's nice. Farewell, Damien.~ */ EXIT
END

IF WEIGHT #1 ~  !Global("Damien_Quest","GLOBAL",1)
GlobalGT("Know_Balance","GLOBAL",0)
~ THEN BEGIN 12 // from:
  SAY #18291 /* ~I'm scared. Please don't let the big monsters eat me.~ */
  IF ~~ THEN REPLY #18292 /* ~Don't worry. You're going to be all right now. I promise.~ */ EXIT
  IF ~~ THEN REPLY #18293 /* ~You know, I'm beginning to think you're obsessed with the idea of monsters eating you.~ */ GOTO 13
  IF ~~ THEN REPLY #18294 /* ~We'll try. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #18295 /* ~Huh?~ */
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END
