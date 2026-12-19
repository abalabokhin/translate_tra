// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JANP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JANP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("JanLissaPlot","GLOBAL",7)
~ THEN BEGIN 0 // from:
  SAY #2037 /* ~Please, you must go and find out exactly what my uncle Gerhardt knows about Jaella's condition. You'll find him in the basement.~ [JANJAN74] */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("JanLissaPlot","GLOBAL",8)
GlobalTimerNotExpired("JaellaDead","GLOBAL")
~ THEN BEGIN 1 // from:
  SAY #2038 /* ~I see from the look on your face that you've talked to Uncle Gerhardt. I should have better explained the situation. Gerhardt is a well-known and respected physician and scholar. He had risen above the poverty that plagues this family so. As you have seen, he's no longer the same. ~ [JANJAN75] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #2039 /* ~About a decade ago, my uncle was hired to treat a rather unsavory fellow, a thief named Ralg. It was fairly obvious that Ralg was a high-ranking Shadow Thief. He had power and money, two things more than rare in Athkatla without family connections. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #2040 /* ~Ralg was also daring. There are places in this city where no sane man treads, places in the bowels of the earth that have the most powerful drow clerics quavering with fear at the mere mention of their cursed names. Ralg set into motion the systematic plunder of these places. He was a modern man, not given to the superstitious fears of the plebeian masses. ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #2041 /* ~The story goes that Ralg was found in the old temple of Bhaal, gibbering and mad with fear. Uncle Gerhardt, an expert in odd conditions, was called to treat the ravaged man. As my uncle had learned through his studies, these afflictions can never be treated without knowledge of their cause. Since none but Ralg had survived the trip, my uncle made the foolish decision to travel to these unholy places in search of this knowledge.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #2042 /* ~He left for the graveyard and the places of the profane that are known to lie beneath it. He was gone for months, and we thought him dead. Ralg was shipped off to the asylum that lies off of Amn's coast. Nearly a year later, Uncle Gerhardt returned a changed man. Something that he had seen on his travels left him quite unhinged, though hardly the mindless sack of flesh that Ralg had been.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #2043 /* ~With this change came a strange ability that occasionally shows itself in Gerhardt's verbal ramblings. He has become a prophet of sorts. He predicts events, some small and some of portent. During the Time of Troubles, his gift was particularly evident. He seemed to know everything. He'd rage and stumble about the basement screaming of slaughtered gods and tumultuous magic.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #2044 /* ~But that is in the past. He has examined Jaella and, especially in his present state, he knows things. He told Lissa to bring me home, and I hope that he has given you some direction as to how we can help this girl.~ */
  IF ~~ THEN REPLY #2045 /* ~Well, amongst the ramblings about sausages and chickens, he did have a few things to say. He said that for one to heal Jaella's mind, one must know one's own mind. He also mentioned something about seeking the Hidden.~ */ GOTO 8
  IF ~~ THEN REPLY #2046 /* ~I don't believe that it's my place to deal with this problem. Perhaps it would be best if you were to do it yourself.~ */ GOTO 9
  IF ~~ THEN REPLY #2047 /* ~Your uncle is a madman, and I resent having to deal with him. You should be dealing with your own issues and not tricking me into doing so for you.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #2048 /* ~The Hidden, you say? Lissa mentioned this. It seems that Lady Jysstev knows something of the man. You can find the Jysstev estate in the Government District. Will you solve this mystery for me? I must stay with Lissa.~ */
  IF ~~ THEN REPLY #34488 /* ~Yes, I will try to find the Hidden and a cure for Jaella.~ */ GOTO 11
  IF ~~ THEN REPLY #34489 /* ~I'm afraid I cannot.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.1 8.1
  SAY #2049 /* ~If that is your wish. I shall speak with Gerhardt myself. I cannot travel with you for a time. If you return in a week or two, I might be ready to travel again. I'm not sure how things will turn out here. ~ */
  IF ~~ THEN REPLY #2053 /* ~Farewell then, Jan. Good luck, and perhaps I shall see you in a week or two.~ */ DO ~SetGlobalTimer("JanDidPlot","GLOBAL",FIVE_DAYS)
