// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRCOR03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRCOR03~

IF ~!Global("SanikPlot","GLOBAL",1)
!Global("SanikPlot","GLOBAL",2)
Gender(LastTalkedToBy,FEMALE)
RandomNum(3,1)
!Dead("pirmur01")~ THEN BEGIN 0 // from:
  SAY #53835 /* ~ 'Allo, darling. Sure you wouldn't fancy joinin' me in me chambers for a bit of fun an' all that? The ladies say I've hands that will melt away yer worries!~ */
  IF ~~ THEN EXIT
END

IF ~!Global("SanikPlot","GLOBAL",1)
!Global("SanikPlot","GLOBAL",2)
Gender(LastTalkedToBy,FEMALE)
RandomNum(3,2)
!Dead("pirmur01")~ THEN BEGIN 1 // from:
  SAY #53838 /* ~Cor, a lass like you could use a good man to keep ye company, aye? Just a few coins an' I'm all yours!~ */
  IF ~~ THEN EXIT
END

IF ~!Global("SanikPlot","GLOBAL",1)
!Global("SanikPlot","GLOBAL",2)
Gender(LastTalkedToBy,FEMALE)
RandomNum(3,3)
!Dead("pirmur01")~ THEN BEGIN 2 // from:
  SAY #53846 /* ~Come now, me dear... ye don't want Galvena t' whip me fer not making me quota, aye? Just one night of pleasure fer ye an' I'm in the clear t' boot!~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,MALE)
RandomNum(2,1)
!Global("SanikPlot","GLOBAL",2)
!Dead("pirmur01")~ THEN BEGIN 3 // from:
  SAY #53847 /* ~Oh, move on, then. There are fellas who'd appreciate some time with ye, but I ain't one of 'em.~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,MALE)
RandomNum(2,2)
!Global("SanikPlot","GLOBAL",2)
!Dead("pirmur01")~ THEN BEGIN 4 // from:
  SAY #53850 /* ~You wouldn't happen t' know of a decent lass who's in need of a bit o' company, would ye? Send 'er to me, aye?~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,FEMALE)
Global("SanikPlot","GLOBAL",1)
Global("MedallionSearch","AR1600",0)
!Dead("pirmur01")~ THEN BEGIN 5 // from:
  SAY #53856 /* ~A fine day to ye, pretty lady. Would ye care for a decent night o' pleasure in me arms? 'Tis only a meager cost, for so much, aye?~ */
  IF ~~ THEN REPLY #53857 /* ~Actually, I'm looking for a girl named Claire. Perhaps you know her?~ */ GOTO 6
  IF ~~ THEN REPLY #53858 /* ~I might be up for that. What do you have in mind?~ */ GOTO 7
  IF ~~ THEN REPLY #53859 /* ~I'd prefer to know how to get into your guild house. I have business to discuss with Lady Galvena.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.1 8.1 17.1 19.1 25.2 26.2 28.3
  SAY #53860 /* ~Aye, I know who ye're talking about, miss. But I'm not one to go on gabbin' about things I shouldn't. Miss Galvena wouldn't permit it.~ */
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)~ THEN REPLY #53861 /* ~Lady Galvena is nowhere about to hear you, and I'll not be the one to tell her.~ */ GOTO 9
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)~ THEN REPLY #53862 /* ~Lady Galvena won't know you said anything... you can trust me, friend.~ */ GOTO 10
  IF ~~ THEN REPLY #53863 /* ~All right, then. You mentioned something about a good time... what did you have in mind?~ */ GOTO 7
  IF ~~ THEN REPLY #53864 /* ~Then tell me how to get inside your guild house. There are things I would like to discuss with Lady Galvena.~ */ GOTO 8
  IF ~~ THEN REPLY #53865 /* ~Perhaps some gold might make you more willing to talk?~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.2
  SAY #53866 /* ~I could take ye up to me own chambers in the guild house, miss, and show ye the skills that makes me in such demand. Fer just a small fee, mind ye.~ */
  IF ~~ THEN REPLY #53867 /* ~What kind of "small fee" are we talking about?~ */ GOTO 15
  IF ~~ THEN REPLY #53868 /* ~Perhaps you could tell me about someone named Claire instead. Maybe you know her?~ */ GOTO 6
  IF ~~ THEN REPLY #53869 /* ~Is there some way I could get into the guild house on my own? I have business to discuss with Lady Galvena.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 5.2 6.3 7.2 18.3 19.0 25.3 26.3
  SAY #53870 /* ~The guild house be fer guildfolk only. Hire me, lass, and I could take ye up to me room within. Ye wouldn't be wanderin' about, but ye'd be inside.~ */
  IF ~~ THEN REPLY #53871 /* ~And how much would hiring you cost?~ */ GOTO 15
  IF ~~ THEN REPLY #53872 /* ~Actually, I'm more interested in discussing a girl named Claire. Perhaps you know her?~ */ GOTO 6
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)~ THEN REPLY #53874 /* ~Are you sure? Is there no other way in?~ */ GOTO 17
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)~ THEN REPLY #53875 /* ~Are you sure? Is there no other way in?~ */ GOTO 16
END

