// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDHIGG01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDHIGG01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
Global("BardPlot1","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #40897 /* ~Greetings, greetings, greetings! I am Higgold, director of fine theatricals, musicals, and other entertainments. Most recently from Calimport, where I needn't return quickly due to the sensitivity of one particular huzzah...~ [BDHIGG02] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40898 /* ~...but we needn't get into that. Goodman Thunderburp has told me your situation, and I would be pleased to offer my service as director of this fine concern!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #40899 /* ~~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #40903 /* ~Now, let's see... yes, mm-hm... yes, this looks like a fine playhouse. Athkatla hasn't had many of these. Traveling troupes? Yes. Permanent playhouses? No.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #40904 /* ~I know a few actors that aren't working, but it'll take some time to find them, as well as a worthy play to put into production. A week for that, I think.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #40905 /* ~About six weeks after that for rehearsing and then this playhouse of yours should start making decent coin, so long as all goes well.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #40907 /* ~Your part, my good <PRO_MANWOMAN>, is to provide the investment to stage the play as well as make important decisions. You'll also reap the majority of the profits.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #40909 /* ~So... what do you say, then? Do we have a deal?~ */
  IF ~~ THEN REPLY #40911 /* ~All right... a deal it is.~ */ GOTO 8
  IF ~~ THEN REPLY #40912 /* ~No, I'm not interested.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0 11.0 11.1
  SAY #40913 /* ~Excellent! I'll start looking for actors and a play right away. It shouldn't take more than half a week, and I'll send word as soon as I'm ready to go.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #40914 /* ~So... a few days it is. When you come next, bring some coin for investment... and then we can get this playhouse rolling once again!~ */
  IF ~~ THEN DO ~SetGlobalTimer("MeetHiggin","GLOBAL",THREE_DAYS)
MoveToPointNoInterrupt([226.1252])
Wait(1)
EscapeArea()~ UNSOLVED_JOURNAL #46853 /* ~Running the Five Flagons playhouse

The director is a strange little man named Higgold, whom I've agreed to put in charge of staging a play. He said it would take about a week to roust up some actors and a decent play to put into production, and bade me to return after that time... with some coin, naturally, to invest.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.1
  SAY #40916 /* ~What do you intend to do, then? You do not know where to find the actors, and Goodman Thunderburp says you've other business to take care of!~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #40918 /* ~ 'Tis the dream of any bard to be a patron for an established playhouse, no? And without me, you'd certainly have to give up your wandering life, to be sure.~ */
  IF ~~ THEN REPLY #40919 /* ~If you put it that way, how could I refuse?~ */ GOTO 8
  IF ~~ THEN REPLY #61054 /* ~Do what you wish, I will participate only if I want to.~ */ GOTO 8
END

IF WEIGHT #1 ~Global("Higgin","AR0523",1)~ THEN BEGIN 12 // from:
  SAY #41059 /* ~It is good to see you again, my patron. I have managed to gather together a play as well as a troupe of actors, as I promised.~ [BDHIGG07] */
  IF ~~ THEN DO ~SetGlobal("Higgin","AR0523",2)~ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #41060 /* ~They are a fine lot. I have worked with some, and they should serve well. As for the play, I have come across a translated copy of, uh, "The Sorcerer's Bane."~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #41062 /* ~You will like it, my <PRO_LADYLORD>. A grand epic about the pride of a great sorcerer and the love that is his downfall. Seldom performed, but well attended when it is.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #41063 /* ~The only problem I am having is deciding who will play Karenina, the lead female role. There are two actresses in the troupe who are desperate for the part.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #41064 /* ~I know them both well and cannot decide, so I shall leave the choice to you. Here... I shall introduce you to both of them, as well as the rest of the actors.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31b")~ EXIT
END

IF WEIGHT #2 ~Global("BardPlot1","GLOBAL",1)~ THEN BEGIN 17 // from:
  SAY #41067 /* ~Now, here they are. The first two are Wynn and Ketrick; they play several minor roles between them. A fine pair I stole from a traveling troupe a day ago.~ */
  IF ~~ THEN EXTERN ~BDACT01~ 3
END

IF ~~ THEN BEGIN 18 // from:
  SAY #41072 /* ~Pfeh! Pay no attention to that, <CHARNAME>. 'Tis only actor superstition and nothing more. There is no curse on "Sorcerer's Bane," of that you can be sure.~ */
  IF ~~ THEN EXTERN ~BDACT05~ 5
END

IF ~~ THEN BEGIN 19 // from:
  SAY #41074 /* ~I will call it "the Turmish play" if you wish, but this curse talk will just make us all more upset. It is a play worthy of this troupe, and we will do it.~ */
  IF ~~ THEN EXTERN ~BDACT05~ 6
END

IF ~~ THEN BEGIN 20 // from:
  SAY #41076 /* ~Aye. And the first of our potential Kareninas is an actress that I have worked with before. A fine actress from Murann by the name of Jenna.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 4
END

IF ~~ THEN BEGIN 21 // from:
  SAY #41084 /* ~Now my dear, our patron will be the, ah, one who makes the final decision, not me. Mmm... so, yes, this one is Iltheia. A fine talent from Waterdeep, in fact.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 7
END

IF ~~ THEN BEGIN 22 // from:
  SAY #41087 /* ~That's, ah, quite enough, ladies. I will tell you shortly what our <PRO_LADYLORD> patron has to say about it. Now, if you all go backstage, I will speak to you anon.~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",2)
SetGlobal("ReturnToPositions","AR0523",1)~ UNSOLVED_JOURNAL #46854 /* ~Running the Five Flagons playhouse

Higgold has gathered together his actors and introduced me to them. His choice of play, "The Sorcerer's Bane," seems to be cursed in some manner, according to the actors. Higgold scoffs at the idea, and hopefully, he's right.~ */ EXIT
END

IF WEIGHT #3 ~Global("BardPlot1","GLOBAL",2)~ THEN BEGIN 23 // from:
  SAY #41088 /* ~So, you've seen both, and you can see my problem. Jenna is perfect for the role and more than willing, but, to tell the truth, Iltheia is a far better actress.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #41089 /* ~But Iltheia is... how shall I put this... difficult, <CHARNAME>. She is a handful, but a sheer delight to watch. She could bring us great reviews, you see?~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #41090 /* ~Jenna will be less of a problem and will allow the other actors to shine... if she can do the role properly. And who knows? She may surprise me.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #41091 /* ~What do you think, <CHARNAME>? Which of the two would you like to see in the role?~ */
  IF ~~ THEN REPLY #41092 /* ~I don't think we want problems on our first production. Have Jenna play Karenina.~ */ GOTO 27
  IF ~~ THEN REPLY #41093 /* ~We need a star for our first play... if Iltheia will shine, then have her take the stage.~ */ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #41095 /* ~Yes... yes, you are correct. Jenna will do adequately as Karenina, and the playhouse does not need the disruption that Iltheia would hand us. I agree.~ */
  IF ~~ THEN DO ~SetGlobal("playlead","GLOBAL",2)
SetGlobal("playquality","GLOBAL",3)~ UNSOLVED_JOURNAL #46855 /* ~Running the Five Flagons playhouse

Higgold asked me to pick between two actresses for the lead role, Karenina. I chose Jenna, as she seems far less trouble... hopefully, my choice is sound.~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 26.1
  SAY #41098 /* ~*sigh* Somehow I knew that was what you would say, and it is the right choice, even if I didn't want to admit it. Very well... Iltheia shall play Karenina.~ */
  IF ~~ THEN DO ~SetGlobal("PlayLead","GLOBAL",1)
SetGlobal("PlayQuality","GLOBAL",5)~ UNSOLVED_JOURNAL #46856 /* ~Running the Five Flagons playhouse

Higgold asked me to pick between two actresses for the lead role, Karenina. I chose Iltheia. While she seems a bit of a diva, she is the better actress by Higgold's own admission... and I am sure I can handle whatever problems she causes.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 27.0 28.0
  SAY #41099 /* ~There is one other matter that must be handled before we begin. It is, of course, the investment required. Actors, props, criers—all of this requires coin.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #41100 /* ~At minimum, a bare-bones production, we can get by on 1,000 gold pieces. Of course, extra would make the play that much more presentable.~ */
  IF ~PartyGoldGT(999)~ THEN REPLY #41101 /* ~I am not willing to put in 1,000 gp, Higgold.~ */ GOTO 31
  IF ~PartyGoldLT(1000)~ THEN REPLY #41102 /* ~I do not have 1,000 gp to put into this, Higgold...~ */ GOTO 31
  IF ~PartyGoldGT(999)~ THEN REPLY #41103 /* ~Very well. I suppose 1,000 gp is good enough... but I am willing to part with no more.~ */ GOTO 33
  IF ~PartyGoldGT(999)~ THEN REPLY #41104 /* ~I can afford to put in a bit more than 1,000 gp, I suppose.~ */ GOTO 34
END

IF ~~ THEN BEGIN 31 // from: 30.0 30.1
  SAY #41105 /* ~Ah. I thought... well, no matter. We shall have to get some of our items on credit and pay the actors from the proceeds. It will be very bare-bones indeed.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #41106 /* ~You will only get half the usual profits as a result, but I am sure we'll earn enough to pay all involved, and we can use any profit to fund next season, yes?~ */
  IF ~~ THEN DO ~SetGlobal("PlayHalfProfit","GLOBAL",1)~ GOTO 41
END

IF ~~ THEN BEGIN 33 // from: 30.2
  SAY #41107 /* ~Are you sure of that, <CHARNAME>? 1,000 gold will yield a small production with few props. More will make all the difference here...~ */
  IF ~~ THEN REPLY #41108 /* ~1,000 gold is all I wish to spend, Higgold.~ */ DO ~TakePartyGold(1000)
DestroyGold(1000)~ GOTO 35
  IF ~PartyGoldGT(999)~ THEN REPLY #41109 /* ~I suppose I could afford more than 1,000 gp.~ */ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 30.3 33.1
  SAY #41110 /* ~That is a relief. A finely wrought production should make a tidy profit in this culture-starved city. So, how much do you think would suffice?~ */
  IF ~PartyGoldGT(999)~ THEN REPLY #41111 /* ~Actually, perhaps 1,000 gp is enough after all.~ */ DO ~TakePartyGold(1000)
DestroyGold(1000)~ GOTO 35
  IF ~PartyGoldGT(1999)~ THEN REPLY #41112 /* ~I can afford 2,000 gp.~ */ DO ~TakePartyGold(2000)
DestroyGold(2000)
SetGlobal("PlayInvestment","GLOBAL",1)~ GOTO 36
  IF ~PartyGoldGT(2999)~ THEN REPLY #41113 /* ~I can afford 3,000 gp.~ */ DO ~TakePartyGold(3000)
DestroyGold(3000)
SetGlobal("PlayInvestment","GLOBAL",2)~ GOTO 36
  IF ~PartyGoldGT(3999)~ THEN REPLY #41114 /* ~I will put in 4,000 gp, Higgold.~ */ DO ~TakePartyGold(4000)
DestroyGold(4000)
SetGlobal("PlayInvestment","GLOBAL",3)~ GOTO 37
  IF ~PartyGoldGT(4999)~ THEN REPLY #41115 /* ~I will put in 5,000 gp, Higgold.~ */ DO ~TakePartyGold(5000)
DestroyGold(5000)
SetGlobal("PlayInvestment","GLOBAL",4)~ GOTO 37
  IF ~PartyGoldGT(9999)~ THEN REPLY #41116 /* ~10,000 gp, no more.~ */ DO ~TakePartyGold(10000)
DestroyGold(10000)
SetGlobal("PlayInvestment","GLOBAL",5)~ GOTO 38
END

IF ~~ THEN BEGIN 35 // from: 33.0 34.0
  SAY #41117 /* ~If that is what you wish. We will skimp on the extras... and minimal props... but it can be done. Hopefully, the acting is good, and you might yet make a profit.~ */
  IF ~~ THEN DO ~SetGlobal("PlayHalfProfit","GLOBAL",1)~ GOTO 41
END

IF ~~ THEN BEGIN 36 // from: 34.1 34.2
  SAY #41119 /* ~Most excellent, <CHARNAME>. The extra gold will do well put towards spreading the word of the play and buying extra props and backdrops.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 37 // from: 34.3 34.4
  SAY #41120 /* ~Wonderful! We can have some very elaborate costumes made, then, as well as some fine props! This should be a most excellent production!~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 38 // from: 34.5
  SAY #41121 /* ~This should be a first-class production then. Costumes, props, proper artists to do backdrops, and criers will shout across Athkatla for opening night!~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 39 // from:
  SAY #41140 /* ~I shall treat it with caution, Zaren. *sigh* That, <CHARNAME>, was Zaren, our Turmish sorcerer Velden. A fine actor from Scornubel that I managed to entice.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #41141 /* ~And let's see... Marcus, isn't it? A journeyman actor still learning. He will play apprentice Whitten, some minor parts, as well as work with props and such.~ */
  IF ~~ THEN EXTERN ~BDACT06~ 5
END

IF ~~ THEN BEGIN 41 // from: 32.0 35.0 36.0 37.0 38.0
  SAY #41151 /* ~Well then, now that business is resolved, we shall begin rehearsals at once. There will be much, much to do, naturally, and only six or seven weeks to do it in.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #41152 /* ~If any problems require attention, <CHARNAME>, I will send Meck to find you, but please visit as you wish. This is, after all, your playhouse and home.~ */
  IF ~~ THEN DO ~SetGlobalTimer("MeetHiggin","GLOBAL",FOUR_DAYS)
SetGlobal("BardPlot1","GLOBAL",3)~ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #41153 /* ~Before I run off, however, and slap this sorry group of actors into shape, perhaps you'd like to ask a question or two?~ */
  IF ~~ THEN REPLY #41155 /* ~When do I start making money?~ */ GOTO 44
  IF ~~ THEN REPLY #41156 /* ~How often do you need me to be present here?~ */ GOTO 45
  IF ~~ THEN REPLY #41157 /* ~What's the real story behind this curse?~ */ GOTO 48
  IF ~~ THEN REPLY #41158 /* ~No, I think I'll be on my way.~ */ GOTO 51
END

IF ~~ THEN BEGIN 44 // from: 43.0 46.0 47.0 50.0
  SAY #41159 /* ~Heh. We have to rehearse first, my <PRO_LADYLORD>. Once the play opens, profits will come, not to worry. It will, though, depend on how well opening night goes.~ */
  IF ~~ THEN REPLY #41160 /* ~How often do you need me to be present here?~ */ GOTO 45
  IF ~~ THEN REPLY #41161 /* ~What's the real story behind this curse?~ */ GOTO 48
  IF ~~ THEN REPLY #41162 /* ~I'll be going, then.~ */ GOTO 51
END

IF ~~ THEN BEGIN 45 // from: 43.1 44.0 50.1
  SAY #41163 /* ~As often as you are needed, <CHARNAME>... which should not be too much. Considering that we are doing the Turmish play, you can never be certain.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #41164 /* ~And you will, of course, need to be present for the dress rehearsal before the play opens, to approve it. I'll keep you abreast of any problems aside from that.~ */
  IF ~~ THEN REPLY #41165 /* ~When do I start making money?~ */ GOTO 44
  IF ~~ THEN REPLY #41166 /* ~What's the real story behind this curse?~ */ GOTO 48
  IF ~~ THEN REPLY #41167 /* ~What happens if you can't get ahold of me? I travel a fair amount.~ */ GOTO 47
  IF ~~ THEN REPLY #41168 /* ~Well, I'll be going, then.~ */ GOTO 51
END

IF ~~ THEN BEGIN 47 // from: 46.2
  SAY #41169 /* ~Hmm, well, if you can't return soon enough, I will make my own judgment. For large problems, though, I may have to wait until your return. We shall see.~ */
  IF ~~ THEN REPLY #41170 /* ~When do I start making money?~ */ GOTO 44
  IF ~~ THEN REPLY #41171 /* ~What's the real story behind this curse?~ */ GOTO 48
  IF ~~ THEN REPLY #41172 /* ~Well, I'll be going, then.~ */ GOTO 51
END

IF ~~ THEN BEGIN 48 // from: 43.2 44.1 46.1 47.1
  SAY #41173 /* ~Ah... it's a long story, really. Zaren is right—the tale says there was an actual Turmish sorcerer named Velden and that he cursed the play out of anger.~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #41175 /* ~Stories have abounded of troupes abandoning the play due to strange mishaps and deaths and such, but these are stories and nothing more.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #41176 /* ~The playwright, Brode, was a master. It is a fine play, one that will bring acclaim if we get it off the ground. That is why I chose it, the curse be damned!~ */
  IF ~~ THEN REPLY #41178 /* ~When do I start making money?~ */ GOTO 44
  IF ~~ THEN REPLY #41179 /* ~How often do you need me to be present here?~ */ GOTO 45
  IF ~~ THEN REPLY #41180 /* ~Well, I'll be going, then.~ */ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 43.3 44.2 46.3 47.2 50.2
  SAY #41181 /* ~As you wish, then. I shall get started and see you when next you stop in, <CHARNAME>.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #46857 /* ~Running the Five Flagons playhouse

With the matter of financing settled, the play is ready to begin rehearsals. Higgold has said he will send someone to find me if there are any problems that require my attention. Rehearsals should take six to seven weeks, so I suppose I shouldn't travel to any other dimensions in the meantime... that might make me difficult to find, heh.

But it's official regardless. I am the patron of an actual theater.~ */ EXIT
END

IF WEIGHT #4 ~Global("BardPlot1","GLOBAL",3)~ THEN BEGIN 52 // from:
  SAY #41184 /* ~Greetings, my patron. Everything is proceeding fairly well... although it is still quite early in the rehearsal stage, naturally. Nothing to worry about yet.~ [BDHIGG08] */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~Global("Plot1Failed","AR0523",1)
~ THEN BEGIN 53 // from:
  SAY #41185 /* ~Good to see you, my patron. We had a problem with Iltheia angering the others, you see... but the situation has been... handled... as best as I was able. I had to do something.~ */
  IF ~~ THEN DO ~SetGlobal("Plot1Failed","AR0523",2)
SetGlobal("BardPlotOn","GLOBAL",0)
SetGlobal("BardPlot1","GLOBAL",6)~ EXIT
END

IF WEIGHT #6 ~Global("Plot1Failed","AR0523",1)
~ THEN BEGIN 54 // from:
  SAY #41186 /* ~Good to see you, my patron. We had a problem with Iltheia sabotaging Jenna, but... it has been dealt with, more or less. I made a decision as best as I was able.~ */
  IF ~~ THEN DO ~SetGlobal("Plot1Failed","AR0523",1)
SetGlobal("BardPlotOn","GLOBAL",0)
SetGlobal("BardPlot1","GLOBAL",6)~ EXIT
END

IF WEIGHT #7 ~Global("BardPlot1","GLOBAL",6)~ THEN BEGIN 55 // from:
  SAY #41187 /* ~Hmph! Women! Anyway, the situation has been resolved. All is proceeding normally, except perhaps for some hurt feelings. Nothing new to the theater, though.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~Global("Plot2Failed","AR0523",1)~ THEN BEGIN 56 // from:
  SAY #41188 /* ~I fear a problem has arisen. Zaren was improvising dialogue... said his was better. I said to stop, and he isn't happy. I had to make a decision on my own, though.~ */
  IF ~~ THEN DO ~SetGlobal("Plot2Failed","AR0523",2)
SetGlobal("BardPlotOn","GLOBAL",0)
SetGlobal("BardPlot1","GLOBAL",9)~ EXIT
END

IF WEIGHT #9 ~Global("BardPlot1","GLOBAL",9)~ THEN BEGIN 57 // from:
  SAY #41189 /* ~The play is proceeding, my patron. There have been a few hiccups, as is to be expected, but I am sure we will finish the play without further problems.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 ~Global("Plot4Failed","AR0523",1)~ THEN BEGIN 58 // from:
  SAY #41190 /* ~A problem has arisen, I fear. Strange noises and things going missing, <CHARNAME>. The actors are spooked... they think it's the curse.~ [BDHIGG10] */
  IF ~~ THEN GOTO 167
END

IF WEIGHT #11 ~Global("BardPlot1","GLOBAL",16)~ THEN BEGIN 59 // from:
  SAY #41192 /* ~There's no end of complications, are there? If it weren't for the curse, everything would be running fine! *sigh* This had better all be worth it, that's all I can say.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 ~Global("Plot3Failed","AR0523",1)
~ THEN BEGIN 60 // from:
  SAY #41193 /* ~A problem has arisen, I fear. Some of the troupe isn't happy with Zaren. He seriously wants to rewrite portions of the play!~ [BDHIGG10] */
  IF ~~ THEN GOTO 168
END

IF WEIGHT #13 ~Global("BardPlot1","GLOBAL",12)~ THEN BEGIN 61 // from:
  SAY #41194 /* ~There's no end of complications, are there? The cast is jittery, mad, sniping at each other... HAH! Actors are like children, but the play WILL be ready, my <PRO_LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #14 ~Global("Plot5Failed","AR0523",1)~ THEN BEGIN 62 // from:
  SAY #41195 /* ~A problem has arisen, I fear. The musician we had hired disappeared, oddly... debt problems, I hear. And he took the music score with him.~ [BDHIGG10] */
  IF ~~ THEN GOTO 169
END

IF WEIGHT #15 ~Global("BardPlot1","GLOBAL",19)~ THEN BEGIN 63 // from:
  SAY #41196 /* ~There's no end of complications, are there? Bloody actors! Bah! All I ask is for them to ACT! You'd think they'd be willing to do THAT!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #16 ~Global("Plot6Failed","AR0523",1)~ THEN BEGIN 64 // from:
  SAY #41197 /* ~There's no end of complications, are there? There were Turmish fanatics here, protesting the play. They ruined a lot of props before the guard ousted them.~ */
  IF ~~ THEN GOTO 170
END

IF WEIGHT #17 ~Global("BardPlot1","GLOBAL",42)~ THEN BEGIN 65 // from:
  SAY #41198 /* ~Eh, the play is coming along... rather well, my patron. The dress rehearsal is tomorrow, once we clean up this mess. Best you go get some rest and let me take care of this.~ [BDHIGG11] */
  IF ~~ THEN EXIT
END

IF WEIGHT #18 ~Global("BardPlot1","GLOBAL",50)~ THEN BEGIN 66 // from:
  SAY #41199 /* ~Greetings, patron. Opening night is soon; the actors are quite excited. Me, I just hope it goes well. It will do wonders for my reputation.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #19 ~Global("BardPlot1","GLOBAL",4)~ THEN BEGIN 67 // from:
  SAY #41200 /* ~Greetings, my patron, it is good you are here! I didn't foresee troubles so soon, but the girls—ah, it will be easier if I call them out. A moment, patron.~ [BDHIGG08] */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",5)
StartCutSceneMode()
StartCutScene("Cut31c")~ EXIT
END

IF ~~ THEN BEGIN 68 // from:
  SAY #41208 /* ~Enough! Both of you!~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #41209 /* ~<CHARNAME>, this has been going on for days! They will not listen to anything I say! Please tell me what I should do... so that they will listen!~ */
  IF ~Global("playlead","GLOBAL",2)~ THEN REPLY #41218 /* ~Well... Iltheia does have more talent, experience, and drive. Perhaps she should be in the lead.~ */ DO ~AddexperienceParty(6750)
SetGlobal("playlead","GLOBAL",1)
IncrementGlobal("playquality","GLOBAL",1)~ EXTERN ~BDACT03~ 15
  IF ~Global("playlead","GLOBAL",2)~ THEN REPLY #41219 /* ~Iltheia, play your role as it is meant to be! Any more nonsense and you'll be out on the street with NO part at all!~ */ DO ~AddexperienceParty(15750)
IncrementGlobal("playquality","GLOBAL",1)~ EXTERN ~BDACT04~ 17
  IF ~Global("playlead","GLOBAL",2)~ THEN REPLY #41220 /* ~Perhaps Iltheia's role could be expanded a little. It will give her a chance to shine and perhaps help the play overall.~ */ DO ~AddexperienceParty(6750)
IncrementGlobal("playquality","GLOBAL",-1)~ EXTERN ~BDACT04~ 18
  IF ~Global("playlead","GLOBAL",1)~ THEN REPLY #41221 /* ~I will not suffer a prima donna, Iltheia; it will hurt the play. Jenna, you will play Karenina from now on.~ */ DO ~AddexperienceParty(6750)
SetGlobal("playlead","GLOBAL",2)
IncrementGlobal("playquality","GLOBAL",-1)~ EXTERN ~BDACT04~ 19
  IF ~Global("playlead","GLOBAL",1)~ THEN REPLY #41222 /* ~You are an excellent actress, Iltheia... Perhaps you are deserving of a bit more pay as a result. But only if I see results.~ */ DO ~AddexperienceParty(11500)~ EXTERN ~BDACT04~ 20
  IF ~Global("playlead","GLOBAL",1)~ THEN REPLY #41223 /* ~I will not allow this nonsense, Iltheia. Any more and you will have no role at all!~ */ DO ~AddexperienceParty(6750)
IncrementGlobal("playquality","GLOBAL",-1)~ EXTERN ~BDACT04~ 21
  IF ~~ THEN REPLY #41224 /* ~This is just petty bickering. There's no reason for me to get involved... let them settle it by themselves.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-2)~ EXTERN ~BDACT03~ 21
END

IF ~~ THEN BEGIN 70 // from:
  SAY #41225 /* ~Good enough. The decision has been made, girls, and I will not hear another word about this! Back to rehearsals, both of you!~ */
  IF ~~ THEN DO ~SetGlobal("ReturnToPositions","AR0523",1)
SetGlobalTimer("MeetHiggin2","GLOBAL",THREE_DAYS)
SetGlobal("BardPlot1","GLOBAL",6)
SetGlobal("BardPlotOn","GLOBAL",0)~ EXIT
END

IF ~~ THEN BEGIN 71 // from:
  SAY #41257 /* ~Enough, ladies. You heard the <PRO_MANWOMAN>... solve it between yourselves. And I don't want to see any more displays that disrupt the show! Off you go!~ */
  IF ~~ THEN DO ~SetGlobalTimer("MeetHiggin2","GLOBAL",THREE_DAYS)
SetGlobal("ReturnToPositions","AR0523",1)
SetGlobal("BardPlot1","GLOBAL",6)
SetGlobal("BardPlotOn","GLOBAL",0)~ EXIT
END

IF WEIGHT #20 ~Global("BardPlot1","GLOBAL",7)~ THEN BEGIN 72 // from:
  SAY #41279 /* ~<CHARNAME>, it is good that you have come. I have a... crisis with Zaren. He thinks he is too good to follow the script—well, he should be here to defend himself.~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",8)
StartCutSceneMode()
StartCutScene("Cut31d")~ EXIT
END

IF ~~ THEN BEGIN 73 // from:
  SAY #41281 /* ~I've told you a hundred times to stop your damn improvising! Since you won't listen, I asked the <PRO_LADYLORD> patron to come and tell you the same!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 9
END

IF ~~ THEN BEGIN 74 // from:
  SAY #41284 /* ~That's not the point! The other actors never know what you're going to do! They don't improvise as well as you do, and this is not the place for it anyway!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 10
END

IF ~~ THEN BEGIN 75 // from:
  SAY #41287 /* ~Better for you, perhaps. But the other actors can't keep up with you, man!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 11
END

IF ~~ THEN BEGIN 76 // from:
  SAY #41289 /* ~*sigh* See, <CHARNAME>? There's no reasoning with him. It's been a disruption for more than a week now. You'll just tell him to stop this nonsense, right?~ */
  IF ~~ THEN REPLY #41290 /* ~Actually, there's no reason that we shouldn't let Zaren make changes to the script if he believes in it so much.~ */ DO ~IncrementGlobal("playquality","GLOBAL",2)
SetGlobal("zarenchanges","GLOBAL",2)
AddexperienceParty(15750)~ EXTERN ~BDACT05~ 12
  IF ~~ THEN REPLY #41294 /* ~I see nothing wrong with improvisation... especially if the lines are good. The others will just have to keep up.~ */ DO ~IncrementGlobal("playquality","GLOBAL",1)
SetGlobal("zarenchanges","GLOBAL",1)
AddexperienceParty(11500)~ EXTERN ~BDACT05~ 13
  IF ~~ THEN REPLY #41295 /* ~Of course. The play isn't just about you, Zaren... you're part of a troupe. And the script is a good one... follow it.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-1)
SetGlobal("zarenchanges","GLOBAL",0)~ EXTERN ~BDACT05~ 14
END

IF ~~ THEN BEGIN 77 // from:
  SAY #41297 /* ~*sigh* I doubt the other actors will be happy. Rewriting the Turmish play? It's... well, you've made your decision, <CHARNAME>. I'll support it.~ */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 77.0 80.0
  SAY #41298 /* ~Off you go then, Zaren... and don't gloat or I'll be rewriting your scenes myself.~ */
  IF ~~ THEN DO ~SetGlobal("ReturnToPositions","AR0523",1)
SetGlobalTimer("MeetHiggin3","GLOBAL",THREE_DAYS)
SetGlobal("BardPlot1","GLOBAL",9)
SetGlobal("BardPlotOn","GLOBAL",0)~ EXIT
END

IF ~~ THEN BEGIN 79 // from:
  SAY #41300 /* ~Fine, fine... just... DON'T make it harder on the other actors! They're angry enough as it is. There's no need to further aggravate them with your nonsense.~ */
  IF ~~ THEN GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #41301 /* ~If you want to change something, let me know first. I'll support <CHARNAME>'s decision. Maybe there is... some... room for creative improvisation.~ */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 81 // from:
  SAY #41304 /* ~It had better be. And at least this will calm the rest of the troupe down for once. Off you go, Zaren, and remember, this is still a masterful play you're in.~ */
  IF ~~ THEN DO ~SetGlobal("ReturnToPositions","AR0523",1)
SetGlobalTimer("MeetHiggin3","GLOBAL",THREE_DAYS)
SetGlobal("BardPlot1","GLOBAL",9)
SetGlobal("BardPlotOn","GLOBAL",0)~ EXIT
END

IF WEIGHT #21 ~Global("BardPlot1","GLOBAL",10)~ THEN BEGIN 82 // from:
  SAY #41305 /* ~<CHARNAME>! Thank Milil you've come! I... I've a rebellion here! The actors are all in such a state, and I can do nothing with them! You must help me!~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",11)
StartCutSceneMode()
StartCutScene("Cut31e")~ EXIT
END

IF ~~ THEN BEGIN 83 // from:
  SAY #41330 /* ~You see? Do you see what I have been putting up with? Put an end to this, <CHARNAME>, please!~ */
  IF ~CheckStatGT(LastTalkedToBy(Myself),16,CHR)
OR(2)
Global("ZarenChanges","GLOBAL",2)
Global("ZarenChanges","GLOBAL",1)~ THEN REPLY #41331 /* ~Everything will be fine! You have to trust in Zaren and in the artistic process! He has my support.~ */ DO ~AddexperienceParty(11500)
IncrementGlobal("playquality","GLOBAL",1)~ EXTERN ~BDACT04~ 32
  IF ~CheckStatLT(LastTalkedToBy(Myself),17,CHR)
OR(2)
Global("ZarenChanges","GLOBAL",2)
Global("ZarenChanges","GLOBAL",1)~ THEN REPLY #41334 /* ~Everything will be fine! You have to trust in Zaren and in the artistic process! He has my support.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-1)~ EXTERN ~BDACT04~ 33
  IF ~CheckStatGT(LastTalkedToBy(Myself),16,CHR)
Global("ZarenChanges","GLOBAL",0)~ THEN REPLY #41335 /* ~There will be no changes, as I said, and I trust each of you will do a fine job. It is good you care so much... now put that passion into your work!~ */ DO ~AddexperienceParty(11500)
IncrementGlobal("playquality","GLOBAL",1)~ EXTERN ~BDACT04~ 32
  IF ~CheckStatLT(LastTalkedToBy(Myself),17,CHR)
Global("ZarenChanges","GLOBAL",0)~ THEN REPLY #41339 /* ~There will be no changes, as I said, and I trust each of you will do a fine job. It is good you care so much... now put that passion into your work!~ */ DO ~IncrementGlobal("playquality","GLOBAL",-1)~ EXTERN ~BDACT04~ 33
  IF ~PartyGoldGT(499)~ THEN REPLY #41340 /* ~Things will proceed as I have said; I expect each of you to stop all this. You are here because I pay you... perhaps a bonus of 500 gp will convince you.~ */ DO ~AddexperienceParty(11500)
TakePartyGold(500)
IncrementGlobal("playquality","GLOBAL",1)~ EXTERN ~BDACT02~ 13
  IF ~~ THEN REPLY #41341 /* ~If you want to walk out, then fine. Go. But you'll not be paid a copper. This is my playhouse, and things are done as I wish.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-2)~ EXTERN ~BDACT05~ 22
  IF ~CheckStatLT(LastTalkedToBy(Myself),16,CHR)~ THEN REPLY #41342 /* ~I'll end this right now. I'll rewrite the play myself, and that will be the version that gets used. No arguments.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-1)
SetGlobal("ZarenTalk1","AR0523",5)
StartCutSceneMode()
StartCutScene("Cut31i")~ EXIT
  IF ~OR(2)
CheckStat(LastTalkedToBy(Myself),16,CHR)
CheckStat(LastTalkedToBy(Myself),17,CHR)~ THEN REPLY #41343 /* ~I'll end this right now. I'll rewrite the play myself, and that will be the version that gets used. No arguments.~ */ DO ~SetGlobal("ZarenTalk1","AR0523",6)
StartCutSceneMode()
StartCutScene("Cut31j")~ EXIT
  IF ~CheckStatGT(LastTalkedToBy(Myself),17,CHR)~ THEN REPLY #41344 /* ~I'll end this right now. I'll rewrite the play myself, and that will be the version that gets used. No arguments.~ */ DO ~AddexperienceParty(11500)
IncrementGlobal("playquality","GLOBAL",1)
SetGlobal("ZarenTalk1","AR0523",7)
StartCutSceneMode()
StartCutScene("Cut31j")~ EXIT
END

IF ~~ THEN BEGIN 84 // from:
  SAY #41349 /* ~Now that is the best thing I have heard this week. Now... back to work, all of you!~ */
  IF ~~ THEN DO ~SetGlobal("ReturnToPositions","AR0523",1)
SetGlobalTimer("MeetHiggin4","GLOBAL",THREE_DAYS)
SetGlobal("BardPlot1","GLOBAL",12)
SetGlobal("BardPlotOn","GLOBAL",0)~ EXIT
END

IF ~~ THEN BEGIN 85 // from:
  SAY #41374 /* ~Well, this is the script we're using, and that's final. I don't want to hear any complaints about it, so off you go.~ */
  IF ~~ THEN DO ~SetGlobal("ReturnToPositions","AR0523",1)
SetGlobalTimer("MeetHiggin4","GLOBAL",THREE_DAYS)
SetGlobal("BardPlot1","GLOBAL",12)
SetGlobal("BardPlotOn","GLOBAL",0)~ EXIT
END

IF WEIGHT #22 ~Global("BardPlot1","GLOBAL",13)~ THEN BEGIN 86 // from:
  SAY #41405 /* ~Ah, you are here! You... would not believe what has been occurring. We are finally making progress in rehearsals, and now... other things are happening...~ */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 86.0
  SAY #41406 /* ~We've had props inexplicably fall from tables! A cistern broke and ruined an entire backdrop! Jenna slipped yesterday and almost broke her foot!~ */
  IF ~~ THEN GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #41407 /* ~There's been other strange things, too... noises during the night, creakings and moanings. One of the stage gnomes almost died falling out of the rafters!~ */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 88.0
  SAY #41408 /* ~All the actors are frightened; they believe the curse is assailing us, and I... am beginning to believe it too. Oh, what a fool I was to disregard it!~ */
  IF ~~ THEN REPLY #41409 /* ~These are all coincidences, Higgold. Mishaps happen in every theater production.~ */ GOTO 90
  IF ~~ THEN REPLY #41410 /* ~This sounds quite ominous... what do you want me to do?~ */ GOTO 94
  IF ~~ THEN REPLY #41411 /* ~You aren't just trying to get more money out of me, are you?~ */ GOTO 95
END

IF ~~ THEN BEGIN 90 // from: 89.0
  SAY #41412 /* ~I know that, <CHARNAME>, and I was willing to chalk up most of these as accidents... but so many? Every day, something else happens to frighten us.~ */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 91 // from: 90.0
  SAY #41413 /* ~Even if it is coincidence, the actors don't think so. They are so jittery and nervous they are forgetting lines. Marcus is frightened almost to leaving...~ */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 92 // from: 91.0 94.0 95.0
  SAY #41414 /* ~The... the props and such we mostly recovered or replaced. But Zaren came across someone who has offered to help, and I don't think I can turn down the offer...~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #41415 /* ~The only problem is, er, the expense. But perhaps you should meet her first before I say anything more...~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31g")~ EXIT
END

IF ~~ THEN BEGIN 94 // from: 89.1
  SAY #41416 /* ~Well... you are the <PRO_LADYLORD> patron of the playhouse... I need you to... No, no. I can't say it just like that. You must think I am insane, <CHARNAME>...~ */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 95 // from: 89.2
  SAY #41417 /* ~Err... not quite, my <PRO_LADYLORD> patron, but, in a way, yes. Oh, I should not say it just like that... I do have an explanation! You must think me insane.~ */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 96 // from:
  SAY #41419 /* ~Err... <CHARNAME>, this is Shvanana, a... Turmish priestess from Alaghon, here on pilgrimage. Shvanana, this is <CHARNAME>, patron of the playhouse.~ */
  IF ~~ THEN EXTERN ~BDPRST01~ 1
END

IF ~~ THEN BEGIN 97 // from:
  SAY #41421 /* ~Yes, well. Er... Shvanana says that she can dispel the curse... or at least protect us from it, while we put the play on. For a price, which—~ */
  IF ~~ THEN EXTERN ~BDPRST01~ 2
END

IF ~~ THEN BEGIN 98 // from:
  SAY #41423 /* ~I know it seems like a... large amount, <CHARNAME>, but the cast is incredibly excited about it! They... we would all be relieved if Shvanana would do this...~ */
  IF ~~ THEN EXTERN ~BDPRST01~ 3
END

IF ~~ THEN BEGIN 99 // from:
  SAY #41431 /* ~Oh, thank you, <CHARNAME>! Thank you so much! We... the actors will be substantially relieved! Maybe now we can all get back to work!~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",16)
SetGlobalTimer("MeetHiggin5","GLOBAL",THREE_DAYS)
SetGlobal("BardPlotOn","GLOBAL",0)
ActionOverride("bdprst01",EscapeArea())~ EXIT
END

IF ~~ THEN BEGIN 100 // from:
  SAY #41455 /* ~N-no, Shvanana, wait! No, please! We... we can work something out!~ */
  IF ~~ THEN EXTERN ~BDPRST01~ 10
END

IF ~~ THEN BEGIN 101 // from:
  SAY #41457 /* ~Ooh... why did you do that, <CHARNAME>? I... I will do as you say and speak to the cast, but none of us will feel safe until this play is over and done with!~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",16)
SetGlobalTimer("MeetHiggin5","GLOBAL",THREE_DAYS)
SetGlobal("BardPlotOn","GLOBAL",0)
ActionOverride("bdprst01",EscapeArea())~ EXIT
END

IF ~~ THEN BEGIN 102 // from:
  SAY #41459 /* ~I suppose the actors will feel better knowing that a proper cleric has, er, blessed the playhouse. I will tell them, and we will get back to the rehearsals...~ */
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",16)
SetGlobalTimer("MeetHiggin5","GLOBAL",THREE_DAYS)
SetGlobal("BardPlotOn","GLOBAL",0)
ActionOverride("bdprst01",EscapeArea())~ EXIT
  IF ~IsValidForPartyDialog("Aerie")~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",16)
SetGlobalTimer("MeetHiggin5","GLOBAL",THREE_DAYS)
SetGlobal("BardPlotOn","GLOBAL",0)
ActionOverride("bdprst01",EscapeArea())~ EXTERN ~AERIEJ~ 48
  IF ~!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Anomen")~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",16)