SetGlobal("JanLissaPlot","GLOBAL",9)
SetGlobal("JanAlone","GLOBAL",1)
EscapeArea()
~ UNSOLVED_JOURNAL #47994 /* ~Jan returns home to help his former love, Lissa

I have left Jan to deal with his family problem on his own. He said that he might be ready to travel again, should I wish, in a week or two and that I could seek him out at his home.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #2050 /* ~Hmph! Never had you pegged for an idiot. I've served you well during my time with your party. What I ask of you is a small thing. You should think you'd be less of an ogre about it. Actually, I've known several ogres who are nicer than you are. Leave now and return only to apologize.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.0
  SAY #2054 /* ~Thank you, friend. Go well. I shall be here when you return. Jaella's not eating, so I estimate you have ten days at most.~ */
  IF ~~ THEN DO ~SetGlobal("JanLissaPlot","GLOBAL",9)
~ UNSOLVED_JOURNAL #34720 /* ~Jan returns home to help his former love, Lissa

Jan will stay behind to nurse Jaella, and has bid me to talk to Lady Jysstev and find the Hidden. He estimates I have ten days at most before the young girl dies. I must head off to the Government District and the Jysstev estate as soon as possible!~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #2100 /* ~Why don't you listen, Vaelag? I'll keep it simple so that it won't leave you furrowing your brow in a vain attempt to understand. Get out of this house now and I won't gut you like the pig that you are. Was that clear enough?~ */
  IF ~~ THEN EXTERN ~VAELAG~ 2
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 13 // from:
  SAY #2101 /* ~Lissa, what is happening?~ */
  IF ~~ THEN EXTERN ~LISSA~ 9
END

IF ~~ THEN BEGIN 14 // from:
  SAY #2102 /* ~Why? Did you not leave him because of his cruelty? ~ */
  IF ~~ THEN EXTERN ~LISSA~ 10
END

IF ~~ THEN BEGIN 15 // from:
  SAY #2103 /* ~He is a beast! He is a criminal and a murderer! Why can't you see that?~ */
  IF ~~ THEN EXTERN ~LISSA~ 11
END

IF ~~ THEN BEGIN 16 // from:
  SAY #2104 /* ~What if he hurts Jaella again?~ */
  IF ~~ THEN EXTERN ~LISSA~ 12
END

IF ~~ THEN BEGIN 17 // from:
  SAY #2105 /* ~I've only asked about the things that you told me.~ */
  IF ~~ THEN EXTERN ~LISSA~ 13
END

IF ~~ THEN BEGIN 18 // from:
  SAY #2106 /* ~Go if you must. I'm sorry that I couldn't offer more help to you.~ */
  IF ~~ THEN DO ~AddexperienceParty(15500)
SetGlobal("JanLissaPlot","GLOBAL",14)
~ EXIT
END

IF WEIGHT #3 ~  Global("JanLissaPlot","GLOBAL",14)
~ THEN BEGIN 19 // from:
  SAY #2107 /* ~I fear for her life, her and the girl. You've met Vaelag now; what do you think?~ [JANJAN76] */
  IF ~~ THEN REPLY #2108 /* ~It did seem like he was ready to kill you for insulting him. He's a violent sort who is used to power and seems to enjoy wielding it. ~ */ DO ~SetGlobal("JanLissaPlot","GLOBAL",21)
~ GOTO 20
  IF ~~ THEN REPLY #2109 /* ~He seems like a pleasant enough fellow. I wouldn't worry about it. Lissa does trust him, after all. ~ */ DO ~SetGlobal("JanLissaPlot","GLOBAL",21)
~ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #2110 /* ~I'll be honest with you. This issue is of great importance to me. I have contacts in the city, and if I find out that he's hurt her again, I'll hurt him. I should like your support when the time comes.~ */
  IF ~~ THEN REPLY #2111 /* ~If I am able to support you when that time comes, I will.~ */ GOTO 22
  IF ~~ THEN REPLY #2112 /* ~I do have concerns of my own, Jan. My own quest takes precedence over your personal concerns.~ */ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 19.1 31.0
  SAY #2113 /* ~Perhaps he has changed. I shall have to trust Lissa, though I suspect that Vaelag will not become a good husband. I cannot bear to hurt Lissa and so, I shall leave again. Let us take to the road, <CHARNAME>. My sword arm needs a bit of exercise.~ */
  IF ~~ THEN REPLY #34514 /* ~I think it would be better if you stay here.~ */ DO ~EraseJournalEntry(34443)
