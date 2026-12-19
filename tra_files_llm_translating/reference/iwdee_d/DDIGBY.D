// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DDIGBY.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDIGBY~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23109 /* ~*burp* Think I had too much to drink last night. Heh! What am I sayin'?! There's no such thing, says my brothers. Hey, who are you, anyway?~ */
  IF ~~ THEN REPLY #23110 /* ~I'm <GABBER>. Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #23111 /* ~Who I am is none of your concern. Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23113 /* ~I'm Digby. I'm a trapper 'round these parts. Me and my brothers catch all sorts of varmints, skin 'em, and sell 'em. Course, it's hard lately now that Emmerich is pokin' 'round.~ */
  IF ~~ THEN REPLY #23114 /* ~What do you know about Emmerich?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 4
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #23119 /* ~Your traps are probably a danger to people *and* animals. It's no wonder someone's looking into it.~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #23120 /* ~Trapping is a very valuable use of animals, so long as you don't waste the rest of the beast.~ */ GOTO 6
  IF ~~ THEN REPLY #23121 /* ~Farewell, Digby.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #23118 /* ~Well, hello, Lord Fathead! Get lost. I don't associate with... *belch*... rude people.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 6.0
  SAY #23122 /* ~Emmerich is nothing but a gutless crybaby who likes to poke his nose where it don't belong. He don't like us trappin' in the woods. I think he likes animals a little too much, if you get my meaning.~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 4
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #23124 /* ~I believe it might be in your best interest to listen to him. Trapping this close to the town and the lake could cause problems.~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #23125 /* ~There's nothing wrong with trapping so long as it is done in moderation and is not wasteful.~ */ GOTO 7
  IF ~~ THEN REPLY #23121 /* ~Farewell, Digby.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 3.0 6.1
  SAY #23129 /* ~*burrrrrrrrrp* It's nice. All those barbarians send the animals this way. They run towards the lake and SNAP! Into the traps they go. Reeeeal nice.~ */
  IF ~~ THEN REPLY #23114 /* ~What do you know about Emmerich?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 8
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #23131 /* ~Your attitude towards nature is horrible. You should be ashamed of yourself.~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #23132 /* ~The expansion and migration of humans can do much to destroy the delicate balance of nature.~ */ GOTO 5
  IF ~~ THEN REPLY #23121 /* ~Farewell, Digby.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2 3.1 4.1 4.2 8.0 8.1 9.1 9.2
  SAY #23134 /* ~Yeah, whatever. A little trapping never hurt nothin'. Now if you'll excuse me, I got some nappin' to do. *belch*~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.3
  SAY #23135 /* ~Oh, yeah. We cooks 'em up reeeeal good. Proper-like. We should probably go out on Bremen's Run and sell the bones to the savages.~ */
  IF ~~ THEN REPLY #23114 /* ~What do you know about Emmerich?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 4
  IF ~~ THEN REPLY #23121 /* ~Farewell, Digby.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.2
  SAY #23135 /* ~Oh, yeah. We cooks 'em up reeeeal good. Proper-like. We should probably go out on Bremen's Run and sell the bones to the savages.~ */
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 9
  IF ~~ THEN REPLY #23121 /* ~Farewell, Digby.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.0 9.0
  SAY #23122 /* ~Emmerich is nothing but a gutless crybaby who likes to poke his nose where it don't belong. He don't like us trappin' in the woods. I think he likes animals a little too much, if you get my meaning.~ */
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #23124 /* ~I believe it might be in your best interest to listen to him. Trapping this close to the town and the lake could cause problems.~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #23125 /* ~There's nothing wrong with trapping so long as it is done in moderation and is not wasteful.~ */ GOTO 5
  IF ~~ THEN REPLY #23121 /* ~Farewell, Digby.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #23129 /* ~*burrrrrrrrrp* It's nice. All those barbarians send the animals this way. They run towards the lake and SNAP! Into the traps they go. Reeeeal nice.~ */
  IF ~~ THEN REPLY #23114 /* ~What do you know about Emmerich?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 8
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #23131 /* ~Your attitude towards nature is horrible. You should be ashamed of yourself.~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #23132 /* ~The expansion and migration of humans can do much to destroy the delicate balance of nature.~ */ GOTO 5
  IF ~~ THEN REPLY #23121 /* ~Farewell, Digby.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 10 // from:
  SAY #23161 /* ~*yawn* Go away. I'm tired. *burp*~ */
  IF ~~ THEN EXIT
END
