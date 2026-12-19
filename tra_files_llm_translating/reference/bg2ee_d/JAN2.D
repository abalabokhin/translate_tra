// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JAN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JAN2~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #2037 /* ~Please, you must go and find out exactly what my uncle Gerhardt knows about Jaella's condition. You'll find him in the basement.~ [JANJAN74] */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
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
  IF ~~ THEN REPLY #2051 /* ~Gain the services of Sir Sarles for the temple

Well, it seems that Jerlia was wrong... Sir Sarles was able to tell the difference between the alloy and the real thing. The sculptor left the city in a fit, and all I can do is bring this shapeless lump of metal to the temple and report my failure.~ */ GOTO 11
  IF ~~ THEN REPLY #2052 /* ~Find mimic's blood for Jermien the Cowled Wizard

I must find some mimic's blood for the Cowled Wizard, Jermien, for the juggernaut golem he is building in the village of Imnesvale.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #2049 /* ~If that is your wish. I shall speak with Gerhardt myself. I cannot travel with you for a time. If you return in a week or two, I might be ready to travel again. I'm not sure how things will turn out here. ~ */
  IF ~~ THEN REPLY #2053 /* ~Farewell then, Jan. Good luck, and perhaps I shall see you in a week or two.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #2050 /* ~Hmph! Never had you pegged for an idiot. I've served you well during my time with your party. What I ask of you is a small thing. You should think you'd be less of an ogre about it. Actually, I've known several ogres who are nicer than you are. Leave now and return only to apologize.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.0
  SAY #2054 /* ~Thank you, friend. Go well. I shall be here when you return. Jaella's not eating, so I estimate you have ten days at most.~ */
  IF ~~ THEN REPLY #2055 /* ~Jermien~ */ GOTO 13
  IF ~~ THEN REPLY #2056 /* ~Jermien~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 8.1 11.1 13.0
  SAY #2057 /* ~Help Korgan recover the Book of Kaza

I have joined with Korgan Bloodaxe to gain the Book of Kaza for a collector by the name of Pimlico. It is apparently in a tomb beneath the Graveyard District. One of the crypts apparently leads to a lower, older section rumored to contain undead... but also the tome.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 11.0 14.0
  SAY #2058 /* ~Johanna~ */
  IF ~~ THEN REPLY #2059 /* ~Johanna~ */ GOTO 12
  IF ~~ THEN REPLY #2060 /* ~Help Korgan recover the Book of Kaza

It appears that the Book of Kaza was taken from the tomb by former companions of Korgan's. We must go to Pimlico's house in the Temple District to see if we can head them off and recover the book.~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #2061 /* ~Help Korgan recover the Book of Kaza

It appears that Korgan's former friends weren't satisfied with whatever reward Pimlico was offering. They killed the collector and, according to Korgan, will likely be drinking their gains on the roof of the Copper Coronet. Korgan wishes to go pay his respects, so to speak.~ */
  IF ~~ THEN REPLY #2062 /* ~Colette~ */ GOTO 13
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #2063 /* ~Colette~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #2097 /* ~Investigate the deaths in the Umar Hills

Delon was sent to find aid for the village of Imnesvale in the Umar Hills. Apparently, people are disappearing in large numbers and it is not certain what the cause is. I am to speak to the village mayor, Minister Lloyd Wainwright.~ */
  IF ~~ THEN EXTERN ~MAJAN~ 6
END

IF ~~ THEN BEGIN 17 // from:
  SAY #2098 /* ~Investigate the deaths in the Umar Hills

I spoke to Minister Lloyd of Imnesvale and agreed to find the cause of the murders and disappearances. He suggested I look for the first victim, the ranger Merella. Her cabin is directly west of the village, and she used to patrol in the southwest portion of the local area. Or I could deal with Madulf the ogre north of Imnesvale by the river. The minister believes him to be the source of the problem, anyway. ~ */
  IF ~~ THEN EXTERN ~MAJAN~ 7
END

IF ~~ THEN BEGIN 18 // from:
  SAY #2099 /* ~Investigate the deaths in the Umar Hills

Minister Lloyd told me of several possibilities for the murders. He suspects that a recently arrived group of creatures led by the ogre Madulf are responsible. There are also normally peaceable wolves that have been in the hills for several years. He also mentioned a legend regarding the Umar witch who once ruled this area. The murders seem very similar to when she was alive.

He also mentioned another group of adventurers led by the knight Mazzy Fentan. He had hired them earlier, but they have not returned.~ */
  IF ~~ THEN EXTERN ~MAJAN~ 8
END

IF ~~ THEN BEGIN 19 // from:
  SAY #2100 /* ~Why don't you listen, Vaelag? I'll keep it simple so that it won't leave you furrowing your brow in a vain attempt to understand. Get out of this house now and I won't gut you like the pig that you are. Was that clear enough?~ */
  IF ~~ THEN EXTERN ~VAELAG~ 2
END

IF ~~ THEN BEGIN 20 // from:
  SAY #2101 /* ~Lissa, what is happening?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #2102 /* ~Why? Did you not leave him because of his cruelty? ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #2103 /* ~He is a beast! He is a criminal and a murderer! Why can't you see that?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #2104 /* ~What if he hurts Jaella again?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #2105 /* ~I've only asked about the things that you told me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #2106 /* ~Go if you must. I'm sorry that I couldn't offer more help to you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #2107 /* ~I fear for her life, her and the girl. You've met Vaelag now; what do you think?~ [JANJAN76] */
  IF ~~ THEN REPLY #2108 /* ~It did seem like he was ready to kill you for insulting him. He's a violent sort who is used to power and seems to enjoy wielding it. ~ */ GOTO 27
  IF ~~ THEN REPLY #2109 /* ~He seems like a pleasant enough fellow. I wouldn't worry about it. Lissa does trust him, after all. ~ */ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #2110 /* ~I'll be honest with you. This issue is of great importance to me. I have contacts in the city, and if I find out that he's hurt her again, I'll hurt him. I should like your support when the time comes.~ */
  IF ~~ THEN REPLY #2111 /* ~If I am able to support you when that time comes, I will.~ */ GOTO 29
  IF ~~ THEN REPLY #2112 /* ~I do have concerns of my own, Jan. My own quest takes precedence over your personal concerns.~ */ GOTO 30
END

IF ~~ THEN BEGIN 28 // from: 26.1
  SAY #2113 /* ~Perhaps he has changed. I shall have to trust Lissa, though I suspect that Vaelag will not become a good husband. I cannot bear to hurt Lissa and so, I shall leave again. Let us take to the road, <CHARNAME>. My sword arm needs a bit of exercise.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.0
  SAY #2114 /* ~My thanks, in advance. Let us take to the road, <CHARNAME>. My sword arm needs a bit of exercise.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from: 27.1
  SAY #2115 /* ~I understand this. But be aware that I will leave the party if word comes to me of Vaelag's return to violence. I do have contingency plans to deal with him. Let us take to the road, <CHARNAME>. My sword arm needs a bit of exercise.~ */
  IF ~~ THEN EXIT
END