IF ~~ THEN BEGIN 9 // from: 6.0 6.4
  SAY #53878 /* ~Well... I suppose I could tell ye about the lass, but it means me hide an' more if this be found out. Pay me 200 gp, miss, an' it'll be worth me while.~ */
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)~ THEN REPLY #53881 /* ~200 gp?! That's an outrageous amount!~ */ GOTO 18
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)~ THEN REPLY #53898 /* ~200 gp?! That's an outrageous amount!~ */ GOTO 10
  IF ~PartyGoldGT(199)~ THEN REPLY #53883 /* ~Very well... take it and tell me what happened to Claire.~ */ DO ~TakePartyGold(200)~ GOTO 11
  IF ~~ THEN REPLY #53884 /* ~I'm afraid I don't have that much.~ */ GOTO 19
  IF ~~ THEN REPLY #53886 /* ~How about I smash your skull in if you don't tell me and be quick about it?!~ */ GOTO 20
END

IF ~~ THEN BEGIN 10 // from: 6.1 9.1
  SAY #53887 /* ~Well... ye seems like a fine sort. An' Sune knows it be an awful thing what Miss Galvena has done to the lass. Fine, I'll tell ye what happened to Claire.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 9.2 10.0 18.0
  SAY #53890 /* ~Claire's boyo was determined to take 'er away, see? He told off Miss Galvena, said he were takin' Claire to a better place and that were all there was to it.~ */
  IF ~~ THEN DO ~SetGlobal("AskedAboutClaire","LOCALS",1)~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #53892 /* ~Poor Claire believed 'im, too... believed that Miss Galvena might not do anythin' about it. Silly lass. Miss Galvena doesn't let none of us go.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #53893 /* ~Claire were waitin' outside the guild house fer her boyo, but Miss Galvena had him killed, an' she took Claire inside the guild house. Has her locked up inside.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #53894 /* ~I don't claim t' know what Miss Galvena's going to do to Claire, but 'tis a terrible thing, t' be sure. No one stands up t' Miss Galvena an' gets away with it.~ */
  IF ~~ THEN REPLY #53895 /* ~How do I get into the guild house, then? I need to speak to her.~ */ UNSOLVED_JOURNAL #23530 /* ~Getting inside the asylum

I convinced one of the courtesans to tell me what happened to Claire. It seems Lady Galvena was not very impressed with the fact that Sanik was going to leave with her, and after having Sanik killed, she had Claire locked up within the guild house.~ */ GOTO 21
  IF ~~ THEN REPLY #53896 /* ~I plan on standing up to her. I'll kill her, if I get the chance.~ */ UNSOLVED_JOURNAL #23530 /* ~Getting inside the asylum

I convinced one of the courtesans to tell me what happened to Claire. It seems Lady Galvena was not very impressed with the fact that Sanik was going to leave with her, and after having Sanik killed, she had Claire locked up within the guild house.~ */ GOTO 22
END

IF ~~ THEN BEGIN 15 // from: 7.0 8.0 17.0 28.2
  SAY #53900 /* ~Well, heh... I be a man o' no mean skill, if ye know what I mean. For 100 gp, I could show ye a pleasant time ye won't soon forget, m'lady.~ */
  IF ~PartyGoldGT(99)~ THEN REPLY #53901 /* ~Fine. Here's 100 gp. Let's go to your room in the guild house, then.~ */ DO ~TakePartyGold(100)~ GOTO 24
  IF ~CheckStatLT(LastTalkedToBy,16,CHR)~ THEN REPLY #53902 /* ~100 gp?! That's an outrageous sum!~ */ GOTO 25
  IF ~CheckStatGT(LastTalkedToBy,15,CHR)~ THEN REPLY #53903 /* ~100 gp is an awfully large sum. Is there no way to pay less?~ */ GOTO 26
  IF ~~ THEN REPLY #53904 /* ~I'm afraid I don't have that much on me.~ */ GOTO 19
  IF ~~ THEN REPLY #53905 /* ~How about instead of me crushing your skull, you just take me to your room in the guild house, all right?~ */ GOTO 27