SetGlobalTimer("MeetHiggin5","GLOBAL",THREE_DAYS)
SetGlobal("BardPlotOn","GLOBAL",0)
ActionOverride("bdprst01",EscapeArea())~ EXTERN ~ANOMENJ~ 171
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",16)
SetGlobalTimer("MeetHiggin5","GLOBAL",THREE_DAYS)
SetGlobal("BardPlotOn","GLOBAL",0)
ActionOverride("bdprst01",EscapeArea())~ EXTERN ~VICONIJ~ 33
END

IF WEIGHT #23 ~Global("BardPlot1","GLOBAL",17)~ THEN BEGIN 103 // from:
  SAY #41468 /* ~<CHARNAME>, we have a disaster on our hands! I... I don't know if it's a curse or just bad luck! Ohh, barely more than a week to opening and THIS happens!~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",18)
StartCutSceneMode()
StartCutScene("Cut31f")~ EXIT
END

IF ~~ THEN BEGIN 104 // from:
  SAY #41470 /* ~The... the musician we hired to perform the score... he has disappeared! I heard rumors of him having debt problems, but regardless, he is gone!~ */
  IF ~~ THEN GOTO 105
END

IF ~~ THEN BEGIN 105 // from: 104.0
  SAY #41471 /* ~And it gets worse! Not only is it too late to replace him, but he vanished with the original score! I... I have no copy and don't know where to get one!~ */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 106 // from: 105.0
  SAY #41472 /* ~No music! And no score to follow even if we did have music! Oooh, this is a disaster! A disaster!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 27
