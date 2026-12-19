// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DUNDLT1.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DUNDLT1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 12 11 5 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2181 /* ~To have come this far, you must be seeking death. I will grant it to you, interloper.~ */
  IF ~~ THEN REPLY #2194 /* ~Uh... what? Where is that voice coming from? It doesn't sound like it's coming from a skeleton.~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",1)
Enemy()
AddJournalEntry(1978,INFO)
~ GOTO 1
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #2195 /* ~I sense no evil in this vessel's aura. Cease using this undead husk as your proxy, coward. If you have faith in your weak, dark gods, face me.~ */ DO ~AddJournalEntry(3353,INFO)
~ GOTO 2
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #2196 /* ~Ah, an undead lieutenant. You're speaking and watching us through this creation. It is no small use of the Art. Impressive.~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",1)
Enemy()
AddJournalEntry(1978,INFO)
~ GOTO 3
  IF ~~ THEN REPLY #2197 /* ~No, no... no interloping here. I was just leaving...~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #2182 /* ~Do not concern yourself with my true form. This is my... servant. He acts as my eyes and mouth. And now he shall act as my sword.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #2183 /* ~You! You have no right to profane Talona's power. She is a goddess of awesome vile majesty. You will bow before her when I offer you in sacrifice, holy warrior!~ */
  IF ~~ THEN REPLY #2198 /* ~Ah, Talona, is it? Now I know what god's name I should curse when I stand over your heathen body.~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",1)
Enemy()
~ GOTO 4
  IF ~~ THEN REPLY #2199 /* ~Your threats do not shake my faith. You cannot triumph.~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",1)
Enemy()
~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #2184 /* ~Yes. You are well learned. It took me many years to learn the necromancy to augment my priestly powers. It is nice to find someone who appreciates the dark arts. It is a pity my minions have to destroy you now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.1
  SAY #2185 /* ~You will not live to regret those words, fool.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("ULt_Talk","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #2186 /* ~I am impressed. You managed to pass my first legion. It took me several months to amass that force.~ */
  IF ~~ THEN REPLY #2200 /* ~Sorry, stupid. Your shambling cronies didn't even make me break a sweat. You had better have a lot more legions if you're expecting to take me down.~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",2)
Enemy()
~ GOTO 6
  IF ~~ THEN REPLY #2201 /* ~Look, whoever you are, I couldn't care less about your plans for world conquest. However, you and your cohorts are freezing the damned passes. That affects me, so I'm going to have to pound your head in. No offense, "friend."~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",2)
Enemy()
~ GOTO 7
  IF ~~ THEN REPLY #2202 /* ~I have nothing more to say to you.~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",2)
Enemy()
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.2
  SAY #2187 /* ~You will pay for your arrogance, whelp. The Old Enemy will suffer for sending you here.~ */
  IF ~~ THEN REPLY #2203 /* ~The Old Enemy? What are you talking about?~ */ GOTO 8
  IF ~~ THEN REPLY #2204 /* ~Why were you and Lysan freezing the passes?~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #2188 /* ~None taken. However, you are attempting to thwart the will of Talona and our blessed ally, Yxunomei. I cannot allow that to happen. Also, we are *not* freezing the passes. That is the work of the Old Enemy. He and his minions will pay for their centuries of warfare.~ */
  IF ~~ THEN REPLY #2205 /* ~"The Old Enemy"? Who is that?~ */ GOTO 8
  IF ~~ THEN REPLY #2206 /* ~Then why was Lysan helping you?~ */ GOTO 9
  IF ~~ THEN REPLY #2207 /* ~I'm through wasting time with you, listening to your rambling. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0 7.0
  SAY #2189 /* ~Do not involve yourself in this affair. It is an ancient grudge between my worthy ally and her inferior. Now, if you will excuse me, my pets must finish you off. I have a war to plan.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.1 7.1
  SAY #2190 /* ~Lysan? That twit? If she had known the truth of the matter, she never would have allied with us. We don't seek to freeze the dale. We seek to restore it to its proper form—full of life, warmth, and black, black, blood flowing for my goddess.~ */
  IF ~~ THEN REPLY #2208 /* ~Proper form? What are you talking about?~ */ GOTO 10
  IF ~~ THEN REPLY #2209 /* ~Okay, Mistress Crazy. I think I've heard enough. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #2191 /* ~Long ago, before our people lived in this world, it was a steaming jungle, where serpents and other creatures of venom thrived. We seek a return to that time, for the glory of Talona and her allies. Now, I believe I have educated you enough for today. I have business to attend to. Farewell.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("ULt_Talk","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #2192 /* ~Again? I grow tired of feeding you scraps of bone and flesh.~ */
  IF ~~ THEN REPLY #2210 /* ~Little by little, you whiny tramp. If that's how I have to take you apart, so be it.~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",3)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #2211 /* ~I'm tired of being forced to stay in this gods-forsaken dale. We're just about even, I'd say...~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",3)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #2212 /* ~You will pay for your actions, I swear.~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",3)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #2213 /* ~I have nothing more to say to you. Farewell.~ */ DO ~SetGlobal("ULt_Talk","GLOBAL",3)
Enemy()
~ EXIT
END

IF WEIGHT #2 ~  Global("ULt_Talk","GLOBAL",3)
~ THEN BEGIN 12 // from:
  SAY #2193 /* ~You're getting a little closer than I care for. Heed my warning. Turn back. The cold wights are nothing compared to my personal cadre of guardians.~ */
  IF ~~ THEN REPLY #2214 /* ~You're starting to sound like you're... afraid, my dear. Bawk, bawk, bawk!~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #2215 /* ~I'm not afraid of you, necromancer. Bring on your best. We'll see who is the victor.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #2216 /* ~I have nothing more to say to you. Farewell.~ */ DO ~Enemy()
~ EXIT
END
