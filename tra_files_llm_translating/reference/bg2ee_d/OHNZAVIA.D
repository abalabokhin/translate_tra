// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNZAVIA.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNZAVIA~

IF ~  AreaCheck("oh6100")
NumberOfTimesTalkedTo(0)
!IfValidForPartyDialogue("wilson")
~ THEN BEGIN 0 // from:
  SAY #89443 /* ~Whoa, long time no see! Wait—I guess you just have one of those faces, man. Who are you? Me? I'm... well, I'm standing here. Relaxing in the breeze, you know? ~ [OH89443] */
  IF ~~ THEN REPLY #89444 /* ~I'm <CHARNAME>. I'm trying to get to know everyone; what's your name?~ */ GOTO 1
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #89445 /* ~Who are you calling "man"? I'm a woman. My name is <CHARNAME>.~ */ GOTO 7
  IF ~~ THEN REPLY #89446 /* ~So I see. Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #89447 /* ~I don't have time for more nonsense.~ */ GOTO 10
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2 7.1
  SAY #89448 /* ~Zaviak. Good to meet you. What was your name again? Aw, doesn't really matter, I guess. You see all these trees around us?~ [OH89448] */
  IF ~~ THEN REPLY #89449 /* ~Yes. Of course I see the trees.~ */ GOTO 2
  IF ~~ THEN REPLY #89450 /* ~I'd rather not talk about the trees.~ */ GOTO 3
  IF ~~ THEN REPLY #89451 /* ~No! What are you talking about?!~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 1.0 6.0
  SAY #89452 /* ~But do ya SEE them? I could stand here and watch them for hours. This forest is, like, IMMENSE.~ [OH89452] */
  IF ~~ THEN REPLY #89453 /* ~It's not that big.~ */ GOTO 8
  IF ~~ THEN REPLY #89454 /* ~Yeah, man, I see it. The immensity.~ */ GOTO 9
  IF ~~ THEN REPLY #89455 /* ~Interesting, but I had some questions for you.~ */ GOTO 3
  IF ~~ THEN REPLY #89456 /* ~I see. Sorry, but I should be going.~ */ GOTO 10
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.2 7.0
  SAY #89457 /* ~Whoa, whoa! Relax! Your aura just got all weird and jagged-looking. We all have questions, my friend... You want to know what I say? I say, let's sit back and let the universe answer them.~ [OH89457] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #89458 /* ~You want to know what I'm thinkin' about? Wilson.~ [OH89458] */
  IF ~~ THEN REPLY #89459 /* ~Wilson?~ */ GOTO 5
  IF ~  GlobalGT("ohr_wilson_plot","global",0)
~ THEN REPLY #89460 /* ~Wilson? Wilson the bear?~ */ GOTO 5
  IF ~~ THEN REPLY #89461 /* ~I have no time for this. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 9.0 10.0 10.1
  SAY #89462 /* ~That's right. Best bear in the world. That guy had heart, you know? Anyway, I haven't seen him around for a bit. Tell him I said "hey" if you see him... I'm gonna get back to doing the brews.~ [OH89462] */
  IF ~~ THEN DO ~AddJournalEntry(94462,QUEST)
~ EXIT
  IF ~  IfValidForPartyDialogue("neera")
~ THEN DO ~AddJournalEntry(94462,QUEST)
~ EXTERN ~NEERAJ~ 27
END

IF ~~ THEN BEGIN 6 // from: 1.2
  SAY #89464 /* ~Ha ha ha! That was great, man! You are a SLY one! Listen though, my friend. I'm serious about the forest. I know you see the trees... ~ [OH89464] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 0.1
  SAY #89465 /* ~Totally, totally! I can see it, I can see it. Don't let it get to you, though; "man" is just a label, you know? It's, like, not what you ARE. It's just what I'm calling you... ~ [OH89465] */
  IF ~~ THEN REPLY #89466 /* ~Fine. I have questions I would ask you.~ */ GOTO 3
  IF ~~ THEN REPLY #89467 /* ~That explanation wouldn't satisfy anyone, but I'll overlook it for now. Tell me your name.~ */ GOTO 1
  IF ~~ THEN REPLY #89468 /* ~Forget it. I'm through talking to you.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 2.0
  SAY #89469 /* ~Aw, don't say that. Think of the little bugs and the big old trees and all the stuff in between!~ [OH89469] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 2.1 8.0
  SAY #89470 /* ~It's everything. It's like the whole universe rolled into a ball of wild green forest life. You know, I really wish Wilson were here. He'd love to see this.~ [OH89470] */
  IF ~~ THEN REPLY #89459 /* ~Wilson?~ */ GOTO 5