END

IF ~~ THEN BEGIN 107 // from:
  SAY #41474 /* ~No, I told you that we can't ask the <PRO_LADYLORD> patron to spend more! We can't, especially when the play is... is going nowhere!~ */
  IF ~~ THEN EXTERN ~BDACT06~ 6
END

IF ~~ THEN BEGIN 108 // from:
  SAY #41479 /* ~No, no... ignore that, <CHARNAME>, it is too much to ask, too—~ */
  IF ~~ THEN EXTERN ~BDACT06~ 7
END

IF ~~ THEN BEGIN 109 // from:
  SAY #41481 /* ~Don't... er... what did you say, Marcus?~ */
  IF ~~ THEN EXTERN ~BDACT06~ 8
END

IF ~~ THEN BEGIN 110 // from:
  SAY #41485 /* ~That's... an option and wonderful news, but... <CHARNAME>, you are skilled in bardic arts! Perhaps you could write the score... from memory? What do you think?~ */
  IF ~PartyGoldGT(499)~ THEN REPLY #41486 /* ~I say let us hire this Balmitance fellow... Not only does he know the score, he is a fine musician, yes?~ */ DO ~IncrementGlobal("playquality","GLOBAL",3)
AddexperienceParty(15500)
TakePartyGold(500)
DestroyGold(500)~ GOTO 111
  IF ~~ THEN REPLY #41487 /* ~I don't know if I trust my memory... If Marcus is willing to play, let him write the score.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-2)~ EXTERN ~BDACT06~ 11
  IF ~CheckStatLT(Player1,14,INT)~ THEN REPLY #41488 /* ~If Marcus is willing to play, I am happy to test my intellect and rewrite the score.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-2)~ GOTO 113
  IF ~CheckStatGT(Player1,13,INT)