END

IF ~~ THEN BEGIN 16 // from: 8.3 17.2
  SAY #53906 /* ~Well... I suppose there might be a way in. But Miss Galvena would have me killed if she found out. Pay me 200 gp, an' it'll be worth me while.~ */
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)~ THEN REPLY #53907 /* ~200 gp?! That's an outlandish amount!~ */ GOTO 28
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)~ THEN REPLY #53918 /* ~200 gp?! That's an outlandish amount!~ */ GOTO 29
  IF ~PartyGoldGT(199)~ THEN REPLY #53909 /* ~Here's 200 gp, then. Tell me how to get in.~ */ DO ~TakePartyGold(200)~ GOTO 21
  IF ~~ THEN REPLY #53910 /* ~I'm afraid I don't have that much.~ */ GOTO 19
  IF ~~ THEN REPLY #53911 /* ~Tell me how to get inside, or you're going to regret it.~ */ GOTO 20
END

IF ~~ THEN BEGIN 17 // from: 8.2
  SAY #53912 /* ~O' course not! Ye comes in as a customer, or ye don't comes in at all. Miss Galvena watches us like a hawk... I'm not sticking me neck out fer nothing.~ */
  IF ~~ THEN REPLY #53913 /* ~Fine, then. How much does it cost for me to be a customer?~ */ GOTO 15
  IF ~~ THEN REPLY #53914 /* ~How about we talk about something else, then? Do you know someone named Claire?~ */ GOTO 6
  IF ~~ THEN REPLY #53915 /* ~I really need to get inside. Would some gold change your mind?~ */ GOTO 16
  IF ~~ THEN REPLY #53916 /* ~Tell me how to get inside, or you're going to regret it.~ */ GOTO 20
  IF ~~ THEN REPLY #53917 /* ~Forget it, then. Thanks for nothing.~ */ GOTO 30
END

IF ~~ THEN BEGIN 18 // from: 9.0
  SAY #53919 /* ~Hmph. I could lose me tongue fer speakin' of such things, an' ye wish to haggle about it? It be 200 gp or it be nothing, miss. Take yer pick.~ */
  IF ~PartyGoldGT(199)~ THEN REPLY #53920 /* ~Here is 200 gp, then. What happened to Claire?~ */ DO ~TakePartyGold(200)~ GOTO 11
  IF ~~ THEN REPLY #53921 /* ~I'm afraid I don't have that much.~ */ GOTO 19
  IF ~~ THEN REPLY #53922 /* ~Tell me what I want to know, or you'll have more things to worry about than just losing your tongue.~ */ GOTO 20
  IF ~~ THEN REPLY #53923 /* ~Tell me about the guild house, then. Is there a way I can get inside?~ */ GOTO 8
  IF ~~ THEN REPLY #53924 /* ~Forget it. I'll be going.~ */ GOTO 30
END

IF ~~ THEN BEGIN 19 // from: 9.3 15.3 16.3 18.1 25.1 26.1 28.1 29.1
  SAY #53925 /* ~Then we don't have any business t' discuss, miss. I can't help ye. Best ye be on yer way, for I haves a long day ahead o' me.~ */
  IF ~~ THEN REPLY #53948 /* ~All I want is to get inside the guild house. Is there no way of doing that?~ */ GOTO 8
  IF ~~ THEN REPLY #53949 /* ~How about we discuss something else, then? Do you know someone named Claire, perhaps?~ */ GOTO 6
  IF ~~ THEN REPLY #53950 /* ~Fine, then, I'll go.~ */ GOTO 30
END

IF ~~ THEN BEGIN 20 // from: 9.4 16.4 17.3 18.2 28.4
  SAY #53926 /* ~As opposed to what? As opposed to what Miss Galvena will have done t' me fer sayin' anything? Hmph. Do as ye wish, then, miss, 'cause I'll have none of it.~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,30)~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 14.0 16.2 23.1 28.0 29.0
  SAY #53930 /* ~If ye wants to be walkin' around the guild house, ye'll need a medallion. All o' Miss Galvena's courtesan masters wear them. 'Tis how the guards recognize 'em.~ */
  IF ~~ THEN REPLY #53931 /* ~Wait a minute... wouldn't they know that I didn't work for Lady Galvena anyway, medallion or no?~ */ GOTO 31
  IF ~~ THEN REPLY #53932 /* ~How would I get one of these medallions?~ */ GOTO 32
