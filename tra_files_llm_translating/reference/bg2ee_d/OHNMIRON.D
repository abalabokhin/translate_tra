// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNMIRON.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNMIRON~

IF ~  AreaCheck("oh6100")
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #88923 /* ~Who're you? Aw, it don't matter. Want some rye? 'Course ya do!~ [OH88923] */
  IF ~~ THEN REPLY #100058 /* ~I am <CHARNAME>. Who might you be?~ */ GOTO 1
  IF ~~ THEN REPLY #88924 /* ~You sell drinks?~ */ GOTO 2
  IF ~~ THEN REPLY #88925 /* ~I don't need a drink right now, but I do have some questions.~ */ GOTO 3
  IF ~~ THEN REPLY #88926 /* ~I'm very busy at the moment. Sorry.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #88927 /* ~Name's Mironda. Pleased to see yer face and make its acquaintance. I'm no good with names; if ye can remember mine, ye've already beaten me. I forgot yers by the end of the first syllable.~ [OH88927] */
  IF ~~ THEN REPLY #100059 /* ~I take it you sell drinks?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #88928 /* ~Nah, I just try and keep camp spirits up for free, no sellin'. There's nothin' to do in the woods but drink and do as the beasts do, but there ain't no beasts here, just loons, if ye catch me. So it's like my ma used to say: "Drink's my husband, drink's my lord, and drink's my tryst when I get bored."~ [OH88928] */
  IF ~~ THEN REPLY #88929 /* ~I do have some questions, if you don't mind.~ */ GOTO 4
  IF ~~ THEN REPLY #88930 /* ~I see. Well, good to meet you. I should be going.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #88931 /* ~Aye, ye're all business, I see. We need more o' that type around here, let me tell ye.~ [OH88931] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.0 5.2 8.0 14.0
  SAY #88932 /* ~Go ahead and ask!~ [OH88932] */
  IF ~~ THEN REPLY #88933 /* ~You're a dwarf AND a wild mage? I've never heard of such a thing.~ */ GOTO 5
  IF ~~ THEN REPLY #88934 /* ~How did you come to be here?~ */ GOTO 10
  IF ~  Global("ohn_mironda_plot","global",0)
~ THEN REPLY #88935 /* ~You're quite a drinker, eh?~ */ GOTO 12
  IF ~~ THEN REPLY #88936 /* ~Actually, I should be going. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #88937 /* ~Aye, it's odd enough. But ye've heard of a dwarf who likes to drink, I'm sure, so at least I'm half-right, aye?~ [OH88937] */
  IF ~~ THEN REPLY #88938 /* ~I meant no offense.~ */ GOTO 6
  IF ~~ THEN REPLY #88939 /* ~Or at least half-wrong!~ */ GOTO 9
  IF ~~ THEN REPLY #88940 /* ~Perhaps. Let me ask you something different.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #88941 /* ~None taken! None taken! I was just toyin' with ye.~ [OH88941] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 9.0
  SAY #88942 /* ~Now, as to yer question! Don't know why, but since I was a lass, there were always two things I wanted more than anything else in life—to make my foes go WHOOSH and strong, endless drink. I had talent, aye! Rare talent. WILD talent. Lost my clan because of it, but there's some trades worth making.~ [OH88942] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 11.0 13.0
  SAY #88943 /* ~Was that all, or do ye have something else that needs askin'?~ [OH88943] */
  IF ~~ THEN REPLY #88944 /* ~I do have another question, actually.~ */ GOTO 4
  IF ~~ THEN REPLY #88945 /* ~No, that's all. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.1
  SAY #88946 /* ~Ooh, ye're sharp. A clever tongue! Now THAT'S something I like in a <PRO_MANWOMAN>.~ [OH88946] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 10 // from: 4.1
  SAY #88947 /* ~That's quite a tale. I'll just give ye the short version. I was one of the very first Telana and Neera rescued. I was already in the Order's clutches when those two flanked my escorts and let loose with some of the wildest, heaven-heaving stuff I'd ever seen!~ [OH88947] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #88948 /* ~Nahal's reckless dweomer is SOME spell, I'll say. Anyway, I made myself home here quick enough after that.~ [OH88948] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 12 // from: 4.2
  SAY #88949 /* ~I've had my share. Ha! I see that look. MORE than my share, though not more than my fair share—any share is fair enough to me, be it more than a thimble. So—I'm yer average dwarf. Except for one thing, maybe... ~ [OH88949] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #88950 /* ~Maybe it's the wild mage in me comin' out, but I can't stand not tastin' something new once in a while. Most dwarves will drink the same mountain swill from crib to dust-crib, but I'm always hankering for the latest brew. Old Vyatri in Trademeet was just getting a shipment from Luiren I'd dearly love to sample. If ye happen to run by his place in yer travels, get a cask of it for me and I'll pay ye well!~ [OH88950] */
  IF ~~ THEN DO ~AddJournalEntry(94458,QUEST)
