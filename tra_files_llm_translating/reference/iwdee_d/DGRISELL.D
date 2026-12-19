// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGRISELL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGRISELL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #134 /* ~Hello there, dearie. Welcome to the Winter's Cradle Tavern. My name's Grisella. I own and operate this fine establishment. What can I get for you?~ */
  IF ~~ THEN REPLY #147 /* ~How about a drink?~ */ GOTO 2
  IF ~~ THEN REPLY #148 /* ~I have some questions for you.~ */ GOTO 9
  IF ~~ THEN REPLY #149 /* ~Nothing, thank you. Just passing through.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 12 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #135 /* ~Welcome back, dearie. What can I get for you?~ */
  IF ~  Global("Grisella_Quest","GLOBAL",0)
~ THEN REPLY #150 /* ~How about a drink?~ */ GOTO 2
  IF ~  Global("Grisella_Quest","GLOBAL",2)
~ THEN REPLY #151 /* ~How about a drink?~ */ DO ~StartStore("EHTav",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #152 /* ~I have some questions for you.~ */ GOTO 9
  IF ~~ THEN REPLY #153 /* ~Nothing, thank you. Just passing through.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0 9.0
  SAY #136 /* ~A drink? Of course, dearie. After all, this is a tavern... plenty to drink here, heh heh.~ */
  IF ~~ THEN REPLY #154 /* ~Heh, heh. Yes, indeed.~ */ GOTO 3
  IF ~~ THEN REPLY #155 /* ~Well? What do you have?~ */ GOTO 3
  IF ~~ THEN REPLY #156 /* ~My, aren't you the sharp one? How about that drink?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2
  SAY #137 /* ~Yes, well... you see I'm in a bit of a bind right now. I've just run out of everything. I've nothing to offer you in the way of drink at this moment.~ */
  IF ~~ THEN REPLY #157 /* ~You've run out of everything?~ */ GOTO 4
  IF ~~ THEN REPLY #158 /* ~What kind of tavern are you running here?~ */ GOTO 4
  IF ~~ THEN REPLY #159 /* ~No spirits? That's it, I'm gone.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #138 /* ~Well, the tavern hasn't run completely dry. I do have some stock down in the cellar, but...~ */
  IF ~~ THEN REPLY #160 /* ~But what?~ */ GOTO 5
  IF ~~ THEN REPLY #161 /* ~Well, I suggest you march on down there and get me something to drink, woman.~ */ GOTO 5
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #139 /* ~This is rather embarrassing... but I'm having somewhat of a pest problem down in that dirty ol' cellar and I'm afraid to go down there. I do so hate bugs! Just the thought of those nasty creepies and crawlies sends shivers down my spine.~ */
  IF ~  GlobalGT("SPRITE_IS_DEADEHBEETLE","GLOBAL",3)
~ THEN REPLY #18306 /* ~We've already been down into your cellar—we killed all the beetles we found down there.~ */ DO ~SetGlobal("Grisella_Quest","GLOBAL",2)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14978)
GivePartyGold(5)
~ GOTO 13
  IF ~  !GlobalGT("SPRITE_IS_DEADEHBEETLE","GLOBAL",3)
~ THEN REPLY #163 /* ~I see. Is there anything I can do to help?~ */ GOTO 6
  IF ~~ THEN REPLY #164 /* ~A big girl like you afraid of bugs? Come on, show a little backbone.~ */ GOTO 10
  IF ~~ THEN REPLY #165 /* ~Great, a tavern with no booze and bugs to boot. I can't wait to see the rest of this town.~ */ GOTO 10
  IF ~~ THEN REPLY #166 /* ~I'll just come back when you've solved your little problem. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.1 10.0
  SAY #140 /* ~That's awfully sweet of you, dearie. But I don't expect you to go to any trouble on my account. I'm sure I'll think of something.~ */
  IF ~~ THEN REPLY #167 /* ~Have no fear, madam. I shall see to it that the pests down below trouble you no further.~ */ DO ~SetGlobal("Grisella_Quest","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #168 /* ~I could see to your pest problem... for a price, of course.~ */ GOTO 8
  IF ~~ THEN REPLY #169 /* ~Well, best of luck to you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0 8.0 8.1 11.0
  SAY #141 /* ~Wonderful! The stairs to the cellar are in the back room. Now you be careful down there, dearie, and don't let any of those little buggers creep back up here, all right?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #142 /* ~Hmm. I suppose I could scrape together a couple of coins as payment for such a service. Let me see... how about 5 gold? Would that do, dearie?~ */
  IF ~~ THEN REPLY #170 /* ~Five is plenty. Your pests are as good as gone.~ */ DO ~SetGlobal("Grisella_Quest","GLOBAL",1)