END

IF ~~ THEN BEGIN 22 // from: 14.1
  SAY #53937 /* ~Aye? I'd be willing to take a chance on that, miss. I'd give a lot t' be free o' Miss Galvena. I can maybe help ye get inside the guild house, I think.~ */
  IF ~~ THEN DO ~SetGlobal("FreeCourtesan","LOCALS",1)~ UNSOLVED_JOURNAL #15801 /* ~Getting inside the asylum

The courtesan is willing to help me get inside if I promise to kill Lady Galvena and free all of the courtesans that the woman holds here against their will.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #53938 /* ~I can get ye into me room. But once ye leaves, ye'll be dealin' with the guards. If ye want to move about secret-like, I can help with that as well. Yer choice.~ */
  IF ~~ THEN REPLY #53939 /* ~I don't care about being seen. I just need to get inside.~ */ UNSOLVED_JOURNAL #10670 /* ~Getting inside the asylum

The courtesan offered to get me inside by pretending I was a customer... but cannot help me deal with the guards within. That part will be up to me.~ */ GOTO 24
  IF ~~ THEN REPLY #53940 /* ~Tell me how to go about the guild house secretly, then.~ */ UNSOLVED_JOURNAL #10670 /* ~Getting inside the asylum

The courtesan offered to get me inside by pretending I was a customer... but cannot help me deal with the guards within. That part will be up to me.~ */ GOTO 21
END

IF ~~ THEN BEGIN 24 // from: 15.0 23.0 25.0 26.0 36.1 41.0 42.0
  SAY #53941 /* ~Right-o. Follow me, then, me dear. It isn't far from here... your friends can come too, if they like to watch.~ */
  IF ~~ THEN DO ~SetGlobal("SanikPlot","GLOBAL",2)
SetGlobal("InsideGuild","LOCALS",1)
StartCutSceneMode()
StartCutScene("cut46a")~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 15.1
  SAY #53942 /* ~Well, that's the charge, luv. I charge ye much less an' Miss Galvena would take it all, an' then where would I be?~ */
  IF ~PartyGoldGT(99)~ THEN REPLY #53943 /* ~Fine. 100 gp it is. Let's go to your room in the guild house.~ */ DO ~TakePartyGold(100)~ GOTO 24
  IF ~~ THEN REPLY #53944 /* ~I'm afraid I don't have that much.~ */ GOTO 19
  IF ~~ THEN REPLY #53945 /* ~Let's talk about something else, then. Do you know someone named Claire?~ */ GOTO 6
  IF ~~ THEN REPLY #53946 /* ~All I really want is to get inside the guild house. Is there no way to do that?~ */ GOTO 8
  IF ~~ THEN REPLY #53947 /* ~Forget it, then.~ */ GOTO 30
END

IF ~~ THEN BEGIN 26 // from: 15.2
  SAY #53951 /* ~Aye, maybe, fer a pretty face like yers. 50 gp, then... but I can go no lower. I haves t' pay Miss Galvena, ye know.~ */
  IF ~PartyGoldGT(49)~ THEN REPLY #53952 /* ~Very well. 50 gp it is. Let's go to your room in the guild house.~ */ DO ~TakePartyGold(50)~ GOTO 24
  IF ~~ THEN REPLY #53954 /* ~I'm afraid I don't have that much.~ */ GOTO 19
  IF ~~ THEN REPLY #53955 /* ~Let's talk about something else, then. Do you know someone named Claire?~ */ GOTO 6
  IF ~~ THEN REPLY #53956 /* ~All I really want is to get inside the guild house. Is there no way to do that?~ */ GOTO 8
  IF ~~ THEN REPLY #53957 /* ~Forget it, then.~ */ GOTO 30
END

IF ~~ THEN BEGIN 27 // from: 15.4
  SAY #53958 /* ~Hmph. I don't go fer any o' that rough trade, miss. Best take that kind o' talk elsewhere lest ye run headfirst into Miss Galvena's men. Now bugger off.~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,45)~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 16.0
  SAY #53959 /* ~Ye thinks I wish to part with me tongue? I've no wish to anger Miss Galvena, miss... ye wants me t' say anything, it's 200 gp and that be all there is to it.~ */
  IF ~PartyGoldGT(199)~ THEN REPLY #53960 /* ~Fine. Here's 200 gp. Tell me how to get in.~ */ DO ~TakePartyGold(200)~ GOTO 21
  IF ~~ THEN REPLY #53961 /* ~I'm afraid I don't have that much.~ */ GOTO 19
  IF ~~ THEN REPLY #53962 /* ~Maybe I could go in with you... how much do you charge?~ */ GOTO 15
  IF ~~ THEN REPLY #53963 /* ~Let's talk about something else, then. Do you know someone named Claire?~ */ GOTO 6
  IF ~~ THEN REPLY #53964 /* ~Tell me what I want to know, or you'll lose more than your tongue.~ */ GOTO 20