CheckStatLT(Player1,16,INT)~ THEN REPLY #41489 /* ~If Marcus is willing to play, I am happy to test my intellect and rewrite the score.~ */ DO ~IncrementGlobal("playquality","GLOBAL",-1)~ GOTO 113
  IF ~CheckStatGT(Player1,15,INT)
CheckStatLT(Player1,18,INT)~ THEN REPLY #41490 /* ~If Marcus is willing to play, I am happy to test my intellect and rewrite the score.~ */ DO ~AddexperienceParty(6750)~ GOTO 114
  IF ~CheckStatGT(Player1,17,INT)
CheckStatLT(Player1,19,INT)~ THEN REPLY #41491 /* ~If Marcus is willing to play, I am happy to test my intellect and rewrite the score.~ */ DO ~IncrementGlobal("playquality","GLOBAL",1)
AddexperienceParty(11500)~ GOTO 115
  IF ~CheckStatGT(Player1,18,INT)~ THEN REPLY #41492 /* ~If Marcus is willing to play, I am happy to test my intellect and rewrite the score.~ */ DO ~IncrementGlobal("playquality","GLOBAL",2)
AddexperienceParty(15500)~ GOTO 115
END

IF ~~ THEN BEGIN 111 // from: 110.0
  SAY #41498 /* ~You would hire the harpist Balmitance? That is wonderful news! You are almost too gracious, <CHARNAME>... Balmitance will have the audience enthralled!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 32