SetGlobal("Grisella_Cash","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #171 /* ~It'll do, though it's hardly a fair sum for such a service.~ */ DO ~SetGlobal("Grisella_Quest","GLOBAL",1)
SetGlobal("Grisella_Cash","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #172 /* ~Five gold! What will I ever do with such a treasure? Stop wasting my time.~ */ GOTO 11
  IF ~~ THEN REPLY #174 /* ~On second thought, forget it. I'll drink somewhere else.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.1 1.2
  SAY #143 /* ~Sorry, dearie. I haven't the time to chitchat with you. I've a tavern to run, you know. If you are looking to catch up on the local gossip, I suggest you buy a round or mingle with some of the other patrons.~ */
  IF ~  Global("Grisella_Quest","GLOBAL",0)
~ THEN REPLY #175 /* ~All right, how about a drink?~ */ GOTO 2
  IF ~  Global("Grisella_Quest","GLOBAL",2)
~ THEN REPLY #176 /* ~All right, how about a drink?~ */ DO ~StartStore("EHTav",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #177 /* ~Very well, I'll leave you to your work. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.2 5.3
  SAY #144 /* ~Hmph! Look, stranger... up here in Easthaven, we may be out on the frontier, but we do manage to act civilized toward one another. If you can't at least try to be polite, then there's the door, dearie.~ */
  IF ~~ THEN REPLY #178 /* ~My apologies. Is there anything I can do to help with your problem?~ */ GOTO 6
  IF ~~ THEN REPLY #179 /* ~Right. I'm off then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.2
  SAY #145 /* ~Well now! Aren't we the greedy one? The way I see it, five coins is better than no coins. Take it or leave it, dearie.~ */
  IF ~~ THEN REPLY #180 /* ~All right, all right. I'll take the job for five gold.~ */ DO ~SetGlobal("Grisella_Quest","GLOBAL",1)
SetGlobal("Grisella_Cash","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #181 /* ~Right. I'm off then. Farewell.~ */ EXIT
END

IF WEIGHT #1 ~  Global("Grisella_Quest","GLOBAL",1)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 12 // from:
  SAY #146 /* ~Any luck getting rid of those nasty bugs, dearie? My customers are getting pretty thirsty.~ */
  IF ~  GlobalLT("SPRITE_IS_DEADEHBEETLE","GLOBAL",4)
~ THEN REPLY #182 /* ~Not just yet. I'm working on it, though.~ */ EXIT
  IF ~  GlobalLT("SPRITE_IS_DEADEHBEETLE","GLOBAL",4)
~ THEN REPLY #183 /* ~In due time—and stop calling me dearie! It's just plain silly!~ */ EXIT
  IF ~  GlobalGT("SPRITE_IS_DEADEHBEETLE","GLOBAL",3)
Global("Grisella_Cash","GLOBAL",0)
~ THEN REPLY #184 /* ~It is done. Those bugs won't be troubling you anymore.~ */ DO ~SetGlobal("Grisella_Quest","GLOBAL",2)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14978)
GivePartyGold(5)
~ GOTO 13
  IF ~  GlobalGT("SPRITE_IS_DEADEHBEETLE","GLOBAL",3)
Global("Grisella_Cash","GLOBAL",1)
~ THEN REPLY #184 /* ~It is done. Those bugs won't be troubling you anymore.~ */ DO ~SetGlobal("Grisella_Quest","GLOBAL",2)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14978)
GivePartyGold(5)
~ GOTO 13
  IF ~  GlobalGT("SPRITE_IS_DEADEHBEETLE","GLOBAL",3)
~ THEN REPLY #18322 /* ~Yes, they're dead. Now hand over the coins.~ */ DO ~SetGlobal("Grisella_Quest","GLOBAL",2)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14978)
GivePartyGold(5)
~ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 5.0 12.2 12.3 12.4
  SAY #173 /* ~Thank you, dearie. You're a lifesaver. Just do me one more favor... keep this little bug problem between you and me. I don't want folks thinking Grisella's place isn't clean. Run along now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Freed_Everard","GLOBAL",0)
~ THEN BEGIN 14 // from:
  SAY #18304 /* ~I never thought I'd lay eyes on you again, dearie. Quick, we've no time to waste. Go talk to Everard. He'll know what to do next.~ */
  IF ~~ THEN REPLY #18299 /* ~I shall speak with him straight away. Farewell.~ */ EXIT
END

IF WEIGHT #4 ~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Freed_Everard","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #18305 /* ~Keep yourselves safe now, dearies. We'll never forget what you've done for us here.~ */
  IF ~~ THEN REPLY #18109 /* ~Thank you. Farewell.~ */ EXIT
END