END

IF ~~ THEN BEGIN 29 // from: 16.1
  SAY #53965 /* ~Ahhh, all I be worried about, really, is Miss Galvena findin' out, miss. Does ye promise not to tell anyone I said anythin'?~ */
  IF ~~ THEN REPLY #53966 /* ~I promise.~ */ GOTO 21
  IF ~~ THEN REPLY #53967 /* ~I'm not promising anything.~ */ GOTO 19
END

IF ~~ THEN BEGIN 30 // from: 17.4 18.4 19.2 25.4 26.4
  SAY #53968 /* ~On yer way, then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 21.0
  SAY #53969 /* ~Oh, Miss Galvena be hirin' new masters all the time. Ye could bluff yer way past the guards if ye had a medallion on ye. ~ */
  IF ~~ THEN REPLY #53970 /* ~So how do I get one of these medallions, then?~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 21.1 31.0
  SAY #53971 /* ~Aye now, that's tough. All o' the courtesan masters have one, but they mostly stays in the guild house. But Chremy be out an' about. Ye could gets one from 'im.~ */
  IF ~~ THEN REPLY #53972 /* ~Who is Chremy?~ */ UNSOLVED_JOURNAL #20367 /* ~Getting inside the asylum

The courtesan told me that the best way to move about secretly or bluff my way past the guards would be to hold a medallion that the courtesan masters wear. The only one outside of the guild right now is Chremy, one of the crueler masters who is watching a girl named Ginia.~ */ GOTO 33
  IF ~Dead("pirpir05")~ THEN REPLY #53973 /* ~Ah, him... I already killed him, actually.~ */ UNSOLVED_JOURNAL #20367 /* ~Getting inside the asylum

The courtesan told me that the best way to move about secretly or bluff my way past the guards would be to hold a medallion that the courtesan masters wear. The only one outside of the guild right now is Chremy, one of the crueler masters who is watching a girl named Ginia.~ */ GOTO 34
  IF ~PartyHasItem("MISCAN")~ THEN REPLY #53974 /* ~I remember him. You mean a medallion like this?~ */ UNSOLVED_JOURNAL #20367 /* ~Getting inside the asylum

The courtesan told me that the best way to move about secretly or bluff my way past the guards would be to hold a medallion that the courtesan masters wear. The only one outside of the guild right now is Chremy, one of the crueler masters who is watching a girl named Ginia.~ */ GOTO 35
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #53983 /* ~He be one of the crueler masters, he is. I hear he's been watchin' the new lass, Ginia. Poor girl. Chremy doesn't trust her a wink, an' she's done nothin'.~ */
  IF ~Dead("pirpir05")~ THEN REPLY #53984 /* ~I remember him. I killed him already.~ */ GOTO 34
  IF ~PartyHasItem("MISCAN")~ THEN REPLY #53986 /* ~I remember him. Are you talking about this medallion?~ */ GOTO 35
  IF ~~ THEN REPLY #53988 /* ~So if I find this Chremy and take his medallion, I should be able to get inside?~ */ GOTO 38
END

IF ~~ THEN BEGIN 34 // from: 32.1 33.0
  SAY #53989 /* ~Hmph. It be no more than he deserved, really. Does ye have his medallion, then?~ */
  IF ~!PartyHasItem("MISCAN")~ THEN REPLY #53990 /* ~No, I don't. If I go and find the medallion, then, will it allow me to get inside?~ */ GOTO 38
  IF ~PartyHasItem("MISCAN")~ THEN REPLY #53991 /* ~I think so. Is this it?~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 32.2 33.1 34.1 45.0
  SAY #53992 /* ~Aye, that be it, sure enough.~ */
  IF ~Global("FreeCourtesan","LOCALS",1)~ THEN GOTO 36
  IF ~Global("FreeCourtesan","LOCALS",0)~ THEN GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #53993 /* ~Now... ye can either use that to bluff yer way past the guards, or I can take ye up to me room, pretendin' ye're a customer. That way, ye starts from within.~ */
  IF ~~ THEN REPLY #53996 /* ~I think I'll go in on my own.~ */ GOTO 44
  IF ~~ THEN REPLY #53997 /* ~All right... take me inside, then.~ */ GOTO 24