SetGlobal("ohn_mironda_plot","global",1)
RevealAreaOnMap("ar2000")
~ GOTO 8
END

IF ~  AreaCheck("oh6100")
!NumberOfTimesTalkedTo(0)
~ THEN BEGIN 14 // from:
  SAY #88951 /* ~Ye're back, I see. What can I do for ye?~ [OH88951] */
  IF ~~ THEN REPLY #88952 /* ~I was hoping I could ask you some questions.~ */ GOTO 4
  IF ~  OR(2)
Global("ohn_mironda_plot","global",1)
Global("ohn_mironda_plot","global",2)
PartyHasItem("ohncask")
~ THEN REPLY #88953 /* ~I have the beer from Vyatri's you wanted.~ */ GOTO 15
  IF ~~ THEN REPLY #88954 /* ~Nothing at the moment. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.1
  SAY #88955 /* ~So ye do! That's the stuff, right there! I'll take that, thank ye very much. Can't wait to taste it. Halfling's Help, it's called—I hope it works on dwarves, too.~ [OH88955] */
  IF ~~ THEN REPLY #88956 /* ~You're welcome, Mironda.~ */ DO ~SetGlobal("ohn_mironda_plot","global",3)
TakePartyItem("ohncask")
~ GOTO 16
  IF ~~ THEN REPLY #88957 /* ~It was no problem, Mironda, and hardly cost us anything.~ */ DO ~SetGlobal("ohn_mironda_plot","global",3)
TakePartyItem("ohncask")
~ GOTO 17
  IF ~~ THEN REPLY #88958 /* ~I was hoping you'd be able to give me something in return?~ */ DO ~SetGlobal("ohn_mironda_plot","global",3)
TakePartyItem("ohncask")
~ GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 15.0 17.0 18.0
  SAY #88959 /* ~I'd not ask ye to lug a cask here just because I thought ye could use the exercise! Now, I don't know if I ever told ye I was bad with names. I'm bad with most things requiring memory, except for magic.~ [OH88959] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #88960 /* ~That's a lot of rot; it had to cost ye something.~ [OH88960] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 18 // from: 15.2
  SAY #88961 /* ~But of course, but of course.~ [OH88961] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 19 // from: 16.0
  SAY #88962 /* ~But I asked Telana again what yers was, and she told me, and I thought—as ye were trying to help out and all—that I ought to remember it a little better. I made this so we could share this brew if ye ever brung it to me.~ [OH88962] */
  IF ~~ THEN REPLY #88963 /* ~Why, it's a tankard! A tankard with my name on it!~ */ DO ~GiveItemCreate("ohntank",Player1,3,0,0)
AddexperienceParty(3500)
~ GOTO 20
  IF ~~ THEN REPLY #88964 /* ~Not quite what I expected, but thanks.~ */ DO ~GiveItemCreate("ohntank",Player1,3,0,0)
AddexperienceParty(3500)
~ GOTO 21
  IF ~~ THEN REPLY #88965 /* ~This is my reward? I ought to knock you over the head with it!~ */ DO ~GiveItemCreate("ohntank",Player1,3,0,0)
AddexperienceParty(3500)
~ GOTO 22
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #88966 /* ~That it is, that it is!~ [OH88966] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 19.1
  SAY #88967 /* ~No? Well, if there's one thing bein' a wild mage has taught me, it's not to expect anything to go the way ye think.~ [OH88967] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 19.2
  SAY #88968 /* ~Nay! Don't, ye'd kill me. If it was just a plain old tankard, mayhaps ye wouldn't—I've been in one or two bar brawls before.~ [OH88968] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 20.0 21.0 22.0
  SAY #88969 /* ~But this is no ordinary tankard. Knocktor helped me make it. There's wild magic in there. Use it wisely. Ha ha, just kidding! Use it whenever the Hells ye want.~ [OH88969] */
  IF ~~ THEN DO ~EraseJournalEntry(94458)
EraseJournalEntry(94459)
AddJournalEntry(94460,QUEST_DONE)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
AreaCheck("oh6300")
OR(2)
!Global("ohn_rws_dead","oh6300",1)
!GlobalGT("ohn_fadell_plot","oh6300",5)
OR(2)
!Global("ohn_rws_dead","oh6300",1)
!Global("ohn_mercs_dead","oh6300",1)
~ THEN BEGIN 24 // from:
  SAY #90828 /* ~Glory and golden flagons, ye're here! Sorry I'm talkin' so low; don't want the others to know... WHAT'LL IT BE, THEN? NEVER HEARD OF IT! TELL ME HOW TO MAKE IT... That should buy us a second or two.~ [OH90828] */
  IF ~~ THEN GOTO 26
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 116
END

