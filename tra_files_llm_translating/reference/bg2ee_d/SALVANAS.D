// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SALVANAS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SALVANAS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 27 26 19 28 35 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)
Name("Viconia",LastTalkedToBy)~ THEN BEGIN 0 // from:
  SAY #14717 /* ~Hmmmm. I always love a dark, brooding woman. I sense that you have a sensuous nature, my elven beauty...~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14719 /* ~Indeed? Perhaps we could... find someplace more private and discuss the things we have in common...?~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 9
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14721 /* ~I'd be willing to die if that is what it took to partake of your swarthy lust, my dear...~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 10
END

IF WEIGHT #6 /* Triggers after states #: 27 26 19 28 35 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)
Name("Nalia",LastTalkedToBy)~ THEN BEGIN 3 // from:
  SAY #14723 /* ~Why, hello there, my sweet one. Come here often?~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 118
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14727 /* ~And I have always watched you, dear Nalia... my heart burning with an ache that I cannot quench...~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 119
END

IF ~~ THEN BEGIN 5 // from:
  SAY #19749 /* ~You wound me, my dear... my heart beats only for you...~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 120
END

IF WEIGHT #7 /* Triggers after states #: 27 26 19 28 35 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)
Name("Jaheira",LastTalkedToBy)~ THEN BEGIN 6 // from:
  SAY #24796 /* ~Ah, I sense you have an earthy wisdom about you, my sweet elf. I find that most sensual.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 230
END

IF ~~ THEN BEGIN 7 // from:
  SAY #24801 /* ~Ah, such passion! You set me on fire with your words... and with your lovely body as well...~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 231
END

IF ~~ THEN BEGIN 8 // from:
  SAY #24803 /* ~Well... er, no, not really...~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 232
END

IF WEIGHT #8 /* Triggers after states #: 27 26 19 28 35 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)
Name("Mazzy",LastTalkedToBy)~ THEN BEGIN 9 // from:
  SAY #24805 /* ~Ah, my little chestnut, we meet again!~ */
  IF ~~ THEN DO ~SetGlobal("salvanasmazzy","AR0406",1)~ EXTERN ~MAZZYJ~ 74
END

IF ~~ THEN BEGIN 10 // from:
  SAY #24807 /* ~Are you not glad to see me again, my lovely diminutive one? I have burned to lay eyes upon you for so long...~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 75
END

IF ~~ THEN BEGIN 11 // from:
  SAY #24809 /* ~But Salvanas aches to hear your every word, my sweet... even if they are cruel and punishing...~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 76
END

IF WEIGHT #9 /* Triggers after states #: 27 26 19 28 35 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)
Name("Aerie",LastTalkedToBy)~ THEN BEGIN 12 // from:
  SAY #24811 /* ~Hello, my pretty dove. I am Salvanas... and I am so pleased that my gaze has chanced to fall upon you...~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 22
END

IF ~~ THEN BEGIN 13 // from:
  SAY #24813 /* ~But of course I am talking to you... your skin is so pale, your gaze so innocent, and your hips so rounded... I burn with sudden, aching desire!~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 23
END

IF ~~ THEN BEGIN 14 // from:
  SAY #24815 /* ~But I am helpless but to reach out for you, my dove. Your beauty calls to me, stirs my passions within me!~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 24
END

IF WEIGHT #10 /* Triggers after states #: 27 26 19 28 35 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)
Name("Edwin",LastTalkedToBy)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 15 // from:
  SAY #24817 /* ~Ahhh... I have not seen you here before, lovely creature. How do you do?~ */
  IF ~~ THEN EXTERN ~EDWINJ~ 183
END

IF ~~ THEN BEGIN 16 // from:
  SAY #24821 /* ~Ah, yes... the eel... I slither about your loveliness because you draw me to you. You... with your dark lashes and your come-hither eyes...~ */
  IF ~~ THEN EXTERN ~EDWINJ~ 184
END

IF ~~ THEN BEGIN 17 // from:
  SAY #24823 /* ~Salvanas understands you. He hears your words, and he feels your passion. Your fire ignites my own, my sweet... Come to me...~ */
  IF ~~ THEN EXTERN ~EDWINJ~ 185
END

IF ~~ THEN BEGIN 18 // from:
  SAY #24825 /* ~Nothing could keep me away from your exotic grace... those hands... those lips... that throat... that, er, Adam's apple?~ */
  IF ~~ THEN EXTERN ~EDWINJ~ 186
END