END

IF ~~ THEN BEGIN 37 // from: 35.1
  SAY #53998 /* ~All ye needs to do now is take it to the guards at the door. They should let you in, I thinks, without too much trouble.~ */
  IF ~~ THEN REPLY #54004 /* ~Fine. I'll do that... thanks.~ */ GOTO 39
  IF ~~ THEN REPLY #54005 /* ~Wait a minute... why don't you take me up to your room? That way I only have to deal with guards on the inside.~ */ GOTO 40
END

IF ~~ THEN BEGIN 38 // from: 33.2 34.0
  SAY #54001 /* ~Aye. Track 'im down. Ye may want to come back to me, an' I'll tell ye if it's the right one. Never know how much jewelry a masher like Chremy'll have, aye?~ */
  IF ~~ THEN DO ~EraseJournalEntry(96576)
AddJournalEntry(96576,QUEST_DONE)
AddJournalEntry(96586,QUEST)
SetGlobal("MedallionSearch","AR1600",1)
~ UNSOLVED_JOURNAL #10671 /* ~Getting inside the asylum

Once I find Chremy, the courtesan suggested I should return so the medallion could be verified.~ */ EXIT
END

IF ~~ THEN BEGIN 39 // from: 37.0 40.2
  SAY #54006 /* ~Right then. Remember, miss... I had nothing to do with ye.~ */
  IF ~~ THEN DO ~SetGlobal("SanikPlot","GLOBAL",2)~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 37.1 63.0
  SAY #54007 /* ~Take ye up to me room? Ahhh... I don't want to involve meself anymore than I needs to. If Miss Galvena finds out, it's me death! ~ */
  IF ~PartyGoldGT(99)~ THEN REPLY #54008 /* ~How about 100 gp? Will that change your mind?~ */ GOTO 42
  IF ~~ THEN REPLY #54009 /* ~I will deal with Lady Galvena... you won't have to worry about her anymore, if that's the only problem.~ */ GOTO 41
  IF ~~ THEN REPLY #54010 /* ~Fine, then. I'll go inside on my own.~ */ GOTO 39
  IF ~~ THEN REPLY #54011 /* ~Look, take me up there or I'll do much worse than Lady Galvena.~ */ GOTO 42
END

IF ~~ THEN BEGIN 41 // from: 40.1
  SAY #54012 /* ~Ye would do that? Ehhh... I'd be willing to risk a lot to be free of her, sure enough. Very well then, miss... I'll bring ye to me room inside.~ */
  IF ~~ THEN DO ~SetGlobal("FreeCourtesan","LOCALS",1)~ UNSOLVED_JOURNAL #15801 /* ~Getting inside the asylum

The courtesan is willing to help me get inside if I promise to kill Lady Galvena and free all of the courtesans that the woman holds here against their will.~ */ GOTO 24
END

IF ~~ THEN BEGIN 42 // from: 40.0 40.3
  SAY #54013 /* ~Look, miss... I'll take ye up, if ye wish. But only if ye uses all yer skills to deal with Miss Galvena. Permanent-like. Ye'll be doin' a lot of people a favor. ~ */
  IF ~~ THEN REPLY #54014 /* ~I can do that. Take me upstairs, and I'll deal with Lady Galvena once my business is done.~ */ DO ~SetGlobal("FreeCourtesan","LOCALS",1)~ UNSOLVED_JOURNAL #15801 /* ~Getting inside the asylum

The courtesan is willing to help me get inside if I promise to kill Lady Galvena and free all of the courtesans that the woman holds here against their will.~ */ GOTO 24
  IF ~~ THEN REPLY #54015 /* ~Forget it. I have more important things to do.~ */ UNSOLVED_JOURNAL #15801 /* ~Getting inside the asylum

The courtesan is willing to help me get inside if I promise to kill Lady Galvena and free all of the courtesans that the woman holds here against their will.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.1
  SAY #54016 /* ~Then ye be on yer own, miss. I'll involve meself no more. An' remember... I've nothing to do with ye.~ */
  IF ~~ THEN DO ~SetGlobal("SanikPlot","GLOBAL",2)~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 36.0 63.1
  SAY #54017 /* ~As ye wish, miss. Good luck to ye.~ */
  IF ~~ THEN DO ~SetGlobal("SanikPlot","GLOBAL",2)~ EXIT
END