END

IF ~~ THEN BEGIN 112 // from:
  SAY #41503 /* ~Well... at least the problem has been solved. We'll have to see exactly what Marcus comes up with, though. Off you two go, then. Crisis over.~ */
  IF ~~ THEN DO ~SetGlobal("ReturnToPositions","AR0523",1)
SetGlobalTimer("MeetHiggin6","GLOBAL",THREE_DAYS)
SetGlobal("BardPlot1","GLOBAL",19)
SetGlobal("BardPlotOn","GLOBAL",0)~ EXIT
END

IF ~~ THEN BEGIN 113 // from: 110.2 110.3
  SAY #41505 /* ~Excellent! Excellent! Marcus, get your harp! Zaren, get <CHARNAME> some proper parchment! Oh, this is almost too much to hope for!~ */
  IF ~~ THEN DO ~SetGlobal("ZarenTalk1","AR0523",1)
StartCutSceneMode()
StartCutScene("Cut31h")~ EXIT
END

IF ~~ THEN BEGIN 114 // from: 110.4
  SAY #41506 /* ~Excellent! Excellent! Marcus, get your harp! Zaren, get <CHARNAME> some proper parchment! Oh, this is almost too much to hope for!~ */
  IF ~~ THEN DO ~SetGlobal("ZarenTalk1","AR0523",2)