EraseJournalEntry(34712)
EraseJournalEntry(34717)
EraseJournalEntry(34718)
EraseJournalEntry(34719)
EraseJournalEntry(34720)
EraseJournalEntry(34721)
EraseJournalEntry(34725)
EraseJournalEntry(34726)
EraseJournalEntry(47992)
EraseJournalEntry(47993)
EraseJournalEntry(47994)
EraseJournalEntry(47995)
~ SOLVED_JOURNAL #47998 /* ~Jan returns home to help his former love, Lissa

The young girl, Jaella, has been cured... but even after all that, Lissa has agreed to return to her cruel husband, Vaelag. Jan is brokenhearted and wanted to return to my group, but I told him that it is best if he remains at home for a while. Jan will be available in the future should I have need of him.~ */ GOTO 29
  IF ~~ THEN REPLY #34515 /* ~Welcome back.~ */ DO ~EraseJournalEntry(34443)
EraseJournalEntry(34712)
EraseJournalEntry(34717)
EraseJournalEntry(34718)
EraseJournalEntry(34719)
EraseJournalEntry(34720)
EraseJournalEntry(34721)
EraseJournalEntry(34725)
EraseJournalEntry(34726)
EraseJournalEntry(47992)
EraseJournalEntry(47993)
EraseJournalEntry(47994)
EraseJournalEntry(47995)
JoinParty()
~ SOLVED_JOURNAL #47997 /* ~Jan returns home to help his former love, Lissa

The young girl, Jaella, has been cured of her illness... but even after all that, Jan's sweetheart, Lissa, decided to return to her cruel husband, Vaelag. Jan is brokenhearted, to say the least, and does not wish to remain at home... so he has rejoined my party once again.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.0
  SAY #2114 /* ~My thanks, in advance. Let us take to the road, <CHARNAME>. My sword arm needs a bit of exercise.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34443)
EraseJournalEntry(34712)
EraseJournalEntry(34717)
EraseJournalEntry(34718)
EraseJournalEntry(34719)
EraseJournalEntry(34720)
EraseJournalEntry(34721)
EraseJournalEntry(34725)
EraseJournalEntry(34726)
EraseJournalEntry(47992)
EraseJournalEntry(47993)
EraseJournalEntry(47994)
EraseJournalEntry(47995)
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ SOLVED_JOURNAL #47996 /* ~Jan returns home to help his former love, Lissa

The young girl, Jaella, has been cured of her illness... but even after all that, Jan's sweetheart, Lissa, decided to return to her cruel husband, Vaelag. Jan has sworn to take vengeance on the gnome if he ever hears of him hurting her again... but for now, he has rejoined my party.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.1
  SAY #2115 /* ~I understand this. But be aware that I will leave the party if word comes to me of Vaelag's return to violence. I do have contingency plans to deal with him. Let us take to the road, <CHARNAME>. My sword arm needs a bit of exercise.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34443)
EraseJournalEntry(34712)
EraseJournalEntry(34717)
EraseJournalEntry(34718)
EraseJournalEntry(34719)
EraseJournalEntry(34720)
EraseJournalEntry(34721)
EraseJournalEntry(34725)
EraseJournalEntry(34726)
EraseJournalEntry(47992)
EraseJournalEntry(47993)
EraseJournalEntry(47994)
EraseJournalEntry(47995)
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ SOLVED_JOURNAL #47996 /* ~Jan returns home to help his former love, Lissa

The young girl, Jaella, has been cured of her illness... but even after all that, Jan's sweetheart, Lissa, decided to return to her cruel husband, Vaelag. Jan has sworn to take vengeance on the gnome if he ever hears of him hurting her again... but for now, he has rejoined my party.~ */ EXIT
END

IF WEIGHT #4 ~  Global("JanLissaPlot","GLOBAL",10)
~ THEN BEGIN 24 // from:
  SAY #34491 /* ~Thank you for everything! Jaella is well.~ [JANJAN77] */
  IF ~~ THEN EXTERN ~LISSA~ 14
END