END

IF ~~ THEN BEGIN 10 // from: 0.3 2.3 7.2
  SAY #89471 /* ~Whoa, so abrupt! Slow down! Didn't mean to scare you off. I know you're in a rush, but I just want to mention that you should bring Wilson by if you ever see him.~ [OH89471] */
  IF ~~ THEN REPLY #89459 /* ~Wilson?~ */ GOTO 5
  IF ~  GlobalGT("ohr_wilson_plot","global",0)
~ THEN REPLY #89460 /* ~Wilson? Wilson the bear?~ */ GOTO 5
  IF ~~ THEN REPLY #89461 /* ~I have no time for this. Farewell.~ */ EXIT
END

IF ~  AreaCheck("oh6100")
!NumberOfTimesTalkedTo(0)
!IfValidForPartyDialogue("wilson")
~ THEN BEGIN 11 // from:
  SAY #89472 /* ~Hey, man! You're back... I hope you bring Wilson around one of these days.~ [OH89472] */
  IF ~~ THEN REPLY #89473 /* ~Do you have time for some questions?~ */ GOTO 12
  IF ~~ THEN REPLY #89474 /* ~We'll see. Farewell, Zaviak.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #89475 /* ~Sorry, man. I'm in the middle of something beautiful that I can't really explain... ~ [OH89475] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("oh6100")
Global("ohn_zaviak_plot","locals",0)
IfValidForPartyDialogue("wilson")
~ THEN BEGIN 13 // from:
  SAY #89476 /* ~AWW! Hey, man! It's you. Long time, no see. REAL long time. How are the salmon swimmin'? Been shakin' any beehives?~ [OH89476] */
  IF ~~ THEN DO ~SetGlobal("ohn_zaviak_plot","locals",1)
~ EXTERN ~WILSONJ~ 6
END

IF ~~ THEN BEGIN 14 // from:
  SAY #89478 /* ~Oh yeah, honey's the best! Ha ha ha! Well, you asked, so I'm gonna tell ya: The camp is great; it's hard being a wild mage on the run, you know, but this place kinda feels like home.~ [OH89478] */
  IF ~~ THEN EXTERN ~WILSONJ~ 7
END

IF ~~ THEN BEGIN 15 // from:
  SAY #89480 /* ~Oh yeah, they're amazing. So glad you found them... Hey, man. Wilson says you've been doing right by him. I just want to say thanks for droppin' by and bringin' him along.~ [OH89480] */
  IF ~~ THEN REPLY #89481 /* ~I'm happy to have reunited such great friends. ~ */ GOTO 16
  IF ~~ THEN REPLY #89482 /* ~I don't suppose you could give me something for my efforts?~ */ GOTO 16
  IF ~~ THEN REPLY #89483 /* ~I'm glad it's over.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 15.2
  SAY #89484 /* ~Here, take these as thanks. What comes around, goes around, you know? They're from a recent batch. They'll make you real strong and give you some really deep insights, too. Aw, man, don't look—I'm about to cry. Take care!~ [OH89484] */
  IF ~~ THEN DO ~EraseJournalEntry(94462)
AddJournalEntry(94463,QUEST_DONE)
GiveItemCreate("ohnpotn1",Player1,5,0,0)
~ EXIT
END

IF ~  AreaCheck("oh6100")
Global("ohn_zaviak_plot","locals",1)
IfValidForPartyDialogue("wilson")
~ THEN BEGIN 17 // from:
  SAY #89485 /* ~Oh hey! It's my favorite hero and my favorite bear, side by side!~ [OH89485] */
  IF ~~ THEN EXTERN ~WILSONJ~ 8
END

IF ~~ THEN BEGIN 18 // from:
  SAY #89487 /* ~Ha ha, that's right, Wil. Such a great insight. Hey, man, I know you have your pick of strong and mighty warriors, but I don't know if you could ever find anyone to give you better advice than Wilson. Plus, he's a big ol' shaggy bear!~ [OH89487] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("mazzy")
~ THEN EXTERN ~MAZZYJ~ 209
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 827
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 549
END

