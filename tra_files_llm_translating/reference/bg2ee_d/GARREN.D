// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GARREN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GARREN~

IF ~  Global("DomainPaladinBattle","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #6361 /* ~What goes on here? I've seen many a strange thing in my time, but the events of the past few moments tops them all. Who are you that can change shape so readily, and why have you slain these beasts that become men?~ [GARREN02] */
  IF ~~ THEN REPLY #6362 /* ~My name is <CHARNAME>. What do you imply, friend? What did you see?~ */ DO ~SetGlobal("DomainPaladinBattle","GLOBAL",2)
~ GOTO 1
  IF ~  !IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
~ THEN REPLY #58649 /* ~It appears that I have been tricked into killing these knights!~ */ DO ~SetGlobal("DomainPaladinBattle","GLOBAL",2)
~ GOTO 2
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN REPLY #6364 /* ~It appears that I have been tricked into killing these knights!~ */ DO ~SetGlobal("DomainPaladinBattle","GLOBAL",2)
~ GOTO 2
  IF ~  !IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Keldorn")
~ THEN REPLY #48562 /* ~It appears that I have been tricked into killing these knights!~ */ DO ~SetGlobal("DomainPaladinBattle","GLOBAL",2)
~ EXTERN ~KELDORJ~ 102
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #6373 /* ~I wonder if I saw what I think I saw. You were all ogres fighting, yet deaths yielded human bodies. Now there are no monsters, only you and these slain knights. ~ */
  IF ~  !IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
~ THEN REPLY #58645 /* ~It appears that I have been tricked into killing these knights!~ */ GOTO 2
  IF ~  !IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
~ THEN REPLY #58646 /* ~You must excuse me if I do not accept your version of the events. Are you mad?~ */ GOTO 3
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN REPLY #6374 /* ~It appears that I have been tricked into killing these knights!~ */ GOTO 2
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN REPLY #6375 /* ~You must excuse me if I do not accept your version of the events. Are you mad?~ */ EXTERN ~ANOMENJ~ 6
  IF ~  !IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Keldorn")
~ THEN REPLY #48563 /* ~It appears that I have been tricked into killing these knights!~ */ EXTERN ~KELDORJ~ 102
  IF ~  !IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Keldorn")
~ THEN REPLY #48570 /* ~You must excuse me if I do not accept your version of the events. Are you mad?~ */ EXTERN ~KELDORJ~ 104
  IF ~~ THEN REPLY #33754 /* ~Your eyes are mistaken! Monsters I killed, not knights!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2 1.0 1.2
  SAY #6376 /* ~That is the conclusion I've come to, though the priests of Helm will not believe what has happened. They will seek justice, and only your heads will suffice.~ */
  IF ~~ THEN REPLY #6377 /* ~That is dire news indeed. What do you suggest that we do?~ */ GOTO 7
  IF ~~ THEN REPLY #6378 /* ~You are merely a nameless observer. I've no cause to believe you.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.6 4.0 6.1
  SAY #6388 /* ~Despite your manner, I have sympathy. You were tricked, and I doubt the priests of Helm will believe it. They will seek justice, and only your heads will suffice.~ */
  IF ~~ THEN REPLY #6389 /* ~That is dire news indeed. What do you suggest that we do?~ */ GOTO 7
  IF ~~ THEN REPLY #6390 /* ~You are merely a nameless observer. I've no cause to believe you.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from:
  SAY #6391 /* ~You should listen to your friend. I suspect that I might be your only hope for getting out of this with your honor restored and your head on your shoulders.~ */
  IF ~~ THEN REPLY #6398 /* ~Very well. I shall hear what you have to say.~ */ GOTO 3
  IF ~~ THEN REPLY #6399 /* ~I will not listen to either of you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1 7.1
  SAY #6400 /* ~Do as you wish, but understand, however, that the Most Noble Order of the Radiant Heart will alert authorities in the region and you will be arrested or killed.~ */
  IF ~  Gender(Player1,MALE)
~ THEN GOTO 9
  IF ~  Gender(Player1,FEMALE)
~ THEN GOTO 27
END

IF ~~ THEN BEGIN 6 // from: 2.1 3.1
  SAY #6401 /* ~I am Garren Windspear, once lord of this land. I have dealt with the Radiant Heart over the years, and I can tell you that they will seek your arrest or death.~ */
  IF ~~ THEN REPLY #6412 /* ~This is dire news indeed. What do you suggest that I do?~ */ GOTO 7
  IF ~  !IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
~ THEN REPLY #58655 /* ~I do not believe you.~ */ GOTO 3
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN REPLY #6413 /* ~I do not believe you.~ */ EXTERN ~ANOMENJ~ 6
  IF ~  !IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Keldorn")
~ THEN REPLY #48571 /* ~I do not believe you.~ */ EXTERN ~KELDORJ~ 104
END

IF ~~ THEN BEGIN 7 // from: 2.0 3.0 6.0
  SAY #6414 /* ~I suggest that you take sanctuary with me until you can discover how this unfortunate event came to pass.~ */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #6415 /* ~I shall be honored to accept your hospitality.~ */ GOTO 8
  IF ~~ THEN REPLY #6416 /* ~I do not need your charity.~ */ GOTO 5
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #34095 /* ~I shall be honored to accept your hospitality.~ */ GOTO 28
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #6430 /* ~Follow behind me. My cabin is but a short distance south of here. I will meet you there.~ */
  IF ~~ THEN DO ~SetGlobal("FollowedGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #11872 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. They wore illusions that masked them, disguising them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise. I have accepted his offer of shelter at his cabin, a short distance south of where the killings took place.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.0
  SAY #33765 /* ~When you return, and I have no doubt that you will, you may find me at my cabin to the south. I am Garren Windspear, once lord of this region. Good luck.~ */
  IF ~  !IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXTERN ~JAHEIRAJ~ 359
  IF ~  !IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Viconia")
~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXTERN ~VICONIJ~ 40
  IF ~  !IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Yoshimo")
~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXTERN ~YOSHJ~ 44
END

IF ~  AreaCheck("AR1204")
NumberOfTimesTalkedTo(1)
Global("Kidnap","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #34016 /* ~Ahh, you have arrived. I thought you might. Best that you learn all you can of your situation before you go off getting killed. You have been cruelly tricked.~ [GARREN06] */
  IF ~  !Kit(Player1,Blackguard)
Class(Player1,PALADIN)
~ THEN REPLY #34051 /* ~My honor is tainted by this disgrace. I must redeem myself in the eyes of my god.~ */ GOTO 11
  IF ~~ THEN REPLY #34052 /* ~Your kindness is welcome. How did you come to happen by when you did?~ */ GOTO 12
  IF ~~ THEN REPLY #34053 /* ~This slandering of my reputation is unbearable. You cannot know my pain.~ */ GOTO 13
  IF ~~ THEN REPLY #34054 /* ~I will destroy whoever has done this to me. They will not survive my anger!~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #34055 /* ~I'm sure you will have your chance. Take heart that you are not the first to have your name unfairly maligned. I too have been through such circumstance.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #34056 /* ~You are not the first to suffer because of falsehoods and trickery. I have undergone the same, though my trial was less bloody.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #34057 /* ~I can. Do not think yourself alone in this, for I have weathered similar trials. Our situations are similar, yours and mine.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 10.3
  SAY #34058 /* ~Save your rage until you know your target, or it will eat you up inside. I know this all to well, for I have suffered similar pains.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 11.0 12.0 13.0 14.0
  SAY #34059 /* ~I was once lord of this land and had many holds across the heart of Amn. Taken from me, it was. It was almost overnight, and I still bear the scars in my dreams.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #34060 /* ~I am content now, having found solace in the quiet of the wood, but I will forevermore curse the name of Lord Jierdan Firkraag.~ */
  IF ~~ THEN REPLY #34061 /* ~I know this name. It was he that bid me rid his land of its ogre menace.~ */ GOTO 17
  IF ~~ THEN REPLY #34062 /* ~Firkraag! Then it was he who plotted my downfall! He was the one who hired me!~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #34063 /* ~It is true to his style, organizing an elaborate plot to discredit a rival. I do not understand why he would target you, however. My case was obvious.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #34064 /* ~He sought my lands, so he discredited me. There were missing people only he could find, banditry only he could stop. Solutions to problems I am sure he caused.~ */
  IF ~  !IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Yoshimo")
~ THEN GOTO 19
  IF ~  IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 232
  IF ~  !IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 45
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #34065 /* ~In the end, my properties were razed in a single night. The people lost faith in me, and my influence crumbled. Now, it would seem, he has targeted you.~ */
  IF ~~ THEN REPLY #34066 /* ~So he undermined your barony, but why would he come after me?~ */ GOTO 20
  IF ~~ THEN REPLY #34067 /* ~He sounds like a right evil monster, and I will seek his end for these crimes!~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #34068 /* ~I do not know. Perhaps you slighted him in some way, without even knowing. He seems quite single-minded in his purposes. ~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 19.1
  SAY #34069 /* ~This is mere speculation, but perhaps you slighted him in some way, without even knowing. He seems very single-minded in his grudges.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 20.0 21.0
  SAY #34071 /* ~What I do know is that he is not the worst of your worries. The Most Noble Order of the Radiant Heart will seek your death if something is not done quickly.~ */
  IF ~  !IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
~ THEN GOTO 23
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 184
  IF ~  !IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 106
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #34072 /* ~I have friends among the Order. I will speak with them as quickly as possible. Perhaps I can persuade them to look on you with mercy. I can but try.~ */
  IF ~~ THEN REPLY #34073 /* ~I thank you for this. You are most kind.~ */ GOTO 24
  IF ~~ THEN REPLY #34074 /* ~Your efforts are appreciated, but I cannot pay you for this service.~ */ GOTO 25
  IF ~~ THEN REPLY #34075 /* ~How do I know you won't turn me in? You might use me as leverage to regain status.~ */ GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #34076 /* ~It is not a problem. I have found peace where I am, but any enemy of Lord Jierdan's is a friend of mine. Make my home yours until I return with good news.~ */
  IF ~~ THEN DO ~SetGlobal("DomainPaladinBattle","GLOBAL",3)
~ UNSOLVED_JOURNAL #5833 /* ~Journey to the Windspear Hills

My current predicament seems to have been caused by Jierdan Firkraag, the very man who hired me to kill the ogres in the first place. He also engineered Garren's downfall. Why Firkraag would target me even Garren does not know, but Garren offered to go to Athkatla and tell the Order of the Radiant Heart of my innocence. We are to make his cabin our haven and home while he is gone.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #34077 /* ~I would not ask for payment. Any enemy of Lord Jierdan's is a friend of mine. I will return as soon as possible. Make my home yours; I won't be long.~ */
  IF ~~ THEN DO ~SetGlobal("DomainPaladinBattle","GLOBAL",3)
~ UNSOLVED_JOURNAL #5833 /* ~Journey to the Windspear Hills

My current predicament seems to have been caused by Jierdan Firkraag, the very man who hired me to kill the ogres in the first place. He also engineered Garren's downfall. Why Firkraag would target me even Garren does not know, but Garren offered to go to Athkatla and tell the Order of the Radiant Heart of my innocence. We are to make his cabin our haven and home while he is gone.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 23.2
  SAY #34078 /* ~I no longer worry about where I was, I have found peace where I am. Worry not, I will return as soon as possible with news. Make my home yours for now.~ */
  IF ~~ THEN DO ~SetGlobal("DomainPaladinBattle","GLOBAL",3)
~ UNSOLVED_JOURNAL #5833 /* ~Journey to the Windspear Hills

My current predicament seems to have been caused by Jierdan Firkraag, the very man who hired me to kill the ogres in the first place. He also engineered Garren's downfall. Why Firkraag would target me even Garren does not know, but Garren offered to go to Athkatla and tell the Order of the Radiant Heart of my innocence. We are to make his cabin our haven and home while he is gone.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 5.1
  SAY #34094 /* ~When you return, and I have no doubt that you will, you may find me at my cabin to the south. I am Garren Windspear, once lord of this region. Good luck.~ */
  IF ~  !IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXTERN ~JAHEIRAJ~ 359
  IF ~  !IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Viconia")
~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXTERN ~VICONIJ~ 40
  IF ~  !IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Yoshimo")
~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #7256 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. Illusions disguised them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise, a man by the name of Garren Windspear.

Garren offered me the sanctuary of his cabin, saying that the Order will no doubt alert authorities across the country. I refused, but he invited me to return should I need to.~ */ EXTERN ~YOSHJ~ 44
END

IF ~~ THEN BEGIN 28 // from: 7.2
  SAY #34096 /* ~Follow behind me. My cabin is but a short distance south of here. I will meet you there.~ */
  IF ~~ THEN DO ~SetGlobal("FollowedGarren","GLOBAL",1)
~ UNSOLVED_JOURNAL #11872 /* ~Journey to the Windspear Hills

It appears I have been tricked into killing a group of paladins. They wore illusions that masked them, disguising them as ogres, and apparently I appeared the same to them. The Most Noble Order of the Radiant Heart will surely take exception to this act, and I have only one witness to the event to say otherwise. I have accepted his offer of shelter at his cabin, a short distance south of where the killings took place.~ */ EXIT
END

IF ~  Global("Kidnap","GLOBAL",1)
~ THEN BEGIN 29 // from:
  SAY #34097 /* ~My son is gone! I left this place in your care! I... no, no, I know it was not you. I know my enemies. Damn Jierdan Firkraag, what is his grief with me?!~ */
  IF ~~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",0)
SetGlobal("FollowedGarren","GLOBAL",0)
~ GOTO 31
END

IF ~  Global("Kidnap","GLOBAL",2)
~ THEN BEGIN 30 // from:
  SAY #34331 /* ~My daughter is gone! I left this place in your care! I... I... no, no, I know it was not you... I know who my enemies are. Damn that Jierdan Firkraag! What is his grief with me?! ~ */
  IF ~~ THEN DO ~SetGlobal("FollowGarren","GLOBAL",0)
SetGlobal("FollowedGarren","GLOBAL",0)
~ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 29.0 30.0
  SAY #34333 /* ~This must end! I cannot live under the shadow, under—his heel!~ [GARREN07] */
  IF ~~ THEN REPLY #34334 /* ~I would see it end as well. I will rescue your child, no matter the risk.~ */ GOTO 32
  IF ~~ THEN REPLY #34335 /* ~I would know what he wishes with me as well! I will seek him for both our sakes!~ */ GOTO 32
  IF ~~ THEN REPLY #34336 /* ~What of your contact in the Radiant Heart? Am I still to be killed?~ */ GOTO 33
END

IF ~~ THEN BEGIN 32 // from: 31.0 31.1 48.0 48.1
  SAY #34338 /* ~I thank you, though I don't know where you will find him. His hooligans prevent searching. I don't know... Perhaps the ruins in the northeast? I don't know...~ */
  IF ~  Global("FollowedGarren","GLOBAL",0)
Global("FollowGarren","GLOBAL",0)
~ THEN REPLY #34342 /* ~I will find your kin, rest assured!~ */ GOTO 35
  IF ~  Global("FollowedGarren","GLOBAL",0)
Global("FollowGarren","GLOBAL",0)
~ THEN REPLY #34343 /* ~I will take vengeance for you as well, no matter where he hides! ~ */ GOTO 36
  IF ~  OR(2)
Global("FollowedGarren","GLOBAL",1)
Global("FollowGarren","GLOBAL",1)
~ THEN REPLY #37349 /* ~I will find your kin, rest assured!~ */ DO ~SetGlobal("FollowGarren","GLOBAL",0)
SetGlobal("FollowedGarren","GLOBAL",0)
~ GOTO 35
  IF ~  OR(2)
Global("FollowedGarren","GLOBAL",1)
Global("FollowGarren","GLOBAL",1)
~ THEN REPLY #37350 /* ~I will take vengeance for you as well, no matter where he hides! ~ */ DO ~SetGlobal("FollowGarren","GLOBAL",0)
SetGlobal("FollowedGarren","GLOBAL",0)
~ GOTO 36
END

IF ~~ THEN BEGIN 33 // from: 31.2 48.2
  SAY #34339 /* ~What? Is that your only concern? My child is taken, and you think only of yourself? Are you sure it was the illusions that dishonored you?~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #34341 /* ~Fine, I shall rescue my family on my own. You are free to walk where you will. My petitions on your "virtue" were answered positively. Enjoy your "honor."~ */
  IF ~  Global("FollowedGarren","GLOBAL",0)
Global("FollowGarren","GLOBAL",0)
~ THEN REPLY #34344 /* ~I will find your child, rest assured. I was just being thorough.~ */ GOTO 37
  IF ~  Global("FollowedGarren","GLOBAL",0)
Global("FollowGarren","GLOBAL",0)
~ THEN REPLY #34345 /* ~My primary goals are own interests. Now I will take vengeance for us both.~ */ GOTO 37
  IF ~  OR(2)
Global("FollowedGarren","GLOBAL",1)
Global("FollowGarren","GLOBAL",1)
~ THEN REPLY #37347 /* ~I will find your child, rest assured. I was just being thorough.~ */ DO ~SetGlobal("FollowGarren","GLOBAL",0)
SetGlobal("FollowedGarren","GLOBAL",0)
~ GOTO 37
  IF ~  OR(2)
Global("FollowedGarren","GLOBAL",1)
Global("FollowGarren","GLOBAL",1)
~ THEN REPLY #37348 /* ~My primary goals are own interests. Now I will take vengeance for us both.~ */ DO ~SetGlobal("FollowGarren","GLOBAL",0)
SetGlobal("FollowedGarren","GLOBAL",0)
~ GOTO 37
END

IF ~~ THEN BEGIN 35 // from: 32.0 32.2
  SAY #34346 /* ~I thank you. You will travel unmolested, for my pleas of your virtue were heard at the Radiant Heart. They demand justice for the slain, so that is your task now.~ */
  IF ~  !IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Jan")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXTERN ~MINSCJ~ 99
  IF ~  !IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Aerie")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXTERN ~AERIEJ~ 57
  IF ~  !IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Jan")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXTERN ~JANJ~ 98
END

IF ~~ THEN BEGIN 36 // from: 32.1 32.3
  SAY #34347 /* ~I just want my child. Oh, you will travel without interference from the Radiant Heart. They demand justice for the slain, and you are to carry it out.~ */
  IF ~  !IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Jan")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXTERN ~MINSCJ~ 99
  IF ~  !IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Aerie")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXTERN ~AERIEJ~ 57
  IF ~  !IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Jan")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXTERN ~JANJ~ 98
END

IF ~~ THEN BEGIN 37 // from: 34.0 34.1 34.2 34.3
  SAY #34348 /* ~I will believe you for now, but only if you return my child to me. Please, help me.~ */
  IF ~  !IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Jan")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXTERN ~MINSCJ~ 99
  IF ~  !IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Aerie")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXTERN ~AERIEJ~ 57
  IF ~  !IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Jan")
~ THEN DO ~SetGlobal("Kidnap","GLOBAL",3)
SetGlobalTimer("ddKidnapTimer","GLOBAL",THREE_DAYS)
~ UNSOLVED_JOURNAL #16548 /* ~Rescue Garren's child from Firkraag

Garren's child has been kidnapped, no doubt by Firkraag's men. Garren has convinced the Most Noble Order of the Radiant Heart of my innocence, so I am free once again to travel without being hounded by paladins bent on vengeance. Garren doesn't know why Firkraag would continue to hound him... nor where his child's kidnappers would have taken their prisoner.~ */ EXTERN ~JANJ~ 98
END

IF ~  Global("Kidnap","GLOBAL",3)
Global("FirkraagDeal","GLOBAL",0)
~ THEN BEGIN 38 // from:
  SAY #34349 /* ~Please rescue my child. I cannot bear to think of what Jierdan Firkraag might do. Please, end this.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("Kidnap","GLOBAL",4)
Dead("firkra02")
Global("NoXpRepeat","LOCALS",0)
~ THEN BEGIN 39 // from:
  SAY #34365 /* ~My heart is free, and I have you to thank. With the creature gone, my lands are free, and the dead that fell before you are avenged. I thank you as they would.~ [GARREN08] */
  IF ~  OR(3)
Global("PlayerHasStronghold","GLOBAL",1)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
~ THEN DO ~EraseJournalEntry(5826)
EraseJournalEntry(5833)
EraseJournalEntry(7085)
EraseJournalEntry(7256)
EraseJournalEntry(11821)
EraseJournalEntry(11872)
EraseJournalEntry(16548)
EraseJournalEntry(16549)
EraseJournalEntry(7167)
SetGlobal("NoXpRepeat","LOCALS",1)
AddXPObject(Player1,44500)
AddXPObject(Player2,44500)
AddXPObject(Player3,44500)
AddXPObject(Player4,44500)
AddXPObject(Player5,44500)
AddXPObject(Player6,44500)
~ SOLVED_JOURNAL #22945 /* ~Garren's child rescued

Garren Windspear's child has been rescued, and the dragon lies dead. Garren thanked me for all that I have done and offered his home as lodgings should I ever be in the Windspear Hills area again.~ */ GOTO 49
  IF ~  !Kit(Player1,Blackguard)
Global("PlayerHasStronghold","GLOBAL",0)
Class(Player1,PALADIN)
~ THEN DO ~EraseJournalEntry(5826)
EraseJournalEntry(5833)
EraseJournalEntry(7085)
EraseJournalEntry(7256)
EraseJournalEntry(11821)
EraseJournalEntry(11872)
EraseJournalEntry(16548)
EraseJournalEntry(16549)
EraseJournalEntry(7167)
SetGlobal("NoXpRepeat","LOCALS",1)
AddXPObject(Player1,44500)
AddXPObject(Player2,44500)
AddXPObject(Player3,44500)
AddXPObject(Player4,44500)
AddXPObject(Player5,44500)
AddXPObject(Player6,44500)
~ SOLVED_JOURNAL #22945 /* ~Garren's child rescued

Garren Windspear's child has been rescued, and the dragon lies dead. Garren thanked me for all that I have done and offered his home as lodgings should I ever be in the Windspear Hills area again.~ */ GOTO 50
END

IF ~  Global("Kidnap","GLOBAL",4)
!Dead("firkra02")
Global("NoXpRepeat","LOCALS",0)
~ THEN BEGIN 40 // from:
  SAY #34366 /* ~Your honor and my child are restored. I thank you. The creature lives; I will not rest easy at night, but I have my child and I could not ask for more than that.~ */
  IF ~  OR(3)
Global("PlayerHasStronghold","GLOBAL",1)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
~ THEN DO ~EraseJournalEntry(5826)
EraseJournalEntry(5833)
EraseJournalEntry(7085)
EraseJournalEntry(7256)
EraseJournalEntry(11821)
EraseJournalEntry(11872)
EraseJournalEntry(16548)
EraseJournalEntry(16549)
EraseJournalEntry(7167)
SetGlobal("NoXpRepeat","LOCALS",1)
AddXPObject(Player1,44500)
AddXPObject(Player2,44500)
AddXPObject(Player3,44500)
AddXPObject(Player4,44500)
AddXPObject(Player5,44500)
AddXPObject(Player6,44500)
~ SOLVED_JOURNAL #7163 /* ~Garren's child rescued

Though Firkraag remains alive, Garren Windspear was thankful for the safe return of his child. The dragon is likely done with me, at least for now, and hopefully he will leave Garren alone as well. Garren offered me lodgings at his cabin should I ever be in the Windspear Hills area again.~ */ GOTO 49
  IF ~  !Kit(Player1,Blackguard)
Global("PlayerHasStronghold","GLOBAL",0)
Class(Player1,PALADIN)
~ THEN DO ~EraseJournalEntry(5826)
EraseJournalEntry(5833)
EraseJournalEntry(7085)
EraseJournalEntry(7256)
EraseJournalEntry(11821)
EraseJournalEntry(11872)
EraseJournalEntry(16548)
EraseJournalEntry(16549)
EraseJournalEntry(7167)
SetGlobal("NoXpRepeat","LOCALS",1)
AddXPObject(Player1,44500)
AddXPObject(Player2,44500)
AddXPObject(Player3,44500)
AddXPObject(Player4,44500)
AddXPObject(Player5,44500)
AddXPObject(Player6,44500)
~ SOLVED_JOURNAL #7163 /* ~Garren's child rescued

Though Firkraag remains alive, Garren Windspear was thankful for the safe return of his child. The dragon is likely done with me, at least for now, and hopefully he will leave Garren alone as well. Garren offered me lodgings at his cabin should I ever be in the Windspear Hills area again.~ */ GOTO 50
END

IF ~  Dead("firkra02")
OR(3)
Dead("garkid01")
Dead("garkid02")
Global("FirkraagDeal","GLOBAL",2)
Global("NoXpRepeat","LOCALS",0)
~ THEN BEGIN 41 // from:
  SAY #34367 /* ~What of my child? What has happened?~ */
  IF ~~ THEN REPLY #34369 /* ~Well, it's like this. Jierdan was a dragon. He is now dead. Sadly, so is your child.~ */ DO ~SetGlobal("NoXpRepeat","LOCALS",1)
~ GOTO 44
  IF ~~ THEN REPLY #34370 /* ~I... uh... sorta got your child killed. My bad.~ */ DO ~SetGlobal("NoXpRepeat","LOCALS",1)
~ GOTO 44
  IF ~~ THEN REPLY #34371 /* ~I freed this land from a great and terrible menace! Oh, and your child is dead.~ */ DO ~SetGlobal("NoXpRepeat","LOCALS",1)
~ GOTO 44
END

IF ~  !Dead("firkra02")
OR(3)
Dead("garkid01")
Dead("garkid02")
Global("FirkraagDeal","GLOBAL",2)
Global("NoXpRepeat","LOCALS",0)
~ THEN BEGIN 42 // from:
  SAY #34368 /* ~How goes your search? What has happened?~ */
  IF ~~ THEN REPLY #34373 /* ~Actually, Lord Jierdan is a dragon, and your child is dead.~ */ DO ~SetGlobal("NoXpRepeat","LOCALS",1)
~ GOTO 43
  IF ~~ THEN REPLY #34374 /* ~I got your kid killed. Jierdan is still alive as well. Sorry.~ */ DO ~SetGlobal("NoXpRepeat","LOCALS",1)
~ GOTO 43
  IF ~~ THEN REPLY #34375 /* ~Ehh, all gone to hell in handbasket. Your child is dead, and the villain lives.~ */ DO ~SetGlobal("NoXpRepeat","LOCALS",1)
~ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.1 42.2
  SAY #34372 /* ~What kind of end is this?! Get out! Get out! I... I cannot remain here—I must leave! Why do the gods torment me so?!~ */
  IF ~~ THEN DO ~EraseJournalEntry(5826)
EraseJournalEntry(5833)
EraseJournalEntry(7085)
EraseJournalEntry(7256)
EraseJournalEntry(11821)
EraseJournalEntry(11872)
EraseJournalEntry(16548)
EraseJournalEntry(16549)
EraseJournalEntry(7167)
EscapeArea()
~ SOLVED_JOURNAL #6597 /* ~Garren's child dead

Garren Windspear is inconsolable and furious. His child is dead, and the lord who tormented him is revealed to be an immensely powerful evil dragon. I can do nothing for him, despite all that he did for me after the death of the paladins. ~ */ EXIT
END

IF ~~ THEN BEGIN 44 // from: 41.0 41.1 41.2
  SAY #34376 /* ~I rejoice at Jierdan's death, but... but what kind of end is this if the child dies? I ask you... I... I must go. P-please... excuse me...~ */
  IF ~~ THEN DO ~EraseJournalEntry(5826)
EraseJournalEntry(5833)
EraseJournalEntry(7085)
EraseJournalEntry(7256)
EraseJournalEntry(11821)
EraseJournalEntry(11872)
EraseJournalEntry(16548)
EraseJournalEntry(16549)
EraseJournalEntry(7167)
EscapeArea()
~ SOLVED_JOURNAL #7166 /* ~Garren's child dead

While Firkraag may be dead, nothing meant more to Garren Windspear than the safety of his child. The defeat of his enemy means little to him now that his child is gone. There is nothing I can do, despite all he has done for me.~ */ EXIT
END

IF ~  AreaCheck("ar1200")
Global("GarTrig","GLOBAL",1)
OR(2)
Global("FollowedGarren","GLOBAL",1)
Global("FollowGarren","GLOBAL",1)
~ THEN BEGIN 45 // from:
  SAY #37339 /* ~Wait! Wait! Please, oh, please, you are my only hope in this matter!~ */
  IF ~  Gender(Player1,MALE)
~ THEN DO ~ActionOverride("firban01",DestroySelf())
ActionOverride("firban02",DestroySelf())
ActionOverride("firban03",DestroySelf())
ActionOverride("firban04",DestroySelf())
ActionOverride("firban05",DestroySelf())
ActionOverride("garjum",DestroySelf())
SetGlobal("DomainPaladinBattle","GLOBAL",5)
~ GOTO 46
  IF ~  Gender(Player1,FEMALE)
~ THEN DO ~ActionOverride("firban01",DestroySelf())
ActionOverride("firban02",DestroySelf())
ActionOverride("firban03",DestroySelf())
ActionOverride("firban04",DestroySelf())
ActionOverride("firban05",DestroySelf())
ActionOverride("garjum",DestroySelf())
SetGlobal("DomainPaladinBattle","GLOBAL",5)
~ GOTO 47
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #37340 /* ~My daughter, she is gone! She was home when I left, and now she is gone! There is debris about my home, and this note was there... and there is blood!~ */
  IF ~~ THEN DO ~GiveItemCreate("misc6u",[PC],0,0,0)
~ GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 45.1
  SAY #37341 /* ~My son, he is gone! He was there when I left, but now... This note was at the scene, and there is debris about my home and... and there is blood!~ */
  IF ~~ THEN DO ~GiveItemCreate("misc6u",[PC],0,0,0)
~ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 46.0 47.0
  SAY #37342 /* ~I had... left to speak with the Radiant Heart on your behalf, and when I returned I... I knew you were worth helping but... what am I to do?~ */
  IF ~~ THEN REPLY #37343 /* ~I would see it end as well. I will rescue your child, no matter the risk.~ */ GOTO 32
  IF ~~ THEN REPLY #37344 /* ~I would know what he wishes with me as well! I will seek him for both our sakes!~ */ GOTO 32
  IF ~~ THEN REPLY #37345 /* ~What of your contact in the Radiant Heart? Am I still to be killed?~ */ GOTO 33
END

IF ~~ THEN BEGIN 49 // from: 39.0 40.0
  SAY #40629 /* ~You have been a stranger's hero throughout all of this. I thank you with my blessings, and I offer safe lodgings if ever you return this way. Thank you.~ */
  IF ~~ THEN REPLY #42380 /* ~Before I go, I was wondering if I might ask a question of you?~ */ GOTO 53
  IF ~~ THEN REPLY #42381 /* ~You're welcome. I shall take my leave of you now.~ */ GOTO 52
END

IF ~~ THEN BEGIN 50 // from: 39.1 40.1
  SAY #40630 /* ~You have shown great compassion placing yourself in danger for my sake. I have no reward to offer that would suffice. Perhaps I can grant a service instead.~ */
  IF ~  FallenPaladin(Player1)
~ THEN DO ~ActionOverride(Player1,RegainPaladinHood())
~ GOTO 51
  IF ~  !FallenPaladin(Player1)
~ THEN GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0 50.1
  SAY #40632 /* ~Go to the Most Noble Order of the Radiant Heart. Speak with the prelate. I have no doubt they would gladly accept you into the Order, if you are willing.~ */
  IF ~~ THEN REPLY #42382 /* ~Before I go, I was wondering if I might ask a question of you?~ */ DO ~SetGlobal("HelpedGarren","GLOBAL",1)
~ GOTO 53
  IF ~~ THEN REPLY #42383 /* ~You're welcome. I shall take my leave of you now.~ */ DO ~SetGlobal("HelpedGarren","GLOBAL",1)
~ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 49.1 51.1 53.2 57.1 58.1
  SAY #42384 /* ~Then I wish you well. Safe journeys to you, my friend.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 53 // from: 49.0 51.0
  SAY #42385 /* ~Certainly. Any information I have I would be glad to provide.~ */
  IF ~  GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42386 /* ~I am searching for an old friend of mine who is being held hostage by the Cowled Wizards. Do you know of them?~ */ GOTO 54
  IF ~~ THEN REPLY #42387 /* ~Do you know anything about a wizard named Irenicus?~ */ GOTO 58
  IF ~~ THEN REPLY #42388 /* ~Hmm. Perhaps I will just be on my way.~ */ GOTO 52
END

IF ~~ THEN BEGIN 54 // from: 53.0 58.0
  SAY #42389 /* ~I know only very little about the Cowled Wizards, as does anyone. They are a powerful and secretive group that operates with the approval of the Amnian council.~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #42390 /* ~But that is probably not news to you. If you seek to recover your friend, I doubt they will hand her over gladly. You will need to operate against them.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #42391 /* ~All I can suggest is that you go to one of the other powerful organizations in Amn. Exactly who that would be, I don't know.~ */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #42392 /* ~But my suggestion is all the information I can provide. I am sorry if it is nothing you do not already know.~ */
  IF ~~ THEN REPLY #42393 /* ~Do you know anything about a wizard named Irenicus?~ */ GOTO 58
  IF ~~ THEN REPLY #42394 /* ~Then I shall be on my way, thank you.~ */ GOTO 52
END

IF ~~ THEN BEGIN 58 // from: 53.1 57.0
  SAY #42395 /* ~The name does not sound familiar. Is this one of the Cowled Wizards? I'm sorry, but I cannot help you with this.~ */
  IF ~  GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42396 /* ~I am searching for an old friend of mine who is being held hostage by the Cowled Wizards. Do you know of them?~ */ GOTO 54
  IF ~~ THEN REPLY #42397 /* ~Then I shall be on my way, thanks.~ */ GOTO 52
END

IF ~  Global("Kidnap","GLOBAL",3)
Global("FirkraagDeal","GLOBAL",1)
~ THEN BEGIN 59 // from:
  SAY #49313 /* ~Have you found my child yet?~ */
  IF ~~ THEN REPLY #49314 /* ~Your child is dead. Firkraag has won. Give me the deed to the land, Garren. Your life is finished.~ */ GOTO 60
  IF ~~ THEN REPLY #49315 /* ~I care not for your child. I have come for the deed to your land. Firkraag will have it, or you will die.~ */ GOTO 61
END

IF ~~ THEN BEGIN 60 // from: 59.0 61.0 61.1
  SAY #49316 /* ~You are a monster! Evil fits you like a serpent's skin. I will back away no longer! Die, traitor!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #49476 /* ~Retrieving the deed for the Windspear Hills

I have obtained the Windspear deed from Garren, although he did not offer it willingly. I need only to return it to Firkraag in his lair and obtain my reward.~ */ EXIT
END

IF ~~ THEN BEGIN 61 // from: 59.1
  SAY #49317 /* ~You have betrayed me for profit? Is there no justice left in this world?~ */
  IF ~~ THEN REPLY #49318 /* ~Give me the deed, Garren, or die. I care not which path you choose.~ */ GOTO 60
  IF ~~ THEN REPLY #49319 /* ~The only justice left is that which one's strength gives them. Justice is not for the weak like you.~ */ GOTO 60
END

IF ~  True()
~ THEN BEGIN 62 // from:
  SAY #58227 /* ~This matter has weighed heavily upon me, I fear. Thank you for your efforts in all things.~ */
  IF ~~ THEN EXIT
END