IF ~~ THEN BEGIN 25 // from:
  SAY #34493 /* ~Lissa, what's going on? Why should I wait up here?~ */
  IF ~~ THEN EXTERN ~LISSA~ 15
END

IF WEIGHT #5 ~  Global("JanLissaPlot","GLOBAL",11)
~ THEN BEGIN 26 // from:
  SAY #34495 /* ~Vaelag! Why? What is happening?~ */
  IF ~~ THEN DO ~SetGlobal("JanLissaPlot","GLOBAL",12)
EscapeAreaMove("AR0402",224,322,S)
~ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 40 35 32 31 even though they appear after this state */
~  GlobalTimerExpired("JaellaDead","GLOBAL")
GlobalLT("JanLissaPlot","GLOBAL",10)
~ THEN BEGIN 27 // from:
  SAY #34505 /* ~You're too late. Jaella is dead. She wasted away while you were gone.~ [JANJAN81] */
  IF ~~ THEN REPLY #34506 /* ~I'm truly sorry, Jan. I tried to save her.~ */ GOTO 28
  IF ~~ THEN REPLY #34507 /* ~Who cares? It's just a child of a man you hate.~ */ GOTO 30
END

IF ~~ THEN BEGIN 28 // from: 27.0 30.0
  SAY #34508 /* ~It doesn't matter. She's dead, and Lissa has left. I might as well go with you. I have nowhere else to go.~ */
  IF ~~ THEN REPLY #34509 /* ~I welcome you back, Jan. I'm sure you'll be back to your old chipper self soon enough.~ */ DO ~EraseJournalEntry(34443)
EraseJournalEntry(34712)
EraseJournalEntry(34717)
EraseJournalEntry(34718)
EraseJournalEntry(34719)
EraseJournalEntry(34720)
EraseJournalEntry(34721)
EraseJournalEntry(34725)
EraseJournalEntry(34726)
EraseJournalEntry(47992)
EraseJournalEntry(47993)
EraseJournalEntry(47994)
EraseJournalEntry(47995)
SetGlobal("KickedOut","LOCALS",0)
SetGlobal("JanLissaPlot","GLOBAL",21)
JoinParty()
~ SOLVED_JOURNAL #48000 /* ~Jan returns home to help his former love, Lissa

Lissa's daughter, Jaella, is dead... a cure could not be found in time to save her from her illness. Lissa has left Jan's home, and the dispirited, sad gnome seems more than willing to rejoin the party just to be away from there.~ */ EXIT
  IF ~~ THEN REPLY #34510 /* ~I think you should stay here with your family. You're in no shape to go adventuring.~ */ DO ~EraseJournalEntry(34443)
EraseJournalEntry(34712)
EraseJournalEntry(34717)
EraseJournalEntry(34718)
EraseJournalEntry(34719)
EraseJournalEntry(34720)
EraseJournalEntry(34721)
EraseJournalEntry(34725)
EraseJournalEntry(34726)
EraseJournalEntry(47992)
EraseJournalEntry(47993)
EraseJournalEntry(47994)
EraseJournalEntry(47995)
SetGlobal("JanLissaPlot","GLOBAL",21)
~ SOLVED_JOURNAL #48000 /* ~Jan returns home to help his former love, Lissa

Lissa's daughter, Jaella, is dead... a cure could not be found in time to save her from her illness. Lissa has left Jan's home, and the dispirited, sad gnome seems more than willing to rejoin the party just to be away from there.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 21.0 28.1 32.2 33.1
  SAY #34511 /* ~Perhaps you're right. I'll be here if you need me.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 27.1
  SAY #34512 /* ~I care because she was also the daughter of the woman I love.~ */
  IF ~~ THEN GOTO 28
END

IF WEIGHT #6 ~  Global("JanLissaPlot","GLOBAL",9)
Global("JanAlone","GLOBAL",1)
~ THEN BEGIN 31 // from:
  SAY #34513 /* ~Hello, my friend. The girl has been saved, but only temporarily, I fear. Lissa has taken her daughter back to the man who abused her. There is nothing I can do.~ [JANJAN78] */
  IF ~~ THEN DO ~SetGlobal("JanLissaPlot","GLOBAL",21)
~ GOTO 21
END