IF ~~ THEN BEGIN 25 // from:
  SAY #90830 /* ~Hush, dearie. I don't rightly know if they're still breathin'; I got lucky and was made into a slave, ye see.~ [OH90830] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.0 25.0
  SAY #90831 /* ~We can't talk long—the wizards'll get suspicious. Make it quick as a shot o' firewine.~ [OH90831] */
  IF ~~ THEN REPLY #90832 /* ~It's good to see you too, Mironda. How did you survive?~ */ GOTO 27
  IF ~~ THEN REPLY #90833 /* ~Anything important I should know?~ */ GOTO 28
  IF ~~ THEN REPLY #90834 /* ~I need to get these mercenaries good and drunk. Can I buy a round for the bar?~ */ GOTO 29
  IF ~~ THEN REPLY #90835 /* ~Maybe it'd be best if we didn't speak at all. Farewell!~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 26.0 28.0
  SAY #90836 /* ~Remember that cask of Halfling's Help? When they captured me, I insisted I bring it. I said, "If I'm going to my grave, I want me husband beside me," and they laughed and said I was a good sort. Begged the witch to let me man the bar, on account of their wages gettin' cut. She relented at last.~ [OH90836] */
  IF ~~ THEN REPLY #90837 /* ~Anything important I should know?~ */ GOTO 28
  IF ~~ THEN REPLY #90838 /* ~I need to get these mercenaries good and drunk. Can I buy a round for the bar?~ */ GOTO 29
  IF ~~ THEN REPLY #90839 /* ~I see. I may be back, Mironda. Take care.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 26.1 27.0
  SAY #90840 /* ~This place is teetering on a knife's edge. The mercenaries are underpaid, there's strong slaves itching to fight their way free, and the Order is blind to it all. I don't know how ye managed to get in here, but I KNOW ye can get us out. A nudge in the right place will do it.~ [OH90840] */
  IF ~~ THEN REPLY #90841 /* ~So glad you're alive, Mironda. How did you manage that?~ */ GOTO 27
  IF ~~ THEN REPLY #90842 /* ~I need to get these mercenaries good and drunk. Can I buy a round for the bar?~ */ GOTO 29
  IF ~~ THEN REPLY #90843 /* ~I see. I may be back, Mironda. Take care.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 26.2 27.1 28.1
  SAY #90844 /* ~Sure can. I'll have to take yer money so things look proper. I'd say about three more rounds would do 'em. 50 gold a round. Ye've met Fadell? They're loyal to her. Might take some extra coaxing to get her to turn, but she's the most unhappy of 'em all.~ [OH90844] */
  IF ~  PartyGoldGT(49)
~ THEN REPLY #90845 /* ~Here's 50 for the first round then. ~ */ DO ~TakePartyGold(50)
~ GOTO 30
  IF ~~ THEN REPLY #90846 /* ~Fifty? I'll see what I can do. ~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 29.0 33.0
  SAY #90847 /* ~Hear ye, hear ye! This one's glad to be in the company of fine folks like yerselves—<PRO_HESHE> just bought ye a round of the house's finest!~ [OH90847] */
  IF ~~ THEN EXTERN ~OHNMERC1~ 1
END

IF ~~ THEN BEGIN 31 // from:
  SAY #90851 /* ~They'll be on their way after I serve 'em this. Another two rounds will do—speak to me in a bit.~ [OH90851] */
  IF ~~ THEN DO ~FadeFromColor([20.0],0)
IncrementGlobal("ohn_mercs_drunk","oh6300",1)
~ EXIT
END

IF ~  !NumberOfTimesTalkedTo(0)
AreaCheck("oh6300")
OR(2)
!Global("ohn_rws_dead","oh6300",1)
!GlobalGT("ohn_fadell_plot","oh6300",5)
OR(2)
!Global("ohn_rws_dead","oh6300",1)
!Global("ohn_mercs_dead","oh6300",1)
~ THEN BEGIN 32 // from:
  SAY #90852 /* ~Ye're back! Make it fast.~ [OH90852] */
  IF ~  GlobalLT("ohn_mercs_drunk","oh6300",3)
