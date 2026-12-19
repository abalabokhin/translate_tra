// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DDOOGAL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDOOGAL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 9 11 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23227 /* ~Huh? Who are you?~ */
  IF ~~ THEN REPLY #23228 /* ~My name is <GABBER>. Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #23229 /* ~My name's none of your business. Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23231 /* ~I'm Doogal. Me and my brothers are trappers 'round these parts. Why?~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 3
  IF ~~ THEN REPLY #23233 /* ~Where do you trap?~ */ GOTO 4
  IF ~~ THEN REPLY #23234 /* ~Farewell, Doogal.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #23235 /* ~Oh, a tough one, eh? Name's Doogal. I'm a trapper. I trap rabbits, bear, even elk. Hell, I'd trap little kids if I could squeeze a few coins out of it. You got a problem with that?~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 3
  IF ~~ THEN REPLY #23233 /* ~Where do you trap?~ */ GOTO 4
  IF ~~ THEN REPLY #23238 /* ~As a matter of fact, I do have a problem with that.~ */ GOTO 5
  IF ~~ THEN REPLY #23234 /* ~Farewell, Doogal.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0 7.0
  SAY #23240 /* ~Don't know nothin' about the barbarians. All I know about this town is that it's filled with washed-up losers. Be fine, though, if it weren't for that do-gooder Emmerich.~ */
  IF ~~ THEN REPLY #23241 /* ~What's wrong with Emmerich?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #23234 /* ~Farewell, Doogal.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.1 7.1
  SAY #23243 /* ~I trap wherever I damn well please. Next person who complains to me about it's gonna get a mouth full of knuckles. And that do-gooder Emmerich...~ */
  IF ~~ THEN REPLY #23244 /* ~What about Emmerich?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #23234 /* ~Farewell, Doogal.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #23246 /* ~Yeah? I've had enough of people whining about us trapping. They're just dumb animals. You want company for crying, go shack up with Emmerich.~ */
  IF ~~ THEN REPLY #23244 /* ~What about Emmerich?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 6
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #23248 /* ~They are not "just" dumb animals. Nature should be respected.~ */ GOTO 8
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #23248 /* ~They are not "just" dumb animals. Nature should be respected.~ */ GOTO 8
  IF ~~ THEN REPLY #23234 /* ~Farewell, Doogal.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0 4.0 5.0
  SAY #23251 /* ~Emmerich's this ranger who lives further towards the lake. He acts like he's the law around here. He's just a sniveling brat. Next time he messes with our traps, he'll regret it.~ */
  IF ~~ THEN REPLY #23234 /* ~Farewell, Doogal.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 9 11 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 7 // from:
  SAY #23254 /* ~What?~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 3
  IF ~~ THEN REPLY #23233 /* ~Where do you trap?~ */ GOTO 4
  IF ~~ THEN REPLY #23257 /* ~Nothing. Farewell, Doogal.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1 5.2
  SAY #23258 /* ~Yeah, I should respect creatures dumb enough to walk into big metal jaws. Right. Like I said, you want company, go talk to Emmerich. I'm through with you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 11 even though they appear after this state */
~  Global("Body_Count","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #23259 /* ~Well, this is exactly what I knew would happen. That jackass Emmerich keeps us from trapping, and now some animal rips Digby apart. I swear, that weak little ranger's gonna get his neck snapped.~ */
  IF ~~ THEN REPLY #540 /* ~What happened?~ */ DO ~AddJournalEntry(23558,INFO)
~ GOTO 10
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #23263 /* ~My brother goes out, drunk, to check the traps the other night, and he doesn't come back. I go out with Dolan, and we find him dead with his throat torn out. Probably some mad bear. I'm telling you, Emmerich is dead.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ EXIT
END

IF WEIGHT #0 ~  Global("Body_Count","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #23264 /* ~That bastard. Now Dolan's dead. That simple-minded goon went with me down to the lake last night and a wolf killed him.~ */
  IF ~  Global("Know_Doogal_Story","GLOBAL",0)
~ THEN REPLY #23265 /* ~What bastard? What happened?~ */ DO ~SetGlobal("Know_Doogal_Story","GLOBAL",1)
SetGlobal("SPRITE_IS_DEADKnow_Dolan","GLOBAL",1)
~ GOTO 12
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("SPRITE_IS_DEADKnow_Dolan","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #23267 /* ~We're sitting there, minding our own business, when a wolf comes trotting out of the woods and runs right up to us. My brother, that stupid knot-head, he didn't even realize what was happening. He tried to pet it. Moron.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #23268 /* ~It leaps up on Dolan and starts biting his face off. I didn't even know what the hell to do. Next thing I know, Dolan's dead, and the thing's coming for me.~ */
  IF ~~ THEN DO ~AddJournalEntry(23557,QUEST)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #23269 /* ~I reach for my dagger and started stabbing the damn thing, but my blade just kept bouncin' off of it. I tell you, the beast weren't natural. I was lucky to get away alive.~ */
  IF ~~ THEN REPLY #23270 /* ~So you think the wolf was magical?~ */ DO ~AddJournalEntry(23555,QUEST)
~ GOTO 15
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #23272 /* ~I think Emmerich has been summoning wolves to kill me and my brothers. You know what else I think? I think Emmerich and his little wolfy friend is dead the next time I see them. Mark my words.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END
