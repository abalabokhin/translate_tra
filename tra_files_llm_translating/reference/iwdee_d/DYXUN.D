// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DYXUN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DYXUN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #1981 /* ~So. It has come to this, has it? I did not expect a group of natives to interfere with my vendetta. Why have you come here, killing my minions?~ [YXUN_01] */
  IF ~~ THEN REPLY #2014 /* ~Minions? You mean the snake people?~ */ DO ~AddJournalEntry(4347,QUEST)
~ GOTO 1
  IF ~~ THEN REPLY #2013 /* ~What vendetta do you speak of?~ */ DO ~AddJournalEntry(4361,QUEST)
~ GOTO 2
  IF ~~ THEN REPLY #2015 /* ~Do you know of the Heartstone Gem?~ */ DO ~AddJournalEntry(4351,QUEST)
~ GOTO 3
  IF ~~ THEN REPLY #2016 /* ~I came here to kill your children because they were swiping people from Kuldahar.~ */ DO ~AddJournalEntry(4353,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #2017 /* ~I came here because I know you're the one responsible for everything going on in the pass. The abductions. The strange weather. The undead in the vale. The avalanche. You're behind it all.~ */ GOTO 7
  IF ~~ THEN REPLY #2018 /* ~I came here to rip the Heartstone Gem from your cold, dead hands.~ */ DO ~Enemy()
AddJournalEntry(4359,QUEST)
~ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1982 /* ~They are not "snake people," you ignorant pig. They are yuan-ti, faithful servants and worthy heirs to the kingdom I shall leave behind once my business is finished.~ [YXUN_02] */
  IF ~~ THEN REPLY #2019 /* ~Business? What business is that?~ */ GOTO 2
  IF ~~ THEN REPLY #2020 /* ~Why are you bothering to build up a kingdom if you're only going to leave it behind?~ */ GOTO 9
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0 6.2 9.3
  SAY #1983 /* ~My vendetta is none of your concern. Your involvement in this matter is irrelevant in the grand scheme of things, a mote of dust floating for a moment in a sea of time.~ [YXUN_03] */
  IF ~~ THEN REPLY #2021 /* ~But... I can help you.~ */ GOTO 10
  IF ~  Race(LastTalkedToBy,ELF)
~ THEN REPLY #2023 /* ~You're underestimating my lifespan by a great deal. My people can live for hundreds of years.~ */ GOTO 11
  IF ~~ THEN REPLY #2024 /* ~You're right, oh mighty one. But... aren't we all really just motes of dust floating in a sea of time?~ */ GOTO 13
  IF ~~ THEN REPLY #2026 /* ~Why did you steal the Heartstone Gem?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.3 7.1 24.1 27.0 28.0
  SAY #16807 /* ~My interest in the Heartstone Gem is personal. I have been waging a war for quite some time.~ [YXUN_04] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #16808 /* ~This world is simply another battlefield. The gem is one of several instruments I use to fight my battles.~ [YXUN_05] */
  IF ~~ THEN REPLY #2027 /* ~So... what is this battle all about, anyway?~ */ GOTO 15
  IF ~~ THEN REPLY #2029 /* ~Is that why you need the Heartstone Gem?~ */ GOTO 16
  IF ~~ THEN REPLY #2030 /* ~Who, or what, are you?~ */ GOTO 18
END

IF ~~ THEN BEGIN 5 // from: 0.3
  SAY #16811 /* ~I have no use for your silly notions of nobility. The beings from Kuldahar were necessary ingredients in my recipe for victory.~ [YXUN_06] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #16812 /* ~I am cooking a special dish for an old friend. It's served with a saucer called "death," curdling the milk of my enemy's labor.~ [YXUN_07] */
  IF ~~ THEN REPLY #2031 /* ~Uh... what are you talking about? You are really strange.~ */ GOTO 19
  IF ~~ THEN REPLY #2029 /* ~Is that why you need the Heartstone Gem?~ */ GOTO 16
  IF ~~ THEN REPLY #2033 /* ~Who is this "old friend"? It sounds like you have a grudge with him.~ */ GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 0.4
  SAY #1987 /* ~You do not know what you are talking about. Your attempts to comprehend the events unfolding around you are comical at best.~ [YXUN_08] */
  IF ~~ THEN REPLY #2034 /* ~Whatever. Just hand over the Heartstone Gem and I'll be on my way.~ */ DO ~AddJournalEntry(4358,QUEST)