IF ~  AreaCheck("OH6300")
GlobalLT("OHNSUB42","OH6300",2)
~ THEN BEGIN 19 // from:
  SAY #93114 /* ~Whoa! You're here, man! Thank the gods—I mean, thank the UNIVERSE! I knew that great big void was lookin' out for me. Gotta open the cage first, though.~ [OH93114] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERAJ~ 92
  IF ~  IfValidForPartyDialogue("Wilson")
~ THEN EXTERN ~WILSONJ~ 9
END

IF ~~ THEN BEGIN 20 // from:
  SAY #93117 /* ~I'm not sure, man. But hey, that crazy lady probably has some notes somewhere around, right? Oh yeah, one other thing. When she opened our cages, she always did mine fourth. Not sure why.~ [OH93117] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6300")
Global("OHNSUB42","OH6300",2)
~ THEN BEGIN 21 // from:
  SAY #93132 /* ~You did it, man! You really did it! I always knew you would. See ya back at the camp!~ [OH93132] */
  IF ~~ THEN DO ~IncrementGlobal("OHN_WM_FREED","GLOBAL",1)
AddexperienceParty(5000)
FadeFromColor([30.0],0)
MoveBetweenAreas("OH6200",[1550.470],SSW)
~ EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_ZAVIAK_FINALE","LOCALS",0)
~ THEN BEGIN 22 // from:
  SAY #93550 /* ~Hey, man! I just wanted to say I'm SOOO glad to be back here. I'm free as a bird now, thanks to you!~ [OH93550] */
  IF ~~ THEN REPLY #93551 /* ~That you are, Zaviak. What's next?~ */ DO ~SetGlobal("OHN_ZAVIAK_FINALE","LOCALS",1)
~ GOTO 23
  IF ~~ THEN REPLY #93552 /* ~You're welcome.~ */ DO ~SetGlobal("OHN_ZAVIAK_FINALE","LOCALS",1)
~ GOTO 24
  IF ~~ THEN REPLY #93553 /* ~Free as a bird? I wouldn't say that. You've no place to go.~ */ DO ~SetGlobal("OHN_ZAVIAK_FINALE","LOCALS",1)
~ GOTO 25
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #93554 /* ~Ha ha ha! Who knows?! I go where the universe takes me.~ [OH93554] */
  IF ~~ THEN REPLY #93555 /* ~The universe, in this case, being Telana and the others.~ */ GOTO 24
  IF ~~ THEN REPLY #93556 /* ~I see. Well, I wish you good luck.~ */ GOTO 27
END

IF ~~ THEN BEGIN 24 // from: 22.1 23.0
  SAY #93557 /* ~You got it, man!~ [OH93557] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 22.2
  SAY #93558 /* ~Aw, come on! Don't bring me down. I've got plenty of places to go.~ [OH93558] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.0 25.0 27.0
  SAY #93559 /* ~This stone is gonna roll with Telana for a bit till we find someplace good. Then I'll settle down and get mossy... but that's a long ways away.~ [OH93559] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 23.1
  SAY #93560 /* ~Thanks, man!~ [OH93560] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 28 // from: 26.0
  SAY #93561 /* ~Till then, I'm gonna mix my brews, enjoy life, and do what I can for Telana. And hey, now that Hayes is out of the picture... ~ [OH93561] */
  IF ~~ THEN REPLY #93562 /* ~You think you have a chance with Telana?!~ */ GOTO 29
  IF ~~ THEN REPLY #93563 /* ~Tread lightly. Telana's still very hurt by what happened with Hayes.~ */ GOTO 30
  IF ~~ THEN REPLY #93564 /* ~Interesting choice.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0 28.2 30.0
  SAY #93565 /* ~Stranger things have happened, that's all I'm saying! Stranger things have happened.~ [OH93565] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("WILSON")
~ THEN EXTERN ~WILSONJ~ 10
END

IF ~~ THEN BEGIN 30 // from: 28.1
  SAY #93566 /* ~I know, I know. She's pretty down. And honestly? I'm not sure I'm her type. But you never know…~ [OH93566] */
  IF ~~ THEN GOTO 29
END

IF ~  AreaCheck("OH6200")
Global("OHN_ZAVIAK_FINALE","LOCALS",1)
~ THEN BEGIN 31 // from:
  SAY #93568 /* ~Telana sure is beautiful, isn't she? Wow, man. Just wow.~ [OH93568] */
  IF ~~ THEN EXIT
END