IF ~Gender(LastTalkedToBy,FEMALE)
Global("SanikPlot","GLOBAL",1)
Global("MedallionSearch","AR1600",1)
!Dead("pirmur01")~ THEN BEGIN 45 // from:
  SAY #54019 /* ~Ah! So... does ye have the medallion, then, miss?~ */
  IF ~PartyHasItem("MISCAN")~ THEN REPLY #54020 /* ~I think so... is this it?~ */ GOTO 35
  IF ~!PartyHasItem("MISCAN")~ THEN REPLY #54022 /* ~No, not yet.~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.1
  SAY #54023 /* ~Well, then I'll just have t' wait here until ye gets it, I suppose. Don't worry, miss... I haven't much else to do, heh.~ */
  IF ~~ THEN EXIT
END

IF ~Global("SanikPlot","GLOBAL",2)
Gender(LastTalkedToBy,FEMALE)
Global("FreeCourtesan","LOCALS",1)
!Dead("pirmur01")
Global("InsideGuild","LOCALS",1)~ THEN BEGIN 47 // from:
  SAY #54024 /* ~So... I been thinking, miss... the guards won't likely let ye peep around, even with yer medallion. Miss Galvena don't let her courtesan masters do much, really.~ */
  IF ~~ THEN DO ~SetGlobal("FreeCourtesan","LOCALS",2)~ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #54027 /* ~Miss Galvena gives us a draught... a potion... that we're supposed to be usin' on customers with a, ah, weighty purse. Put 'em to sleep, ye understand?~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #54029 /* ~If ye doesn't wish to fight, ye could take the draught to the cook, perhaps. Convince 'er to put it in the food... and knock everyone out. Make it easy.~ */
  IF ~~ THEN REPLY #54031 /* ~How am I supposed to convince the cook to do this?~ */ GOTO 50
  IF ~~ THEN REPLY #54032 /* ~All right, then... give me the potion.~ */ DO ~GiveItemCreate("MISCAS",LastTalkedToBy,0,0,0)~ GOTO 51
  IF ~~ THEN REPLY #54033 /* ~No need. I intend to fight.~ */ GOTO 51
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #54034 /* ~I've no idea, miss. 'Twas just a thought. Does ye wish the draught anyway?~ */
  IF ~~ THEN REPLY #54035 /* ~Sure. I'll see what I can do.~ */ DO ~GiveItemCreate("MISCAS",LastTalkedToBy,0,0,0)~ GOTO 51
  IF ~~ THEN REPLY #54037 /* ~No, no need. I intend to fight.~ */ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 49.1 49.2 50.0 50.1
  SAY #54038 /* ~As ye wish, miss. Good luck to ye... if ye can truly free me an' the others, we'll be surely grateful to ye.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #23504 /* ~Getting inside the asylum

Once we got inside the guild house, the courtesan warned me that I still wouldn't be able to wander about too much, even with the medallion. I was offered a sleeping draught, which could put the entire household to sleep if put into the food... although the courtesan had no idea how the cook might be convinced to do so.~ */ EXIT
END

IF ~Global("SanikPlot","GLOBAL",2)
Gender(LastTalkedToBy,FEMALE)
Global("FreeCourtesan","LOCALS",2)
!Dead("pirmur01")
Global("InsideGuild","LOCALS",1)~ THEN BEGIN 52 // from:
  SAY #54040 /* ~Good luck to ye. I've got me hopes pinned on ye, miss.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("pirmur01")~ THEN BEGIN 53 // from:
  SAY #54042 /* ~Ye... ye've freed us from Miss Galvena? I barely dared t' think it possible, m'<LADYLORD>! Thank ye, truly.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~Global("SanikPlot","GLOBAL",2)