~ GOTO 21
  IF ~~ THEN REPLY #2035 /* ~Then why do you need the Heartstone Gem?~ */ DO ~AddJournalEntry(4358,QUEST)
~ GOTO 3
END

IF ~~ THEN BEGIN 8 // from: 0.5
  SAY #1988 /* ~The natives of this world have such simple motivations. Very well. I will indulge you.~ [YXUN_09] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.1
  SAY #1989 /* ~Kingdoms need kings. I have no desire to fill that role here. My job is simply to seek out my old enemy and sow maleficent seeds in the soil of this dying world.~ [YXUN_10] */
  IF ~~ THEN REPLY #2039 /* ~"Maleficent seeds"? What do you mean?~ */ GOTO 23
  IF ~~ THEN REPLY #2040 /* ~Why do you say that our world is dying?~ */ GOTO 25
  IF ~~ THEN REPLY #2041 /* ~Who are you to do these things?~ */ GOTO 18
  IF ~~ THEN REPLY #2042 /* ~Who is your old enemy?~ */ GOTO 2
END

IF ~~ THEN BEGIN 10 // from: 2.0
  SAY #1990 /* ~I do not believe so. The forces at work here are factories of truth so foreign to your understanding that if you attempted to observe the machine in its entirety, it would burn your fragile mind into vapor.~ [YXUN_11] */
  IF ~~ THEN REPLY #2043 /* ~Is that your fancy way of saying, "You can't handle the truth"?~ */ GOTO 27
  IF ~~ THEN REPLY #2044 /* ~I don't know about that. I'm pretty evil.~ */ GOTO 28
END

IF ~~ THEN BEGIN 11 // from: 2.1
  SAY #16824 /* ~Oh, my. Hundreds of years. You must feel very proud to be able to leap out of the primordial ooze of godly creation, gasp for a moment in the air, and lie on the shore in the belief that you won't die like all the other fish.~ [YXUN_12] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #16825 /* ~All the while, elephants of stone stomp on these celestial shores and *you*, in your blindness, take no note.~ [YXUN_13] */
  IF ~~ THEN REPLY #2045 /* ~I'll take that to mean that you're more than a few hundred years old.~ */ GOTO 29
  IF ~~ THEN REPLY #2046 /* ~Sure, sure. So, uh... what about the Heartstone Gem?~ */ GOTO 16
END

IF ~~ THEN BEGIN 13 // from: 2.2
  SAY #16827 /* ~No. You are one of many fireflies dancing for a moment in the night, feeling at your brightest that you can illuminate the universe at will. *I* am a star.~ [YXUN_14] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #16829 /* ~I came into existence when your world took form. I am as persistent as time. Where I move, infernal tides crush foreign shores and nations of thought are drowned in blood.~ [YXUN_15] */
  IF ~~ THEN REPLY #2047 /* ~Whoa.~ */ GOTO 30
  IF ~~ THEN REPLY #2048 /* ~My oh my, don't we feel important?~ */ GOTO 29
  IF ~~ THEN REPLY #2049 /* ~Why does someone as powerful as you need the Heartstone Gem?~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 4.0 20.1
  SAY #1993 /* ~It is a war of principles. It is a campaign waged on behalf of fundamental truths, oceans of belief wearing away at basalt pillars of understanding that have held up the simple religions and philosophies of worlds like this for millennia.~ [YXUN_16] */
  IF ~~ THEN REPLY #2050 /* ~So, you're trying to tell me that all of the things I believe in are going to come tumbling down someday because of this secret war that you're fighting?~ */ GOTO 31
  IF ~~ THEN REPLY #2053 /* ~And the Heartstone Gem, how does it fit into all of this?~ */ GOTO 16
  IF ~~ THEN REPLY #2054 /* ~Of what principles are you speaking?~ */ GOTO 32
END

IF ~~ THEN BEGIN 16 // from: 4.1 6.1 12.1 14.2 15.1 18.0 20.0 26.1 29.0 30.0 31.1 33.0 34.1 36.1 37.0 41.0
  SAY #16841 /* ~The Gem is an item with incredible powers of divination. Only those with special relationships with the natural or supernatural may use it.~ [YXUN_17] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #16842 /* ~It gives sight beyond sight, even penetrating physical and magical barriers in its revelations. I am not using it to cover up my affairs. I am using it for personal reasons.~ [YXUN_18] */
  IF ~~ THEN REPLY #2064 /* ~Sorry. We need that gem. Hand it over.~ */ GOTO 21
  IF ~~ THEN REPLY #2066 /* ~There's a problem. The gem could help us provide warmth for Kuldahar and prevent the cold from killing everyone in the town. The people of that town need the gem more than you do.~ */ GOTO 21