IF WEIGHT #7 ~  Global("JanLissaPlot","GLOBAL",6)
Global("JanAlone","GLOBAL",1)
~ THEN BEGIN 32 // from:
  SAY #34516 /* ~Finally, you have arrived. Let us return to the trail.~ [JANJAN79] */
  IF ~~ THEN REPLY #34517 /* ~Welcome back.~ */ DO ~EraseJournalEntry(34443)
EraseJournalEntry(34712)
EraseJournalEntry(34717)
EraseJournalEntry(34718)
EraseJournalEntry(34719)
EraseJournalEntry(34720)
EraseJournalEntry(34721)
EraseJournalEntry(34725)
EraseJournalEntry(34726)
EraseJournalEntry(47992)
EraseJournalEntry(47993)
EraseJournalEntry(47994)
EraseJournalEntry(47995)
SetGlobal("JanLissaPlot","GLOBAL",21)
JoinParty()
~ SOLVED_JOURNAL #47999 /* ~Jan returns home to help his former love, Lissa

Jan's personal business appears to be completed, although he is much the grimmer for it and obviously eager to be away from his home, should I have need of him in my party.~ */ EXIT
  IF ~~ THEN REPLY #34518 /* ~What happened to you, Jan? What was the emergency?~ */ DO ~EraseJournalEntry(34443)
EraseJournalEntry(34712)
EraseJournalEntry(34717)
EraseJournalEntry(34718)
EraseJournalEntry(34719)
EraseJournalEntry(34720)
EraseJournalEntry(34721)
EraseJournalEntry(34725)
EraseJournalEntry(34726)
EraseJournalEntry(47992)
EraseJournalEntry(47993)
EraseJournalEntry(47994)
EraseJournalEntry(47995)
SetGlobal("JanLissaPlot","GLOBAL",21)
~ SOLVED_JOURNAL #47999 /* ~Jan returns home to help his former love, Lissa

Jan's personal business appears to be completed, although he is much the grimmer for it and obviously eager to be away from his home, should I have need of him in my party.~ */ GOTO 33
  IF ~~ THEN REPLY #34519 /* ~I think that you should stay at home for the time being.~ */ DO ~EraseJournalEntry(34443)
EraseJournalEntry(34712)
EraseJournalEntry(34717)
EraseJournalEntry(34718)
EraseJournalEntry(34719)
EraseJournalEntry(34720)
EraseJournalEntry(34721)
EraseJournalEntry(34725)
EraseJournalEntry(34726)
EraseJournalEntry(47992)
EraseJournalEntry(47993)
EraseJournalEntry(47994)
EraseJournalEntry(47995)
SetGlobal("JanLissaPlot","GLOBAL",21)
~ SOLVED_JOURNAL #47999 /* ~Jan returns home to help his former love, Lissa

Jan's personal business appears to be completed, although he is much the grimmer for it and obviously eager to be away from his home, should I have need of him in my party.~ */ GOTO 29
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #34520 /* ~I don't want to speak of it. Shall we go?~ */
  IF ~~ THEN REPLY #34521 /* ~We shall. Welcome back.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #34522 /* ~I think that you should stay here.~ */ GOTO 29
END

IF ~~ THEN BEGIN 34 // from:
  SAY #34524 /* ~I'm no longer fond of you, you turnipless boob. Get thee to a brewery!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~  Global("KickedOut","LOCALS",1)
!Global("JanLissaPlot","GLOBAL",9)
~ THEN BEGIN 35 // from:
  SAY #37155 /* ~Well, by Aunt Petunia's beard! A ghost from my past? Looking to buy some turnips, perhaps?~ [JANJAN67] */
  IF ~~ THEN REPLY #37156 /* ~Thanks, but no thanks. I have sought you out to have you join my party.~ */ GOTO 36
  IF ~~ THEN REPLY #37157 /* ~I cannot stop to chat. Another time, maybe.~ */ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #37158 /* ~Adventuring, eh? I don't know... I'm making close to 6 gp per week in this exciting field of black-market veggies. What would people say?~ */
  IF ~~ THEN REPLY #37161 /* ~If it makes you happy, you can tell your friends that I've pressured you into joining.~ */ GOTO 38
  IF ~~ THEN REPLY #37162 /* ~I'm not going to waste my time trying to cajole you, Jan. Goodbye.~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 35.1 36.1
  SAY #37159 /* ~As you will. Remember, there's no turnips like Jansen turnips. Farewell.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from: 36.0
  SAY #37160 /* ~As Uncle Scratchy used to say, "A true friend is a bald-faced liar." Let us depart then, my companion. I've an itch to pepper a few hobgoblins with crossbow bolts.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 39 // from: 41.1
  SAY #37631 /* ~She's been fun, I must say. If ye want to hook up again, I'll most likely be tending my turnips in the slums. Look for the tower. You can't miss it.~ */
  IF ~  !AreaCheck("AR0602")