Gender(LastTalkedToBy,FEMALE)
Global("FreeCourtesan","LOCALS",0)
!Dead("pirmur01")
Global("InsideGuild","LOCALS",1)~ THEN BEGIN 54 // from:
  SAY #54047 /* ~All right, miss. We're here.~ */
  IF ~Global("AskedAboutClaire","LOCALS",0)~ THEN REPLY #54049 /* ~All right. I'm going to go and take a look around the building. Not a word out of you.~ */ DO ~SetGlobal("FreeCourtesan","GLOBAL",3)~ GOTO 57
  IF ~Global("AskedAboutClaire","LOCALS",1)~ THEN REPLY #54050 /* ~Fine. Now tell me where I can find Claire.~ */ DO ~SetGlobal("FreeCourtesan","GLOBAL",3)~ GOTO 55
  IF ~Global("AskedAboutClaire","LOCALS",0)~ THEN REPLY #54051 /* ~Fine. Now tell me where I can find Claire.~ */ DO ~SetGlobal("FreeCourtesan","GLOBAL",3)~ GOTO 58
  IF ~Global("AskedAboutClaire","LOCALS",1)~ THEN REPLY #54052 /* ~Good. Stay here. I must find Lady Galvena and, if the Lady is cooperative, Claire.~ */ DO ~SetGlobal("FreeCourtesan","GLOBAL",3)~ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.1 54.3 58.0
  SAY #54053 /* ~Claire should be in the cell at the end of the hall, miss. The guards won't let ye in there... and I have no idea where the key might be except with Miss Galvena.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #54054 /* ~If ye're plannin' on shedding blood, though, ye'll excuse me if I hide under the bed and pray ye kills Miss Galvena while ye're at it. Good luck...~ */
  IF ~~ THEN UNSOLVED_JOURNAL #16558 /* ~Getting inside the asylum

I got into the guild house by hiring a courtesan... and upon realizing that I might free Claire, the courtesan was willing enough to tell me that the girl was held at the end of the hall. The key, however, is likely on Lady Galvena's person or in her room... and the guards certainly won't let me just wander about.~ */ EXIT
END

IF ~~ THEN BEGIN 57 // from: 54.0
  SAY #54056 /* ~What?! Ye can't leave me room, miss. One step out o' the door, an' I'll call the guards on ye!~ */
  IF ~~ THEN REPLY #54057 /* ~Go ahead and call them. You'll join them if you do.~ */ GOTO 59
  IF ~~ THEN REPLY #54058 /* ~Do as you wish. I only needed to get inside.~ */ GOTO 59
  IF ~PartyGoldGT(99)~ THEN REPLY #54060 /* ~Here... how about 100 gp? Will that shut you up?~ */ DO ~TakePartyGold(100)~ GOTO 60
  IF ~~ THEN REPLY #54061 /* ~I'm only here to find and speak to Claire. It should not take long.~ */ GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 54.2 57.3
  SAY #54062 /* ~Claire? Is that what this be all about? Hmph. Well, I don't know how ye plan to pass the guards, but I've no objection to ye trying to help the poor lass.~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 59 // from: 57.0 57.1
  SAY #54063 /* ~GUARDS! GUARDS!~ */
  IF ~~ THEN DO ~SetGlobal("GalvenaHostile","GLOBAL",1)
CreateCreature("pirmur11",[200.420],6)
CreateCreature("pirmur11",[242.456],6)
EscapeArea()~ UNSOLVED_JOURNAL #6934 /* ~Getting inside the asylum

I got inside the guild house through the hiring of one of the courtesans... and at their hue and cry, the entire guild has been roused. Time to fight.~ */ EXIT
END

IF ~~ THEN BEGIN 60 // from: 57.2
  SAY #54064 /* ~Aye. For 100 gold, I'll just go and, ah, fall asleep... so t' speak. I've no idea what ye plan t' do about the guards, miss, but that's yer business. Off ye go.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #11755 /* ~Getting inside the asylum

I got inside the guild house by hiring one of the courtesans... and with another 100 gold convinced the courtesan to remain quiet while I had a look around.~ */ EXIT
END

IF ~Global("SanikPlot","GLOBAL",2)
Gender(LastTalkedToBy,FEMALE)
Global("FreeCourtesan","LOCALS",3)
!Dead("pirmur01")
Global("InsideGuild","LOCALS",1)~ THEN BEGIN 61 // from:
  SAY #54066 /* ~Away with ye. I'm hidin' here, an' I'll thank ye to leave me out o' yer business any further.~ */
  IF ~~ THEN EXIT
END

IF ~Global("SanikPlot","GLOBAL",2)
Gender(LastTalkedToBy,MALE)
Global("InsideGuild","LOCALS",1)~ THEN BEGIN 62 // from:
  SAY #54068 /* ~I should like to talk to the woman who had me bring her in, if you please.~ */
  IF ~~ THEN EXIT
END

IF ~Global("SanikPlot","GLOBAL",2)
Gender(LastTalkedToBy,FEMALE)
Global("FreeCourtesan","LOCALS",0)
!Dead("pirmur01")~ THEN BEGIN 63 // from:
  SAY #56690 /* ~I've done all that I can for you.~ */
  IF ~~ THEN REPLY #56691 /* ~I need you to take me inside.~ */ GOTO 40
  IF ~~ THEN REPLY #56692 /* ~Very well. Goodbye.~ */ GOTO 44
END