IF WEIGHT #2 /* Triggers after states #: 28 35 even though they appear after this state */
~Gender(LastTalkedToBy,MALE)
RandomNum(3,1)~ THEN BEGIN 19 // from:
  SAY #24828 /* ~Hmm...? Ah, my apologies. I was distracted by the posterior of a most lovely woman over yonder.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 27 26 28 35 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)
Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 20 // from:
  SAY #25142 /* ~Ahhh... hello, my dear lady. You do look so... delicious... that the mere thought of wrapping my tongue around you enflames my mind with feelings of desire...~ */
  IF ~~ THEN REPLY #25143 /* ~That's a cute line, but I'm hardly interested. Go away.~ */ GOTO 21
  IF ~~ THEN REPLY #25144 /* ~Who are you and what do you want?~ */ GOTO 22
  IF ~~ THEN REPLY #25145 /* ~Really? Hmmm... I am having thoughts very much along those lines myself...~ */ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #25146 /* ~You wound me, my darling cub! I only wish to gorge myself on your beauty, to sate myself on your divine presence!~ */
  IF ~~ THEN REPLY #25147 /* ~Oh, brother. I told you to go away, and I meant it.~ */ GOTO 24
  IF ~~ THEN REPLY #25148 /* ~Just who are you, anyway?~ */ GOTO 22
  IF ~~ THEN REPLY #25149 /* ~My, that is quite the line... I feel myself getting warm and tingly all over...~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 20.1 21.1
  SAY #25150 /* ~My name is Salvanas di Riyos, and all I want is to be entwined by your arms in the embrace of sweet passion for a fortnight...~ */
  IF ~~ THEN REPLY #25163 /* ~All right, that's enough. Now go away.~ */ GOTO 24
  IF ~~ THEN REPLY #25167 /* ~Oh? That doesn't sound like such a bad idea... I'm thinking I wouldn't mind that myself...~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 20.2 21.2 22.1
  SAY #25172 /* ~You are? I mean... your enthusiasm makes my head simply swim with giddy relief. I am awash in the ocean of your eyes, drowning in your field of dreams...~ */
  IF ~~ THEN REPLY #25177 /* ~Now you're just making me ill. Go away before I do something to alter your bodily functions.~ */ GOTO 24
  IF ~~ THEN REPLY #25175 /* ~Oooo, all right, then... just let me go and rent one of the inn's rooms. Prepare yourself for a night of pure passion that you'll not soon forget!~ */ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 21.0 22.0 23.0
  SAY #25178 /* ~It saddens me, but if it must be so, I shall worship my goddess from afar! Farewell, my goddess!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #25183 /* ~Prepare...? Really? You... um... want to get a room here? Well, I... I... I think I hear my captain calling! Yes, my captain! COMING, CAPTAIN!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 28 35 even though they appear after this state */
~Gender(LastTalkedToBy,MALE)
RandomNum(3,2)~ THEN BEGIN 26 // from:
  SAY #47114 /* ~Err... yes. Hello. My name be Salvanas... you would not have any sensuously beautiful female companions I might become familiar with, hmmm?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 28 35 even though they appear after this state */
~Gender(LastTalkedToBy,MALE)
RandomNum(3,3)~ THEN BEGIN 27 // from:
  SAY #47115 /* ~I am Salvanas, conqueror of women and renowned around Faerûn for my skill at love... but obviously, you and I have nothing further to say to one another, I am sure.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 35 even though they appear after this state */
~  !InPartySlot(LastTalkedToBy,0)
Name("hexxat",LastTalkedToBy)
~ THEN BEGIN 28 // from:
  SAY #98247 /* ~I've a weakness for dusky skin, darling. Chult is a hot place, and its daughters carry that heat in their veins.~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 263
END

IF ~~ THEN BEGIN 29 // from:
  SAY #98249 /* ~Do not deny your passion, my exotic flower—~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 264
END

IF ~~ THEN BEGIN 30 // from:
  SAY #98251 /* ~—we are meant to be together as one, our limbs intertwined, our sweating bodies pressed close to one another...~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 265
END

IF ~~ THEN BEGIN 31 // from:
  SAY #98253 /* ~Now you're talk— Wait, did you say blood?~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 266
END

IF ~~ THEN BEGIN 32 // from:
  SAY #98255 /* ~You speak metaphorically, of course—~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 267
END

IF ~~ THEN BEGIN 33 // from:
  SAY #98257 /* ~And I would be a metaphorical delicacy for you, I am sure. But such an action could... kill the mood.~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 268
END

IF ~~ THEN BEGIN 34 // from:
  SAY #98259 /* ~Er, no. No, I don't think so. Excuse me, madam.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  !InPartySlot(LastTalkedToBy,0)
Name("neera",LastTalkedToBy)
~ THEN BEGIN 35 // from:
  SAY #98420 /* ~What sweet treat do we have here, then?~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 433
END

IF ~~ THEN BEGIN 36 // from:
  SAY #98421 /* ~What else could there be, dearest one? My eyes are blind to all but you. Your fiery eyes, your full red lips, your... unique hair. I am entranced.~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 434
END

IF ~~ THEN BEGIN 37 // from:
  SAY #98422 /* ~Isn't it obvious? I cannot tear my eyes away.~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 435
END