!AreaCheck("AR0603")
!AreaCheck("AR0410")
!AreaCheck("AR0411")
!AreaCheck("AR0412")
!AreaCheck("AR0413")
!AreaCheck("AR0414")
!AreaCheck("AR1512")
!AreaCheck("AR1513")
!AreaCheck("AR1514")
!AreaCheck("AR1515")
!AreaCheck("AR1516")
!AreaCheck("AR1501")
!AreaCheck("AR1502")
!AreaCheck("AR1503")
!AreaCheck("AR1504")
!AreaCheck("AR1505")
!AreaCheck("AR1506")
!AreaCheck("AR1507")
!AreaCheck("AR1508")
!AreaCheck("AR1509")
!AreaCheck("AR1510")
!AreaCheck("AR1511")
!AreaCheck("AR2100")
!AreaCheck("AR2101")
!AreaCheck("AR2102")
!AreaCheck("AR2200")
!AreaCheck("AR2202")
!AreaCheck("AR2203")
!AreaCheck("AR2204")
!AreaCheck("AR2205")
!AreaCheck("AR2206")
!AreaCheck("AR2207")
!AreaCheck("AR2208")
!AreaCheck("AR2209")
!AreaCheck("AR2210")
!AreaCheck("AR2300")
!AreaCheck("AR2400")
!AreaCheck("AR2401")
!AreaCheck("AR2402")
!AreaCheck("AR2900")
!AreaCheck("AR2901")
!AreaCheck("AR2902")
!AreaCheck("AR2903")
!AreaCheck("AR2904")
!AreaCheck("AR2905")
!AreaCheck("AR2906")
~ THEN REPLY #49751 /* ~All right, we'll meet you there.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0401",392,343,S)
~ EXIT
  IF ~  !AreaCheck("AR0301")
!AreaCheck("AR0302")
!AreaCheck("AR0303")
!AreaCheck("AR0304")
!AreaCheck("AR0305")
!AreaCheck("AR0306")
!AreaCheck("AR0307")
!AreaCheck("AR0509")
!AreaCheck("AR0510")
!AreaCheck("AR0511")
!AreaCheck("AR1102")
!AreaCheck("AR1107")
!AreaCheck("AR0801")
!AreaCheck("AR0803")
!AreaCheck("AR1300")
!AreaCheck("AR1301")
!AreaCheck("AR1302")
!AreaCheck("AR1303")
!AreaCheck("AR0604")
!AreaCheck("AR0605")
!AreaCheck("AR0606")
!InWatchersKeep()
~ THEN REPLY #49752 /* ~That's just not possible. Jan, just wait for us right here. We'll come back for you if we need you.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF WEIGHT #9 ~  Global("KickedOut","LOCALS",0)
HappinessLT(Myself,-299)
!Global("JanLissaPlot","GLOBAL",9)
~ THEN BEGIN 40 // from:
  SAY #37632 /* ~So be it! You're a tactless bunch of idiots anyway! I've more important things to do. Excuse me.~ [JANJAN80] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF WEIGHT #11 ~  Global("KickedOut","LOCALS",0)
!Global("JanLissaPlot","GLOBAL",9)
~ THEN BEGIN 41 // from:
  SAY #48265 /* ~Well... are we to separate on this note?~ [JANJAN82] */
  IF ~~ THEN REPLY #48266 /* ~No, we shall travel together as before.~ */ GOTO 42
  IF ~~ THEN REPLY #48267 /* ~It's time we moved on, Jan. Time to go separate ways.~ */ GOTO 39
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #48269 /* ~Good. We've much to see.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END