END

IF ~~ THEN BEGIN 18 // from: 4.2 9.2 29.1 30.1 41.1
  SAY #1995 /* ~I am Yxunomei. I am a soldier.~ [YXUN_19] */
  IF ~~ THEN REPLY #2067 /* ~Okay. So, why does a soldier need the Heartstone Gem?~ */ GOTO 16
  IF ~~ THEN REPLY #2068 /* ~You certainly don't look like a soldier.~ */ GOTO 34
  IF ~~ THEN REPLY #2092 /* ~Do soldiers typically kill women and children where you are from?~ */ GOTO 35
END

IF ~~ THEN BEGIN 19 // from: 6.0 28.1 31.0
  SAY #16847 /* ~If I felt I were doing something wrong, I would apologize. Your mind cannot understand the heart of the matters I speak of.~ [YXUN_20] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #16848 /* ~Every once in a while, people in your world gain glimpses into mine. They hear voices on the wind, carrying songs mumbled by bloody tongues in the sweet language of pain. You call them madmen. You should recognize them as prophets.~ [YXUN_21] */
  IF ~~ THEN REPLY #2093 /* ~Yeah, yeah, yeah. Madmen. I got it. So, do you think my mind would explode if you told me what you're doing with the Heartstone Gem?~ */ GOTO 16
  IF ~~ THEN REPLY #2094 /* ~And what are these prophets hearing that makes them go mad? It sounds like you're waging some kind of war.~ */ GOTO 15
END

IF ~~ THEN BEGIN 21 // from: 7.0 17.0 17.1
  SAY #16850 /* ~You cannot have it. It is mine. When I am finished with it, my faithful servants will have it.~ [YXUN_22] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #16851 /* ~If they fail in their plans, simply take it from them. I have little patience when it comes to... incompetence.~ [YXUN_23] */
  IF ~~ THEN REPLY #2095 /* ~You're really starting to annoy me. Hand over the gem or there'll be trouble.~ */ GOTO 38
  IF ~~ THEN REPLY #2096 /* ~I like your attitude, but I'm afraid I'm going to have to insist that you give me the gem.~ */ GOTO 38
  IF ~~ THEN REPLY #2100 /* ~Well, okay. I tried. Farewell.~ */ GOTO 39
END

IF ~~ THEN BEGIN 23 // from: 9.0
  SAY #16854 /* ~I am a soldier by day, a farmer by night. The harvest of dead souls provides nutrition for my nation's war.~ [YXUN_24] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #16856 /* ~Long after I am gone, I will cradle black wheat in my homeland, grinding it down in the mill of conquest.~ [YXUN_25] */
  IF ~~ THEN REPLY #2047 /* ~Whoa.~ */ GOTO 30
  IF ~~ THEN REPLY #2102 /* ~What does this have to do with the Heartstone Gem?~ */ GOTO 3
END

IF ~~ THEN BEGIN 25 // from: 9.1
  SAY #16858 /* ~I say that your world is dying because it is living. All things that live must die. I can see the patterns of life and death in every mouse and rock I come across in this realm.~ [YXUN_26] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #16859 /* ~The lifeblood of your world is being eaten by those who would rather spin energy into entropy than channel it. It is only a matter of time.~ [YXUN_27] */
  IF ~~ THEN REPLY #2103 /* ~Great. I didn't think I'd have to start stockpiling resources this early in life.~ */ GOTO 41
  IF ~~ THEN REPLY #2104 /* ~Sure it is. Nice try, crazy lady. Why did you steal the Heartstone Gem?~ */ GOTO 16
END

IF ~~ THEN BEGIN 27 // from: 10.0
  SAY #2000 /* ~If I must put it in crude terms, then, yes, you are correct.~ [YXUN_28] */
  IF ~~ THEN REPLY #2105 /* ~So how does the Heartstone Gem fit into all of this?~ */ GOTO 3
END

IF ~~ THEN BEGIN 28 // from: 10.1
  SAY #2001 /* ~Your loose grasp on morality is a good example of your total inability to understand the nature of the universe around you.~ [YXUN_29] */
  IF ~~ THEN REPLY #2106 /* ~Fine. You think I'm an idiot. That's great. Now, about the Heartstone Gem. How does it fit into all of this?~ */ GOTO 3
  IF ~~ THEN REPLY #2107 /* ~Well, maybe if you didn't explain it like you were reciting bad poetry, I would have an easier time understanding you.~ */ GOTO 19