StartCutSceneMode()
StartCutScene("Cut31h")~ EXIT
END

IF ~~ THEN BEGIN 115 // from: 110.5 110.6
  SAY #41507 /* ~Excellent! Excellent! Marcus, get your harp! Zaren, get <CHARNAME> some proper parchment! Oh, this is almost too much to hope for!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31h")
SetGlobal("ZarenTalk1","AR0523",3)~ EXIT
END

IF ~~ THEN BEGIN 116 // from:
  SAY #41510 /* ~And we're using it! Take the pages, Marcus, and don't lose them or your life is forfeit! *sigh* Thank you, <CHARNAME>... you are a lifesaver, truly.~ */
  IF ~~ THEN DO ~SetGlobal("ReturnToPositions","AR0523",1)
SetGlobalTimer("MeetHiggin6","GLOBAL",THREE_DAYS)
SetGlobal("BardPlot1","GLOBAL",19)
SetGlobal("BardPlotOn","GLOBAL",0)~ EXIT
END

IF WEIGHT #24 ~Global("BardPlot1","GLOBAL",40)~ THEN BEGIN 117 // from:
  SAY #41591 /* ~Ah! <CHARNAME>! This is unbelievable! There are... a group of Turmish fanatics in the playhouse! They have taken it over!~ */
  IF ~~ THEN DO ~TriggerActivation("TRAN0523",TRUE)~ GOTO 118
END

IF ~~ THEN BEGIN 118 // from: 117.0
  SAY #41592 /* ~They charged in and scared the cast to death yelling nonsense about not permitting the play! They said they would sooner burn the playhouse than allow the show!~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 119 // from: 118.0
  SAY #41593 /* ~And the dress rehearsal is supposed to be tomorrow! Gah! <CHARNAME>, you've got to do something! Stop them, please!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #25 ~Global("BardPlot1","GLOBAL",41)~ THEN BEGIN 120 // from:
  SAY #41596 /* ~Most excellent, <CHARNAME>, I knew you would get rid of those... those barbarian pests! *sigh* It will take at least a day to clean up, though.~ */
  IF ~~ THEN GOTO 121
END

IF ~~ THEN BEGIN 121 // from: 120.0
  SAY #41597 /* ~We will still have dress rehearsal tomorrow. We will need you, as our patron, to see the trial before we open, so come anytime tomorrow and we will be ready.~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",42)
SetGlobalTimer("MeetHiggin7","GLOBAL",ONE_DAY)
AddexperienceParty(15500)
MoveToPoint([684.721])~ EXIT
END

IF WEIGHT #26 ~Global("BardPlot1","GLOBAL",45)~ THEN BEGIN 122 // from:
  SAY #41610 /* ~Ah! It is the <PRO_LADYLORD> patron! Come, everyone, places! Time for the dress rehearsal!~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",46)
StartCutSceneMode()
StartCutScene("Cut31k")~ EXIT
END

IF ~~ THEN BEGIN 123 // from:
  SAY #41649 /* ~Well now! Was that not something, then? I think it should be a marvelous show, with the audience all about!~ */
  IF ~~ THEN GOTO 126
END

IF ~~ THEN BEGIN 124 // from:
  SAY #41650 /* ~Well, well... not too bad, really. A few bumps, but hopefully we can iron them out before the play goes on.~ */
  IF ~~ THEN GOTO 126
END

IF ~~ THEN BEGIN 125 // from:
  SAY #41651 /* ~Hmph. Not... not the best play I've ever seen. I tried my best, <CHARNAME>. *sigh* Well... we'll see how she plays in front of an audience, at least.~ */
  IF ~~ THEN GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 123.0 124.0 125.0
  SAY #41652 /* ~We have barely over a week before the show opens. Announcements are sent, and street urchin criers are shouting the fact that the Turmish play is set to begin.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31o")~ EXIT
END

IF ~~ THEN BEGIN 127 // from:
  SAY #41656 /* ~If there be a truth said, then Zaren has said it! On that note, I want all of you practicing your lines... our opening night must be our best performance!~ */
  IF ~~ THEN GOTO 128
END

IF ~~ THEN BEGIN 128 // from: 127.0
  SAY #41657 /* ~As for you, my <PRO_LADYLORD> patron, I will send Meck to tell you when opening night will occur. It should be no more than a week... perhaps a bit more.~ */
  IF ~~ THEN GOTO 129
END

IF ~~ THEN BEGIN 129 // from: 128.0
  SAY #41658 /* ~If you would like to come to the opening performance, I'm sure all of us would like to see you there. At any rate, there is much to do, so I will speak to you then...~ */
  IF ~~ THEN DO ~SetGlobal("ReturnToPositions","AR0523",1)
SetGlobalTimer("MeetHiggin8","GLOBAL",THREE_DAYS)
SetGlobal("BardPlot1","GLOBAL",50)
SetGlobal("BardPlotOn","GLOBAL",0)~ UNSOLVED_JOURNAL #5776 /* ~Running the Five Flagons playhouse

Well, the dress rehearsal is done. Higgold tells me that the opening night's performance will be within a week... perhaps a bit more. Either way, Meck will be sent to tell me when it will be exactly, in case I want to attend. All the information has gone out about Athkatla, and Higgold expects this to be a big event. Hopefully, there aren't any *more* problems...~ */ EXIT
END

IF WEIGHT #27 ~Global("BardPlot1","GLOBAL",51)~ THEN BEGIN 130 // from:
  SAY #41667 /* ~Ooooh... my <PRO_LADYLORD> patron... <CHARNAME>... We have a real problem. A very large problem. A gigantic problem!~ */
  IF ~~ THEN DO ~TriggerActivation("TRAN0523",TRUE)~ GOTO 131
END

IF ~~ THEN BEGIN 131 // from: 130.0
  SAY #41668 /* ~One of... one of the council members is here... or, at least, I believe he is one! On opening night! This... this could make or break the playhouse!~ */
  IF ~~ THEN GOTO 132
END

IF ~~ THEN BEGIN 132 // from: 131.0
  SAY #41669 /* ~And Zaren... Zaren is ill! Deathly ill! He cannot even move from his bed!~ */
  IF ~~ THEN GOTO 133
END

IF ~~ THEN BEGIN 133 // from: 132.0
  SAY #41670 /* ~<CHARNAME>, we have no Velden!~ */
  IF ~Gender(PLAYER1,MALE)~ THEN GOTO 134
  IF ~Gender(PLAYER1,FEMALE)~ THEN GOTO 171
END

IF ~~ THEN BEGIN 134 // from: 133.0
  SAY #41671 /* ~I... I see only one chance, <CHARNAME>... you must play Velden. You are a bard, naturally gifted... and you are the only one who looks the part!~ */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 135 // from: 134.0 172.0
  SAY #41672 /* ~Please, <CHARNAME>, I'm begging you! This could be the biggest chance for all of us! And... and we mustn't upset the council member! PLEASE, you must do it!~ */
  IF ~~ THEN REPLY #41673 /* ~Very well. I will do my best, Higgold.~ */ GOTO 136
  IF ~~ THEN REPLY #41674 /* ~No! Never! I barely know the part! We will either have to get someone else to play Velden or cancel the opening night.~ */ GOTO 137