~ THEN REPLY #90853 /* ~Can I buy a round for the mercenaries?~ */ GOTO 33
  IF ~~ THEN REPLY #90854 /* ~Just checking in on you. I'll be back.~ */ EXIT
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #90855 /* ~Yes, ye can. 50 gold pieces.~ [OH90855] */
  IF ~  Global("ohn_mercs_drunk","oh6300",0)
PartyGoldGT(49)
~ THEN REPLY #90845 /* ~Here's 50 for the first round then. ~ */ DO ~TakePartyGold(50)
FadeFromColor([20.0],0)
~ GOTO 30
  IF ~  !Global("ohn_mercs_drunk","oh6300",0)
PartyGoldGT(49)
~ THEN REPLY #90856 /* ~No problem.~ */ DO ~TakePartyGold(50)
FadeFromColor([20.0],0)
~ GOTO 34
  IF ~~ THEN REPLY #90857 /* ~Actually, I've changed my mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 34 // from: 33.1
  SAY #90858 /* ~They liked that, as well they might; there's nothin' like free spirits! HA! Now there's a phrase with two meanings.~ [OH90858] */
  IF ~~ THEN DO ~IncrementGlobal("ohn_mercs_drunk","oh6300",1)
~ EXIT
  IF ~  Global("ohn_mercs_drunk","oh6300",2)
~ THEN DO ~IncrementGlobal("ohn_mercs_drunk","oh6300",1)
~ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.1
  SAY #90859 /* ~I think that last round did the trick. They're plenty riled up now.~ [OH90859] */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
GlobalGT("ohn_fadell_plot","oh6300",6)
Global("ohn_mercs_dead","oh6300",1)
Global("ohn_rws_dead","oh6300",1)
AreaCheck("oh6300")
~ THEN BEGIN 36 // from:
  SAY #90860 /* ~Ye did it! I knew ye could. Thank ye kindly; I trust ye'll do well by whoever's left, too. Oh! Before I forget, here's yer money. 150 gold pieces. I'm off!~ [OH90860] */
  IF ~~ THEN REPLY #90862 /* ~Glad I could help. Telana's at the camp, waiting for you.~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #90861 /* ~I was hopin' ye'd say that. It'll be nice to see that little clearing again, scorched though it may be. Farewell!~ [OH90861] */
  IF ~~ THEN REPLY #90863 /* ~Farewell.~ */ DO ~GivePartyGold(150)
AddexperienceParty(10000)
SetGlobal("ohn_mironda_plot","global",4)
EscapeArea()
~ EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_MIRONDA_FINALE","LOCALS",0)
~ THEN BEGIN 38 // from:
  SAY #93538 /* ~There ye are, there ye are! Have a pint with me, <CHARNAME>—this is called Baldur's Grog. It's from Baldur's Gate, if you couldn't tell by the name. What do ye think?~ [OH93538] */
  IF ~~ THEN REPLY #93539 /* ~A good, hearty brew. A little hoppy, but I don't mind.~ */ DO ~SetGlobal("OHN_MIRONDA_FINALE","LOCALS",1)
~ GOTO 39
  IF ~~ THEN REPLY #93540 /* ~It tastes... the way Baldur's Gate smells.~ */ DO ~SetGlobal("OHN_MIRONDA_FINALE","LOCALS",1)
~ GOTO 40
  IF ~~ THEN REPLY #93541 /* ~This is the worst swill I've ever tasted.~ */ DO ~SetGlobal("OHN_MIRONDA_FINALE","LOCALS",1)
~ GOTO 41
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #93542 /* ~Why, you know your beers as well as I do! ~ [OH93542] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 40 // from: 38.1
  SAY #93543 /* ~Aye! That's its charm!~ [OH93543] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 41 // from: 38.2
  SAY #93544 /* ~Then ye haven't drunk nearly enough swill in yer time.~ [OH93544] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 39.0 40.0 41.0
  SAY #93545 /* ~I've been a'thinking. After I see these folks settled somewhere decent, I'll start me own brewery. There's not enough handcrafted beers in the world, ye know? When I do, I'll make sure to name a batch after you—<CHARNAME>'s Best, perhaps!~ [OH93545] */
  IF ~~ THEN REPLY #93546 /* ~Perfect! I'm sure you can make it happen. Farewell for now.~ */ EXIT
  IF ~~ THEN REPLY #93547 /* ~Good luck with that. Farewell, Mironda.~ */ EXIT
  IF ~~ THEN REPLY #93548 /* ~As long as it tastes better than this stuff, I suppose I don't mind. Goodbye.~ */ EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_MIRONDA_FINALE","LOCALS",1)
~ THEN BEGIN 43 // from:
  SAY #93549 /* ~I raise a tankard to ye every night!~ [OH93549] */
  IF ~~ THEN EXIT
END