END

IF ~~ THEN BEGIN 29 // from: 12.0 14.1
  SAY #1130 /* ~Quite.~ [YXUN_30] */
  IF ~~ THEN REPLY #2108 /* ~Okay. So, about the Heartstone Gem...~ */ GOTO 16
  IF ~~ THEN REPLY #2030 /* ~Who, or what, are you?~ */ GOTO 18
END

IF ~~ THEN BEGIN 30 // from: 14.0 24.0
  SAY #2388 /* ~Indeed.~ [YXUN_31] */
  IF ~~ THEN REPLY #2108 /* ~Okay. So, about the Heartstone Gem...~ */ GOTO 16
  IF ~~ THEN REPLY #2030 /* ~Who, or what, are you?~ */ GOTO 18
END

IF ~~ THEN BEGIN 31 // from: 15.0
  SAY #2389 /* ~Yes.~ [YXUN_32] */
  IF ~~ THEN REPLY #2112 /* ~One minute you're spouting verse and the next minute you're dead quiet. Would you mind elaborating on that a bit?~ */ GOTO 19
  IF ~~ THEN REPLY #2113 /* ~Okay. If you don't want to talk about it, we don't have to. I wouldn't mind knowing what you're doing with the Heartstone Gem, though.~ */ GOTO 16
END

IF ~~ THEN BEGIN 32 // from: 15.2
  SAY #16870 /* ~Freedom and order. On the surface, one of your kind believes that these two principles can coexist without conflict.~ [YXUN_33] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #16871 /* ~When one scratches the surface, your skin bleeds philosophy. When one gnaws down to the bone, one finds me.~ [YXUN_34] */
  IF ~~ THEN REPLY #2114 /* ~Okay. What does this have to do with the Heartstone Gem?~ */ GOTO 16
END

IF ~~ THEN BEGIN 34 // from: 18.1
  SAY #2006 /* ~People on this world are hesitant to attack beings in this form. It causes some sort of emotional pain to do so. That's why I have chosen it.~ [YXUN_35] */
  IF ~~ THEN REPLY #2092 /* ~Do soldiers typically kill women and children where you are from?~ */ GOTO 35
  IF ~~ THEN REPLY #2102 /* ~What does this have to do with the Heartstone Gem?~ */ GOTO 16
END

IF ~~ THEN BEGIN 35 // from: 18.2 34.0
  SAY #16874 /* ~The concepts of male and female, child and adult, are not only absent from my home, but completely irrelevant in warfare.~ [YXUN_36] */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #16875 /* ~I care not about physical shells. Souls are the meat of my existence. They are the light that filters down to my eyes under a sea of entropy.~ [YXUN_37] */
  IF ~~ THEN REPLY #2117 /* ~Neat.~ */ GOTO 37
  IF ~~ THEN REPLY #2102 /* ~What does this have to do with the Heartstone Gem?~ */ GOTO 16
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #4592 /* ~Indeed.~ [YXUN_38] */
  IF ~~ THEN REPLY #2108 /* ~Okay. So, about the Heartstone Gem...~ */ GOTO 16
END

IF ~~ THEN BEGIN 38 // from: 22.0 22.1
  SAY #2009 /* ~You have just destroyed a good portion of my army and are now demanding that I hand over more resources to you. I believe I will be doing the taking now. Pray that your souls are prepared.~ [YXUN_39] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 39 // from: 22.2
  SAY #16879 /* ~You are not leaving. I am going to take some small satisfaction in making you *pay* for your damage to my plans.~ [YXUN_40] */
  IF ~~ THEN DO ~Enemy()
~ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #16880 /* ~Pray that your souls are prepared. If they are not, you will serve my inferiors presently.~ [YXUN_41] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from: 26.0
  SAY #2011 /* ~I do not believe you need to be worrying about your long-term plans right now. You have more pressing concerns at this moment.~ [YXUN_42] */
  IF ~~ THEN REPLY #2124 /* ~Sure... like the Heartstone Gem. Would you mind telling me what you're doing with it?~ */ GOTO 16
  IF ~~ THEN REPLY #2125 /* ~Who are you to be telling me my business?~ */ GOTO 18
END