END

IF ~~ THEN BEGIN 136 // from: 135.0 137.0
  SAY #41675 /* ~Oh, thank Milil! Quickly, now! They are almost ready to begin!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31q")~ EXIT
END

IF ~~ THEN BEGIN 137 // from: 135.1
  SAY #41676 /* ~No, you can't! Marcus... Marcus could never do it! And who would be Whitten?! Ketrick has too many other parts! We CAN'T cancel with a council member here!~ */
  IF ~~ THEN REPLY #41677 /* ~Fine. I will do my best, then.~ */ GOTO 136
  IF ~~ THEN REPLY #41678 /* ~Forget it, then. We will have to cancel opening night.~ */ GOTO 138
END

IF ~~ THEN BEGIN 138 // from: 137.1
  SAY #41679 /* ~I... I... very well, <CHARNAME>. It is your playhouse, after all.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31p")~ EXIT
END

IF WEIGHT #28 ~Global("BardPlot1","GLOBAL",54)~ THEN BEGIN 139 // from:
  SAY #42030 /* ~Bravo! *clap* *clap* Bravo!~ [BDHIGG14] */
  IF ~GlobalLT("playquality","GLOBAL",1)~ THEN EXTERN ~BDAUD01~ 0
  IF ~GlobalGT("playquality","GLOBAL",0)
GlobalLT("playquality","GLOBAL",10)~ THEN EXTERN ~BDAUD01~ 1
  IF ~GlobalGT("playquality","GLOBAL",9)~ THEN EXTERN ~BDAUD01~ 2
END

IF WEIGHT #31 /* Triggers after states #: 166 163 even though they appear after this state */
~  !Global("BardPlotOn","GLOBAL",6)
GlobalLT("PlayQuality","GLOBAL",1)
!Global("BardPlotOn","GLOBAL",5)~ THEN BEGIN 140 // from:
  SAY #42051 /* ~Well. The play was a flop... we had our chance and it didn't please Lord Tanislove or the audience. *sigh* I suppose we needn't bother continuing the show.~ */
  IF ~~ THEN DO ~EraseJournalEntry(10124)
EraseJournalEntry(46852)
EraseJournalEntry(46853)
EraseJournalEntry(46854)
EraseJournalEntry(46855)
EraseJournalEntry(46856)
EraseJournalEntry(46857)
EraseJournalEntry(10004)
EraseJournalEntry(7040)
EraseJournalEntry(16329)
EraseJournalEntry(16572)
EraseJournalEntry(16571)
EraseJournalEntry(16573)
EraseJournalEntry(5776)
EraseJournalEntry(16570)
EraseJournalEntry(5775)~ SOLVED_JOURNAL #5824 /* ~Running the Five Flagons playhouse

Even though I did my best in playing the lead role (at the last minute, I might add), the play overall was a flop. With Lord Tanislove disapproving, there's no way that the play can continue with any hope of success. Disappointed, most of the cast has signed on with other troupes that are leaving town. Higgold gave me some money from Samuel Thunderburp, who is turning the playhouse back into a cellar, and then he left as well.

Ah well, it was worth a shot, I suppose.~ */ EXTERN ~BDACT01~ 5
END

IF ~~ THEN BEGIN 141 // from:
  SAY #42052 /* ~At least we can commend our <PRO_LADYLORD> patron for a fine performance as Velden... it is just too bad that the rest of us weren't up to <PRO_HISHER> level.~ */
  IF ~~ THEN EXTERN ~BDACT05~ 51
END

IF ~~ THEN BEGIN 142 // from:
  SAY #42053 /* ~We can thank our <PRO_LADYLORD> patron for <PRO_HISHER> valiant attempt at filling in for Velden... but I suppose this curse was simply too much for us.~ */
  IF ~~ THEN EXTERN ~BDACT05~ 51
END

IF ~~ THEN BEGIN 143 // from:
  SAY #42057 /* ~At any rate, <CHARNAME>, the play isn't going to continue. I tried my best... and I am sorry to say I failed you.~ */
  IF ~~ THEN GOTO 144
END

IF ~~ THEN BEGIN 144 // from: 143.0 165.0
  SAY #42058 /* ~Some of us have accepted positions with a troupe traveling through town... I understand that they're going on to Riatavin. Others... are just moving on.~ */
  IF ~~ THEN DO ~EraseJournalEntry(10124)
EraseJournalEntry(46852)
EraseJournalEntry(46853)
EraseJournalEntry(46854)
EraseJournalEntry(46855)
EraseJournalEntry(46856)
EraseJournalEntry(46857)
EraseJournalEntry(10004)
EraseJournalEntry(7040)
EraseJournalEntry(16329)
EraseJournalEntry(16572)
EraseJournalEntry(16571)
EraseJournalEntry(16573)
EraseJournalEntry(5776)
EraseJournalEntry(16570)
EraseJournalEntry(5775)~ GOTO 145
END

IF ~~ THEN BEGIN 145 // from: 144.0
  SAY #42059 /* ~And... Goodman Thunderburp asked me to give you something. He said there is no point in having an empty playhouse... so he plans to turn it back into a cellar.~ */
  IF ~~ THEN GOTO 146
END

IF ~~ THEN BEGIN 146 // from: 145.0
  SAY #42060 /* ~To make up for the inconvenience, he asked me to give you this... 5,000 crowns. To buy out the playhouse.~ */
  IF ~~ THEN GOTO 147
END

IF ~~ THEN BEGIN 147 // from: 146.0
  SAY #42061 /* ~But now it's time to leave. Good luck, everyone, and fare well in your future roles. And... good luck, <CHARNAME>. I hope you find what you're looking for.~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",61)
SetGlobal("ReturnToPositions","AR0523",5)
SetGlobal("BardPlotOn","GLOBAL",6)
GiveGoldForce(5000)
TakePartyItem("misc8f")~ EXIT
END

IF WEIGHT #32 /* Triggers after states #: 166 163 even though they appear after this state */
~  !Global("BardPlotOn","GLOBAL",6)
GlobalLT("PlayQuality","GLOBAL",10)
GlobalGT("PlayQuality","GLOBAL",0)
!Global("BardPlotOn","GLOBAL",5)~ THEN BEGIN 148 // from:
  SAY #42062 /* ~Well... I'm glad Lord Tanislove at least enjoyed the play, and that it went over fairly well. Considering what we went through, it's a bloody miracle.~ */
  IF ~~ THEN DO ~EraseJournalEntry(10124)
EraseJournalEntry(46852)
EraseJournalEntry(46853)
EraseJournalEntry(46854)
EraseJournalEntry(46855)
EraseJournalEntry(46856)
EraseJournalEntry(46857)
EraseJournalEntry(10004)
EraseJournalEntry(7040)
EraseJournalEntry(16329)
EraseJournalEntry(16572)
EraseJournalEntry(16571)
EraseJournalEntry(16573)
EraseJournalEntry(5776)
EraseJournalEntry(16570)
EraseJournalEntry(5775)~ SOLVED_JOURNAL #7747 /* ~Running the Five Flagons playhouse

The play went well! Not without a hitch, perhaps, but then I was given little notice to suddenly play the lead before the most important audience the production was to face. I am surprised I remembered my lines at all. Still, the troupe did well enough that the play will be able to continue and remain established within Athkatla.~ */ EXTERN ~BDACT06~ 34
END

IF ~~ THEN BEGIN 149 // from:
  SAY #42066 /* ~We can congratulate our <PRO_LADYLORD> patron for such a good job on short notice! Zaren would have loved to be on stage, but <CHARNAME> did fine.~ */
  IF ~~ THEN EXTERN ~BDACT05~ 52
END

IF ~~ THEN BEGIN 150 // from:
  SAY #42067 /* ~We must thank our <PRO_LADYLORD> patron especially for filling in for Zaren as well on such short notice. I shudder to think what might have happened otherwise.~ */
  IF ~~ THEN EXTERN ~BDACT05~ 52
END

IF ~~ THEN BEGIN 151 // from:
  SAY #42069 /* ~Aye, good job, everyone... just remember that this is only the first performance... We have plenty more to come, and I want to see this play improve each time.~ */
  IF ~~ THEN GOTO 152
END

IF ~~ THEN BEGIN 152 // from: 151.0
  SAY #42070 /* ~Er, there is one more thing, <CHARNAME>. I've noticed you are a traveler, an adventurer. I was wondering if the life of a patron was really what you wished...~ */
  IF ~~ THEN GOTO 153
END

IF ~~ THEN BEGIN 153 // from: 152.0
  SAY #42071 /* ~I say this because I've grown rather fond of this playhouse and would like to make you an offer for it. 10,000 crowns, to be exact.~ */
  IF ~~ THEN GOTO 154
END

IF ~~ THEN BEGIN 154 // from: 153.0
  SAY #42072 /* ~If you don't wish that, it's perfectly all right. I can continue to run the playhouse for you and turn over the weekly profits. What do you think, <CHARNAME>?~ */
  IF ~~ THEN REPLY #42073 /* ~I don't need the headaches, Higgold. If you want to own the playhouse, I'd be pleased to sell it to you.~ */ DO ~SetGlobal("BardPlot1","GLOBAL",20)
SetGlobal("BardPlotOn","GLOBAL",6)
GiveGoldForce(10000)
TakePartyItem("misc8f")
DestroyItem("misc8f")~ SOLVED_JOURNAL #15706 /* ~Running the Five Flagons playhouse

As well as the play has done, however, I am not one to continue running it. The life of an adventurer means I never know where I will turn up next... or if I will even be alive. So I sold the playhouse to Higgold for 10,000 gp... he will do far better with the place than I could.~ */ GOTO 155
  IF ~~ THEN REPLY #42074 /* ~I'd prefer to remain the owner of the playhouse, Higgold. I'm rather fond of it myself.~ */ DO ~SetGlobal("BardPlotOn","GLOBAL",5)
~ SOLVED_JOURNAL #16316 /* ~Running the Five Flagons playhouse

Higgold offered to buy the playhouse from me, but I'd prefer to remain in charge for now. You never know when having such a place would come in handy... and it may serve as a creative outlet in the future. Who knows, though, where my future will take me? I expect that the theater will draw a regular income, which I should come back to the playhouse from time to time to collect. No doubt Higgold will store it somewhere inside for me.~ */ GOTO 157
END

IF ~~ THEN BEGIN 155 // from: 154.0
  SAY #42079 /* ~I am most thankful, <CHARNAME>! I... I did not suspect that I would own a playhouse of this potential not three months ago...~ */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 156 // from: 155.0 157.0
  SAY #42083 /* ~All right, everyone... time to get back to work! We've got performances to prepare for!~ */
  IF ~~ THEN DO ~SetGlobal("ReturnToPositions","AR0523",1)
~ EXIT
END

IF ~~ THEN BEGIN 157 // from: 154.1
  SAY #42084 /* ~I understand perfectly, <CHARNAME>. Perhaps it will be worth more to you in the long run at any rate, yes?~ */
  IF ~~ THEN GOTO 156
END

IF WEIGHT #33 /* Triggers after states #: 166 163 even though they appear after this state */
~  !Global("BardPlotOn","GLOBAL",6)
GlobalGT("PlayQuality","GLOBAL",9)
!Global("BardPlotOn","GLOBAL",5)~ THEN BEGIN 158 // from:
  SAY #42085 /* ~A wonderful evening! Excellent performances! And to think, this will be the official playhouse of the city for the next year! The crowds will be enormous!~ */
  IF ~~ THEN DO ~EraseJournalEntry(10124)
EraseJournalEntry(46852)
EraseJournalEntry(46853)
EraseJournalEntry(46854)
EraseJournalEntry(46855)
EraseJournalEntry(46856)
EraseJournalEntry(46857)
EraseJournalEntry(10004)
EraseJournalEntry(7040)
EraseJournalEntry(16329)
EraseJournalEntry(16572)
EraseJournalEntry(16571)
EraseJournalEntry(16573)
EraseJournalEntry(5776)
EraseJournalEntry(16570)
EraseJournalEntry(5775)~ SOLVED_JOURNAL #10005 /* ~Running the Five Flagons playhouse

The play was an absolute success! I did well enough, considering I had little notice to play the lead, and the rest of the troupe lived up to their promise and made the whole thing a smash! Curse be damned, the play will continue on to make this playhouse well-established in Athkatla. There is a bright future ahead for it!~ */ GOTO 159
END

IF ~~ THEN BEGIN 159 // from: 158.0
  SAY #42086 /* ~The playhouse will be packed! We've a reputation to match now, so we'll all be busy. And of course, there's next season to start preparing for as well!~ */
  IF ~~ THEN EXTERN ~BDACT06~ 35
END

IF ~~ THEN BEGIN 160 // from:
  SAY #42091 /* ~And we have, in large part, our own <PRO_LADYLORD> patron to thank for our great success! That <PRO_HESHE> would take the role on such short notice and do so well is outstanding!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 53
END

IF ~~ THEN BEGIN 161 // from:
  SAY #42092 /* ~And we must not forget to thank our <PRO_LADYLORD> patron, who took up the role of Velden without preparation... without <PRO_HIMHER>, tonight would not have even been possible!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 53
END

IF ~~ THEN BEGIN 162 // from:
  SAY #42094 /* ~A toast to everyone for a job well done! And a toast to our patron, the patron of the official playhouse of Athkatla!~ */
  IF ~~ THEN EXTERN ~BDACT02~ 18
END

IF WEIGHT #29 ~Global("BardPlot1","GLOBAL",60)~ THEN BEGIN 163 // from:
  SAY #42097 /* ~Well. I, for one, cannot believe that we blew our biggest chance to make a name for ourselves and the playhouse. Our reputation is ruined.~ */
  IF ~~ THEN DO ~EraseJournalEntry(10124)
EraseJournalEntry(46852)
EraseJournalEntry(46853)
EraseJournalEntry(46854)
EraseJournalEntry(46855)
EraseJournalEntry(46856)
EraseJournalEntry(46857)
EraseJournalEntry(10004)
EraseJournalEntry(7040)
EraseJournalEntry(16329)
EraseJournalEntry(16572)
EraseJournalEntry(16571)
EraseJournalEntry(16573)
EraseJournalEntry(5776)
EraseJournalEntry(16570)
EraseJournalEntry(5775)~ SOLVED_JOURNAL #15747 /* ~Running the Five Flagons playhouse

Higgold was very disappointed with the fact that I wouldn't assume Zaren's role in the play. It meant that the opening night couldn't go as planned and also angered the councilor... which was embarrassing enough that the play couldn't be done at all anymore. The actors have all accepted positions with another caravan that is leaving town, and Higgold gave me some coin from Samuel Thunderburp... the halfling plans to turn the playhouse back into a cellar. Everyone left, dejected.

I suppose, overall, it is just as well.~ */ EXTERN ~BDACT01~ 7
END

IF ~~ THEN BEGIN 164 // from:
  SAY #42101 /* ~And ruined all the planning that went into this. There will be no more plays. The curse, if there was one, has overwhelmed us.~ */
  IF ~~ THEN GOTO 165
END

IF ~~ THEN BEGIN 165 // from: 164.0
  SAY #42102 /* ~And that, of course, means that there is no point in our staying. I tried my best for you, <CHARNAME>... I would have at least liked the chance to succeed.~ */
  IF ~~ THEN GOTO 144
END

IF WEIGHT #30 ~  OR(2)
Global("BardPlotOn","GLOBAL",5)
Global("BardPlotOn","GLOBAL",6)
~ THEN BEGIN 166 // from:
  SAY #43446 /* ~Good day to you, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 167 // from: 58.0
  SAY #61057 /* ~We had the chance to have a priestess "exorcise" the curse, but she's left now. Everyone's pretty jittery.~ */
  IF ~~ THEN DO ~SetGlobal("Plot4Failed","AR0523",2)
SetGlobal("BardPlotOn","GLOBAL",0)
SetGlobal("BardPlot1","GLOBAL",16)~ EXIT
END

IF ~~ THEN BEGIN 168 // from: 60.0
  SAY #61058 /* ~I didn't know what to do, so I told everyone to keep it to themselves. No one is pleased... *sigh* Too bad you weren't here.~ */
  IF ~~ THEN DO ~SetGlobal("Plot3Failed","AR0523",2)
SetGlobal("BardPlotOn","GLOBAL",0)
SetGlobal("BardPlot1","GLOBAL",12)~ EXIT
END

IF ~~ THEN BEGIN 169 // from: 62.0
  SAY #61075 /* ~I, uh, had to get Marcus to write a new score, and he'll be playing the music. He's not baaad... It's the best I could come up with without your help.~ */
  IF ~~ THEN DO ~SetGlobal("Plot5Failed","AR0523",2)
SetGlobal("BardPlotOn","GLOBAL",0)
SetGlobal("BardPlot1","GLOBAL",19)~ EXIT
END

IF ~~ THEN BEGIN 170 // from: 64.0
  SAY #61076 /* ~If you had been here, you could have taken care of them, <CHARNAME>... Now we're down plenty of props. *sigh*~ */
  IF ~~ THEN DO ~SetGlobal("Plot6Failed","AR0523",2)
SetGlobal("BardPlotOn","GLOBAL",0)
SetGlobal("BardPlot1","GLOBAL",42)
SetGlobalTimer("MeetHiggin7","GLOBAL",ONE_DAY)~ EXIT
END

IF ~~ THEN BEGIN 171 // from: 133.1
  SAY #61077 /* ~I see only one chance... it's too late for anything else... <CHARNAME>... you must play Velden. You are a bard, naturally gifted... you observed our rehearsals.~ */
  IF ~~ THEN GOTO 172
END

IF ~~ THEN BEGIN 172 // from: 171.0
  SAY #61078 /* ~I know you are female, but with the proper make-up, I'm sure you will look the part. It is all about poise and delivery, after all.~ */
  IF ~~ THEN GOTO 135
END
