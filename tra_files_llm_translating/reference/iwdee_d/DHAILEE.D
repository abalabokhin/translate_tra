// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHAILEE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHAILEE~

IF ~  Global("Talk_Hailee","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21877 /* ~Help! Help me, please... my brother and I were playing, and he fell down the well! I think he's hurt!~ */
  IF ~~ THEN REPLY #22378 /* ~Calm yourself, girl... what's your name?~ */ DO ~SetGlobal("Know_Hailee","GLOBAL",1)
SetGlobal("Hailee_Joke","GLOBAL",1)
SetGlobal("Talk_Hailee","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #22379 /* ~He fell down the well? What happened?~ */ DO ~SetGlobal("Know_Hailee","GLOBAL",1)
SetGlobal("Hailee_Joke","GLOBAL",1)
SetGlobal("Talk_Hailee","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #22380 /* ~Stop your crying, girl, and tell me how this happened.~ */ DO ~SetGlobal("Know_Hailee","GLOBAL",1)
SetGlobal("Hailee_Joke","GLOBAL",1)
SetGlobal("Talk_Hailee","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #22381 /* ~Muh... muh... my name's Hailee Dunn. I... I... dared my brother to climb down the well, and h-h-he did... but he slipped, and I heard him fall... please, help him!~ */
  IF ~~ THEN REPLY #22382 /* ~I have no rope... I shall see if I can get help at once.~ */ GOTO 2
  IF ~~ THEN REPLY #22383 /* ~That well looks too narrow for me to climb down... perhaps I could lower you down to get your brother.~ */ GOTO 4
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #22384 /* ~No... I think he and you have learned a valuable lesson this day, little one. Climbing is for spiders, not children.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 4.1 6.1
  SAY #22385 /* ~My father has some rope! He can get my brother out!~ */
  IF ~  Global("Know_Tybald","GLOBAL",1)
~ THEN REPLY #22386 /* ~Tybald? I'll go get him at once.~ */ DO ~AddJournalEntry(34107,QUEST)
~ EXIT
  IF ~  Global("Know_Tybald","GLOBAL",0)
~ THEN REPLY #22387 /* ~Your father? Which house is his?~ */ DO ~AddJournalEntry(34107,QUEST)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1 8.1
  SAY #22388 /* ~It's on the far north side of town, in the eastern corner—next to the woods! Please... hurry!~ */
  IF ~~ THEN REPLY #22389 /* ~I'm off. I shall return quickly, Hailee. Stay with your brother.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #22390 /* ~NO! Please, no, it's really dark down there, an... an... and...~ */
  IF ~~ THEN REPLY #22392 /* ~It is silent in the well. Why does not your brother cry out for aid, Hailee?~ */ GOTO 6
  IF ~~ THEN REPLY #22391 /* ~Then I will run and fetch some rope. Fear not, I will save your brother.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #22393 /* ~But... my... brother... he fell down the well... and...~ */
  IF ~~ THEN REPLY #22394 /* ~Is that why the well is silent of his cries and why you stand here waiting for strangers to wander by rather than run for help? Do you think me a fool, Hailee Dunn?~ */ GOTO 6
  IF ~~ THEN REPLY #22395 /* ~Yes, you said that already... dispense with your lamia's tears, Hailee. I am in no mood for a child's trickery.~ */ DO ~SetGlobal("Hailee_Joke","GLOBAL",4)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18525)
AddJournalEntry(34106,INFO)
~ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #22398 /* ~I... I... think he's hurt so bad he can't speak... after he fell, he cried out, buh... buh... but I haven't heard him in a while...~ */
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #22399 /* ~Your ability to spin a tale amuses me, Hailee. Pray continue.~ */ DO ~SetGlobal("Hailee_Joke","GLOBAL",4)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18525)
AddJournalEntry(34106,INFO)
~ GOTO 7
  IF ~~ THEN REPLY #22391 /* ~Then I will run and fetch some rope. Fear not, I will save your brother.~ */ GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.0
  SAY #22401 /* ~I... but my broth... oh, you're no fun! You're as dumb and boring as the rest of this *stupid* town!~ */
  IF ~~ THEN REPLY #22402 /* ~I think a young girl could find more amusement in playing pitch pebble or old man's crutch than telling tales to strangers.~ */ GOTO 11
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #22403 /* ~Oh, your words tear my heart to shreds, Hailee. Go tell your sad little lies to your brothers and sisters.~ */ GOTO 12
END

IF ~  GlobalGT("Talk_Hailee","GLOBAL",0)
GlobalLT("Hailee_Joke","GLOBAL",4)
~ THEN BEGIN 8 // from:
  SAY #22404 /* ~Um... Did you find father?~ */
  IF ~  GlobalLT("Hailee_Joke","GLOBAL",2)
~ THEN REPLY #22405 /* ~No, I'm still looking, Hailee. Stay with your brother.~ */ EXIT
  IF ~  GlobalLT("Hailee_Joke","GLOBAL",2)
~ THEN REPLY #22406 /* ~Where did you say your father's house was again?~ */ GOTO 3
  IF ~  Global("Hailee_Joke","GLOBAL",2)
~ THEN REPLY #22407 /* ~Yes, I did... and he told me you had no brother, Hailee, and that you'd best hurry home.~ */ DO ~SetGlobal("Hailee_Joke","GLOBAL",4)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18519)
AddJournalEntry(34105,QUEST)
~ GOTO 9
  IF ~  Global("Hailee_Joke","GLOBAL",3)
~ THEN REPLY #22408 /* ~No, I spoke to your mother... and she told me you had no brother, Hailee, and that you'd best go home to your father.~ */ DO ~SetGlobal("Hailee_Joke","GLOBAL",4)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18519)
AddJournalEntry(34105,QUEST)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.2 8.3
  SAY #22409 /* ~I won't go! Let him make his stupid barrels all day, because I won't do it! I *hate* it, and I *hate* him!~ */
  IF ~~ THEN REPLY #22402 /* ~I think a young girl could find more amusement in playing pitch pebble or old man's crutch than telling tales to strangers.~ */ GOTO 11
  IF ~~ THEN REPLY #22411 /* ~All right then, Hailee. Stay here, then... but you might get in trouble.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #22412 /* ~Nuh-uh! Father's too tired at the end of the day, and the only time he yells anyway is when he wants me to come home... or when he needs me to go find Mother.~ */
  IF ~~ THEN REPLY #22413 /* ~So what do you do all day? Surely you do not wander this town alone.~ */ GOTO 13
  IF ~~ THEN REPLY #22414 /* ~All right then, Hailee. I will not make you go.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.0 9.0
  SAY #22415 /* ~Those games are for babies, and 'sides, there's no one here to play *with*, except Purvis, and he gets mad when you pitch pebbles at him!~ */
  IF ~~ THEN REPLY #22416 /* ~There's *no* other children in town?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 7.1 11.0
  SAY #22417 /* ~There's just me... father's always in the shop making his stupid barrels... and mother's always drinking in the inn... there's nothing to DO in this stupid town.~ */
  IF ~~ THEN REPLY #22413 /* ~So what do you do all day? Surely you do not wander this town alone.~ */ GOTO 13
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #22419 /* ~Your troubles do not interest me. Just watch who you tell tales to from now on.~ */ EXIT
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #22420 /* ~I'm sorry to hear that, Hailee... but I must go. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.0 12.0 38.1 44.2 45.1 46.2 53.1
  SAY #22421 /* ~Uh-huh. Sometimes in the forest too, but not much... mostly just in town. By the well sometimes, or Purvis's shack, or I climb up in the tree by the inn... there's a really good view up there.~ */
  IF ~~ THEN REPLY #22422 /* ~A good view? Of what?~ */ DO ~SetGlobal("Know_Hailee_Secret","GLOBAL",1)
~ GOTO 15
  IF ~  Global("Know_Purvis","GLOBAL",0)
~ THEN REPLY #22423 /* ~Purvis?~ */ DO ~SetGlobal("Know_Hailee_Secret","GLOBAL",1)
SetGlobal("Know_Purvis","GLOBAL",1)
~ GOTO 14
  IF ~  Global("Know_Purvis","GLOBAL",1)
~ THEN REPLY #23076 /* ~Who's Purvis again?~ */ DO ~SetGlobal("Know_Hailee_Secret","GLOBAL",1)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.1 13.2
  SAY #22424 /* ~Purvis the gravedigger! He hasn't said much since he got here, but father says he buries DEAD people. When I climb the trees around here, I have a good view inside his house 'n others.~ */
  IF ~~ THEN REPLY #23077 /* ~"Since he got here"? How long has Purvis been here?~ */ GOTO 50
  IF ~~ THEN REPLY #22425 /* ~What other things do you see up in the trees?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 13.0 14.1 50.0
  SAY #22426 /* ~People in town. Of the inside of the inn. And... things. Things I can't tell you about... *secrets*.~ */
  IF ~~ THEN REPLY #22427 /* ~Secrets? Like what?~ */ GOTO 16
  IF ~~ THEN REPLY #22428 /* ~I don't believe you, girl... what kind of secrets could *you* possibly know?~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 38.2 44.3 45.2 46.3 53.2
  SAY #22429 /* ~*Secret* secrets! If I told you, they wouldn't BE secrets.~ */
  IF ~~ THEN REPLY #22430 /* ~If you tell me, I'll give you a shiny gold piece.~ */ GOTO 17
  IF ~~ THEN REPLY #22431 /* ~Fine. I have secrets too, but I won't share them with *you*.~ */ GOTO 23
  IF ~  Global("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ THEN REPLY #22432 /* ~Hailee, do you know who might have hurt the three brothers?~ */ GOTO 43
  IF ~~ THEN REPLY #22433 /* ~Never mind, then... can you tell me anything about the barbarians instead?~ */ GOTO 37
  IF ~~ THEN REPLY #22434 /* ~You say you have a good view of people in town? Like who?~ */ GOTO 39
  IF ~~ THEN REPLY #22435 /* ~A secret's a secret, and secrets should be kept. Farewell, Hailee.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #22436 /* ~Hmmm... let me *see* it first, then I'll tell you... maybe.~ */
  IF ~  PartyGold(0)
~ THEN REPLY #22437 /* ~Hmmm... I don't have one on me. I'll get one, then come back.~ */ EXIT
  IF ~  PartyGoldGT(0)
~ THEN REPLY #22438 /* ~Here you are... one gold, one secret.~ */ DO ~TakePartyGold(1)
~ GOTO 18
  IF ~~ THEN REPLY #22439 /* ~I changed my mind, Hailee. I'll hear about your secret some other time.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.1 30.0 35.0 36.0
  SAY #22440 /* ~Well... you can't tell *anybody*, but you know that old bag o' bones, Kieran? The one that bought the inn?~ */
  IF ~  Global("Know_Kieran","GLOBAL",0)
~ THEN REPLY #22441 /* ~No, but go ahead.~ */ GOTO 19
  IF ~  Global("Know_Kieran","GLOBAL",1)
~ THEN REPLY #22442 /* ~Yes... I know of him.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.1
  SAY #22443 /* ~Well, you know *why* he bought the inn? Bet you don't.~ */
  IF ~~ THEN REPLY #22444 /* ~No... why did he buy the inn?~ */ DO ~SetGlobal("Know_Hailee_Secret","GLOBAL",2)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18524)
AddJournalEntry(34099,INFO)
~ GOTO 20
  IF ~~ THEN REPLY #22445 /* ~Hailee, I don't have time for guessing games. Why did he buy the inn?~ */ DO ~SetGlobal("Know_Hailee_Secret","GLOBAL",2)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18524)
AddJournalEntry(34099,INFO)
~ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0 19.1
  SAY #22446 /* ~ 'Cause it has a *magic mirror*! Uh-huh, it's true! I saw him step right through it... well, I mean, he *opens* it first, but it's *like* he's walking right through it!~ */
  IF ~  GlobalGT("Know_Mirror_Door","GLOBAL",0)
~ THEN REPLY #22447 /* ~I believe you. I know of this door already. Thanks for telling me, though, Hailee.~ */ GOTO 22
  IF ~  Global("Know_Mirror_Door","GLOBAL",0)
~ THEN REPLY #22448 /* ~Are you telling another tale, Hailee?~ */ DO ~SetGlobal("Know_Mirror_Door","GLOBAL",1)
~ GOTO 21
  IF ~  Global("Know_Mirror_Door","GLOBAL",0)
~ THEN REPLY #22449 /* ~The mirror's a door? Hmmm. Perhaps I'll ask Kieran about it.~ */ DO ~SetGlobal("Know_Mirror_Door","GLOBAL",1)
~ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.1
  SAY #22450 /* ~It's true! I saw him do it one night when I was chasing night flies outside! I saw him through his bedroom window—he walked into his room and opened the mirror!~ */
  IF ~~ THEN REPLY #22449 /* ~The mirror's a door? Hmmm. Perhaps I'll ask Kieran about it.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 20.0 20.2 21.0
  SAY #22452 /* ~Just don't tell him I told you, or else he'll put *me* in the mirror.~ */
  IF ~~ THEN REPLY #22453 /* ~Hailee, do you know anything about the barbarians?~ */ GOTO 37
  IF ~~ THEN REPLY #22434 /* ~You say you have a good view of people in town? Like who?~ */ GOTO 39
  IF ~  Global("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ THEN REPLY #22455 /* ~Hailee, do you know who might have hurt the three brothers?~ */ GOTO 43
  IF ~~ THEN REPLY #22456 /* ~I won't. Farewell, Hailee.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 16.1
  SAY #22457 /* ~Nuh-uh... you don't have any secrets, cause you're a big liar!~ */
  IF ~~ THEN REPLY #22458 /* ~That's what *you* think. I have a huge secret about you, and I'm going to tell everyone.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #22459 /* ~You do *not*!~ */
  IF ~~ THEN REPLY #22460 /* ~Oh, but I do. It's a big secret, too. A *huge* secret. Perhaps the hugest in all of Faerûn.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #22461 /* ~Tell me!~ */
  IF ~~ THEN REPLY #22462 /* ~No. If you won't share, I won't share. Besides if I told you, it wouldn't be a secret anymore.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #22465 /* ~Okay, I'll share... I promise. Now please tell me! Pleeassse!~ */
  IF ~  Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #22466 /* ~Ah, then here it is: I was fishing upon Dinneshere to the South, when I caught a knucklehead trout upon my line. I was about to pluck it off and put it in my catch-basket, when it spoke to me!~ */ DO ~SetGlobal("Fish_Story","GLOBAL",1)
~ GOTO 31
  IF ~~ THEN REPLY #22467 /* ~All right, then... there's a huge bear out in the woods, and it, uh, asked me about you.~ */ DO ~SetGlobal("Bear_Story","GLOBAL",1)
~ GOTO 27
  IF ~~ THEN REPLY #22468 /* ~My secret is this... I have come all this way to save your people from the barbarians. And the biggest part of the secret is that *you* can help me.~ */ DO ~SetGlobal("Barbarian_Story","GLOBAL",1)
~ GOTO 36
END

IF ~~ THEN BEGIN 27 // from: 26.1
  SAY #22470 /* ~Nuh-uh!~ */
  IF ~~ THEN REPLY #22471 /* ~Uh-huh. It said, "Rarrrrr! Wharr is the rittle girl that wuns arrround town with no parents?" I told the HUGE bear I didn't know.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #22472 /* ~Why was the bear talking all funny?~ */
  IF ~~ THEN REPLY #22474 /* ~I think it was because of all the drool dripping from his hungry chops. Whenever he mentioned you, he rubbed his belly and said, 'Hailee... yum.'~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #22475 /* ~Nuh-uh! There isn't any bear!~ */
  IF ~~ THEN REPLY #22477 /* ~I wouldn't lie about something like that, Hailee. But if I were you, I'd stop wandering around town and stay at home from now on... your parents are probably missing you.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #22478 /* ~Some dumb bear isn't any scarier than my parents.~ */
  IF ~~ THEN REPLY #22479 /* ~Well, take your chances if you want. Now, let's hear your secret. You promised.~ */ GOTO 18
END

IF ~~ THEN BEGIN 31 // from: 26.0
  SAY #22470 /* ~Nuh-uh!~ */
  IF ~~ THEN REPLY #22481 /* ~Oh, it did! It said, "Minstrel, please spare me the catch-basket, and I will teach you a song... a secret *magic* song."~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #22482 /* ~A secret magic song?~ */
  IF ~~ THEN REPLY #22483 /* ~"Oh yes, a secret magic song," the fish said. "I will sing it to you, but in order for the magic to work, you must sing this song to a special little girl up north, and she must keep it for her own."~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #22484 /* ~Was the girl me?! Was the fish talking about *me*?!~ */
  IF ~~ THEN REPLY #22485 /* ~Indeed, and listen to the song: 

    Hailee, Hailee, skipping amongst the trees 
    Keeper of secrets, whispered in the leaves 
    A secret for a secret, speak of what she sees!~ */ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #22486 /* ~Is that *my* song?~ */
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #22487 /* ~Yes, Hailee. It is your special song, and you may keep it forever and ever. But you can only sing it when you're at home with your parents.~ */ DO ~AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18515)
~ JOURNAL #34093 /* ~In order to get a secret from Hailee, our bard improvised a story about a magical singing fish. Not his best work, but we've come to expect that from him.~ */ GOTO 35
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #22487 /* ~Yes, Hailee. It is your special song, and you may keep it forever and ever. But you can only sing it when you're at home with your parents.~ */ DO ~AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18515)
AddJournalEntry(34091,INFO)
~ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0 34.1
  SAY #22489 /* ~I'm going to go catch as many talking fish as I can and make them give me more songs.~ */
  IF ~~ THEN REPLY #22490 /* ~Uh... yes, well, that wasn't the purpose of the tale... never mind. Look, I would hear your secret now.~ */ GOTO 18
END

IF ~~ THEN BEGIN 36 // from: 26.2
  SAY #22491 /* ~Wh... Nuh-uh!~ */
  IF ~~ THEN REPLY #22492 /* ~It's true... the secret *you* hold may hold the key to defeating the barbarian horde and saving your town.~ */ GOTO 18
END

IF ~~ THEN BEGIN 37 // from: 16.3 22.0 39.1 40.2 41.1 42.1 43.1 44.5 45.3 46.4 47.6 52.0 53.3
  SAY #22493 /* ~Mother wants to leave because of them, but she *always* wants to leave... she says the barbarians are going to burn down Lonelywood.~ */
  IF ~~ THEN REPLY #22494 /* ~What does your father say?~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #22495 /* ~Father keeps telling her to be quiet 'cause I might hear, but Mother doesn't care. I think Father doesn't want me to be scared. But I have ears, and I'm *not* dumb.~ */
  IF ~  GlobalGT("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22496 /* ~You said before that you have a good view of people in town? Like who?~ */ GOTO 39
  IF ~  Global("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22497 /* ~Do you spend all day wandering around town?~ */ GOTO 13
  IF ~  Global("Know_Hailee_Secret","GLOBAL",1)
~ THEN REPLY #22498 /* ~Hailee, what kind of secrets do you know?~ */ GOTO 16
  IF ~  Global("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ THEN REPLY #22432 /* ~Hailee, do you know who might have hurt the three brothers?~ */ GOTO 43
  IF ~~ THEN REPLY #22500 /* ~I must take my leave. Farewell, Hailee.~ */ EXIT
END

IF ~~ THEN BEGIN 39 // from: 16.4 22.1 38.0 44.4 45.0
  SAY #22501 /* ~Purvis for one, mostly 'cause I wait for him to come out of his shack so I can hit him with briarcones. Sometimes he sits in his shack cross-legged for *hours*, all still like a rock, and I have to throw stones at his door for a LONG time to get him up.~ */
  IF ~~ THEN REPLY #22502 /* ~Anything else?~ */ GOTO 41
  IF ~~ THEN REPLY #22453 /* ~Hailee, do you know anything about the barbarians?~ */ GOTO 37
  IF ~  Global("Know_Purvis","GLOBAL",0)
~ THEN REPLY #22504 /* ~Who's Purvis?~ */ DO ~SetGlobal("Know_Purvis","GLOBAL",1)
~ GOTO 40
  IF ~  Global("Know_Purvis","GLOBAL",1)
~ THEN REPLY #23076 /* ~Who's Purvis again?~ */ GOTO 40
  IF ~~ THEN REPLY #22500 /* ~I must take my leave. Farewell, Hailee.~ */ EXIT
END

IF ~~ THEN BEGIN 40 // from: 39.2 39.3
  SAY #22424 /* ~Purvis the gravedigger! He hasn't said much since he got here, but father says he buries DEAD people. When I climb the trees around here, I have a good view inside his house 'n others.~ */
  IF ~~ THEN REPLY #23077 /* ~"Since he got here"? How long has Purvis been here?~ */ GOTO 51
  IF ~~ THEN REPLY #22507 /* ~Other than Purvis, what else do you see up in the trees?~ */ GOTO 41
  IF ~~ THEN REPLY #22453 /* ~Hailee, do you know anything about the barbarians?~ */ GOTO 37
  IF ~~ THEN REPLY #22500 /* ~I must take my leave. Farewell, Hailee.~ */ EXIT
END

IF ~~ THEN BEGIN 41 // from: 39.0 40.1 46.1 51.0 53.0
  SAY #22510 /* ~Well... those three mean half-head brothers... I used to see them going and setting traps in the woods, even though Emmerich told them *not* to. They're going to get in BIG trouble when Emmerich finds out.~ */
  IF ~  Global("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ THEN REPLY #22511 /* ~Hailee, who do you think is killing the brothers? Would Emmerich do that?~ */ GOTO 42
  IF ~~ THEN REPLY #22453 /* ~Hailee, do you know anything about the barbarians?~ */ GOTO 37
  IF ~~ THEN REPLY #22500 /* ~I must take my leave. Farewell, Hailee.~ */ EXIT
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #22514 /* ~Nuh-uh. Emmerich wouldn't hurt anyone... well, 'cept goblins and wolves when they get too close to town. Emmerich once found me when I got lost in the woods, but I wasn't scared, uh-uh.~ */
  IF ~~ THEN REPLY #22515 /* ~Hailee, who do you think is killing the brothers?~ */ GOTO 43
  IF ~~ THEN REPLY #22453 /* ~Hailee, do you know anything about the barbarians?~ */ GOTO 37
  IF ~~ THEN REPLY #22500 /* ~I must take my leave. Farewell, Hailee.~ */ EXIT
END

IF ~~ THEN BEGIN 43 // from: 16.2 22.2 38.3 42.0
  SAY #22518 /* ~Well, Purvis probably would. He hasn't had a chance to bury anybody in a *long* time. He must be bored.~ */
  IF ~~ THEN REPLY #23077 /* ~"Since he got here"? How long has Purvis been here?~ */ GOTO 52
  IF ~~ THEN REPLY #22519 /* ~Hmmm. All right... Hailee, do you know anything about the barbarians?~ */ GOTO 37
  IF ~~ THEN REPLY #22520 /* ~Maybe I'll speak to Purvis, then. Farewell, Hailee.~ */ EXIT
END

IF ~  GlobalGT("Talk_Hailee","GLOBAL",0)
Global("Hailee_Joke","GLOBAL",4)
~ THEN BEGIN 44 // from:
  SAY #22521 /* ~Did you want to play? I got enough briarcones for both of us to throw at Purvis, if you want.~ */
  IF ~  Global("Know_Purvis","GLOBAL",0)
~ THEN REPLY #22423 /* ~Purvis?~ */ DO ~SetGlobal("Know_Purvis","GLOBAL",1)
~ GOTO 46
  IF ~  Global("Know_Purvis","GLOBAL",1)
~ THEN REPLY #23076 /* ~Who's Purvis again?~ */ GOTO 46
  IF ~  Global("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22497 /* ~Do you spend all day wandering around town?~ */ GOTO 13
  IF ~  Global("Know_Hailee_Secret","GLOBAL",1)
~ THEN REPLY #22498 /* ~Hailee, what kind of secrets do you know?~ */ GOTO 16
  IF ~  GlobalGT("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22531 /* ~Not now, Hailee. I was more curious about what you've seen around town.~ */ GOTO 39
  IF ~~ THEN REPLY #22532 /* ~Can you tell me about the barbarians?~ */ GOTO 37
  IF ~  Global("Know_Purvis","GLOBAL",1)
Global("SPRITE_IS_DEADPurvis","GLOBAL",0)
~ THEN REPLY #22533 /* ~Hailee, stop throwing briarcones at Purvis. I, uh, put a special enchantment on him that will send the briarcones flying back at the thrower.~ */ GOTO 45
  IF ~  Global("Hailee_Home","GLOBAL",0)
GlobalGT("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22534 /* ~Hailee, shouldn't you be going home?~ */ GOTO 47
  IF ~~ THEN REPLY #22535 /* ~Not this day, Hailee. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 45 // from: 44.6
  SAY #22536 /* ~You did not!~ */
  IF ~  GlobalGT("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22537 /* ~Don't argue with me, Hailee—just don't throw briarcones at Purvis. I wanted to talk to you about what you've seen around town.~ */ GOTO 39
  IF ~  Global("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22538 /* ~Don't argue with me, Hailee—just don't throw briarcones at Purvis. Do you spend all day wandering around town?~ */ GOTO 13
  IF ~  Global("Know_Hailee_Secret","GLOBAL",1)
~ THEN REPLY #22498 /* ~Hailee, what kind of secrets do you know?~ */ GOTO 16
  IF ~~ THEN REPLY #22540 /* ~Try it and find out—in the meantime, I wanted to ask you about the barbarians.~ */ GOTO 37
  IF ~~ THEN REPLY #22541 /* ~Then take your chances, Hailee. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 46 // from: 44.0 44.1
  SAY #22424 /* ~Purvis the gravedigger! He hasn't said much since he got here, but father says he buries DEAD people. When I climb the trees around here, I have a good view inside his house 'n others.~ */
  IF ~~ THEN REPLY #23077 /* ~"Since he got here"? How long has Purvis been here?~ */ GOTO 53
  IF ~  GlobalGT("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22543 /* ~Other than Purvis, what do you see?~ */ GOTO 41
  IF ~  Global("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22497 /* ~Do you spend all day wandering around town?~ */ GOTO 13
  IF ~  Global("Know_Hailee_Secret","GLOBAL",1)
~ THEN REPLY #22498 /* ~Hailee, what kind of secrets do you know?~ */ GOTO 16
  IF ~~ THEN REPLY #22546 /* ~I wanted to ask you about the barbarians.~ */ GOTO 37
  IF ~~ THEN REPLY #22500 /* ~I must take my leave. Farewell, Hailee.~ */ EXIT
END

IF ~~ THEN BEGIN 47 // from: 44.7
  SAY #22548 /* ~Nuh-uh... I'm *not* going back home. Mother spends all her time drinking at the inn and *never* comes home, so *I'm* not going home either.~ */
  IF ~  Global("Bear_Story","GLOBAL",1)
~ THEN REPLY #22549 /* ~That's good. That bear I saw before was looking for you, and he'll be happy that you're not safe inside a house.~ */ DO ~SetGlobal("Hailee_Home","GLOBAL",1)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18516)
AddJournalEntry(34089,QUEST_DONE)
EraseJournalEntry(34107)
EraseJournalEntry(23563)
EraseJournalEntry(34110)
EraseJournalEntry(34105)
~ GOTO 49
  IF ~  Global("Fish_Story","GLOBAL",1)
Global("SPRITE_IS_DEADTybald","GLOBAL",0)
~ THEN REPLY #22552 /* ~Maybe if you went home, your dad could take you fishing... and you might catch a singing fish.~ */ DO ~SetGlobal("Hailee_Home","GLOBAL",2)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18527)
AddJournalEntry(34089,QUEST_DONE)
EraseJournalEntry(34107)
EraseJournalEntry(23563)
EraseJournalEntry(34110)
EraseJournalEntry(34105)
~ GOTO 48
  IF ~  Global("Barbarian_Story","GLOBAL",1)
Global("SPRITE_IS_DEADTybald","GLOBAL",0)
~ THEN REPLY #22555 /* ~But Hailee, in order for me to save the town from the barbarians, I need you to go home and protect your Dad. That secret you told me will keep him safe, but only if you're with him.~ */ DO ~SetGlobal("Hailee_Home","GLOBAL",3)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18527)
AddJournalEntry(34089,QUEST_DONE)
EraseJournalEntry(34107)
EraseJournalEntry(23563)
EraseJournalEntry(34110)
EraseJournalEntry(34105)
~ GOTO 48
  IF ~  GlobalGT("Ambere_Family","GLOBAL",1)
Global("SPRITE_IS_DEADAmbere","GLOBAL",0)
~ THEN REPLY #22556 /* ~Your mother's at home waiting for you, Hailee. I think she's going to be around more often.~ */ DO ~SetGlobal("Hailee_Home","GLOBAL",4)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18527)
AddJournalEntry(34089,QUEST_DONE)
EraseJournalEntry(34107)
EraseJournalEntry(23563)
EraseJournalEntry(34110)
EraseJournalEntry(34105)
~ GOTO 48
  IF ~  GlobalGT("Know_Hailee_Secret","GLOBAL",1)
OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #22557 /* ~That's too bad... I hear Kieran was looking for you. He claims someone's been talking about his magic mirror, and he's threatened to put the tattletale in it.~ */ DO ~SetGlobal("Hailee_Home","GLOBAL",5)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18516)
AddJournalEntry(34089,QUEST_DONE)
EraseJournalEntry(34107)
EraseJournalEntry(23563)
EraseJournalEntry(34110)
EraseJournalEntry(34105)
~ GOTO 49
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #22558 /* ~Hailee, if you don't go home right now, I'm going to put you in the well.~ */ DO ~SetGlobal("Hailee_Home","GLOBAL",6)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18526)
AddJournalEntry(34089,QUEST_DONE)
EraseJournalEntry(34107)
EraseJournalEntry(23563)
EraseJournalEntry(34110)
EraseJournalEntry(34105)
~ GOTO 49
  IF ~~ THEN REPLY #22559 /* ~All right, then. I wanted to ask you about the barbarians.~ */ GOTO 37
  IF ~~ THEN REPLY #22560 /* ~Very well, Hailee. I will not force you to go. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 48 // from: 47.1 47.2 47.3
  SAY #22561 /* ~Wh... *really*?! You mean it?! Okay, I'll head home right now!~ */
  IF ~~ THEN REPLY #22562 /* ~Farewell, Hailee.~ */ DO ~SetGlobal("Move_Hailee","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 47.0 47.4 47.5
  SAY #22563 /* ~NO! But I... uh, um... uh... I have to... I better go... home... right now, okay? B-b-bye.~ */
  IF ~~ THEN REPLY #22564 /* ~Farewell, Hailee. Oh, and be *careful* on the way home.~ */ DO ~SetGlobal("Move_Hailee","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 50 // from: 14.0
  SAY #23075 /* ~A couple of weeks, I think... father says Purvis must be dumb as rocks to think he can make a living out of burying people in Lonelywood—nobody's died here in *years*.~ */
  IF ~~ THEN REPLY #23078 /* ~I see. What other things do you see up in the trees?~ */ GOTO 15
END

IF ~~ THEN BEGIN 51 // from: 40.0
  SAY #23075 /* ~A couple of weeks, I think... father says Purvis must be dumb as rocks to think he can make a living out of burying people in Lonelywood—nobody's died here in *years*.~ */
  IF ~~ THEN REPLY #23082 /* ~I see. Other than Purvis, what other things do you see up in the trees?~ */ GOTO 41
END

IF ~~ THEN BEGIN 52 // from: 43.0
  SAY #23075 /* ~A couple of weeks, I think... father says Purvis must be dumb as rocks to think he can make a living out of burying people in Lonelywood—nobody's died here in *years*.~ */
  IF ~~ THEN REPLY #22519 /* ~Hmmm. All right... Hailee, do you know anything about the barbarians?~ */ GOTO 37
  IF ~~ THEN REPLY #22520 /* ~Maybe I'll speak to Purvis, then. Farewell, Hailee.~ */ EXIT
END

IF ~~ THEN BEGIN 53 // from: 46.0
  SAY #23075 /* ~A couple of weeks, I think... father says Purvis must be dumb as rocks to think he can make a living out of burying people in Lonelywood—nobody's died here in *years*.~ */
  IF ~  GlobalGT("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #23082 /* ~I see. Other than Purvis, what other things do you see up in the trees?~ */ GOTO 41
  IF ~  Global("Know_Hailee_Secret","GLOBAL",0)
~ THEN REPLY #22497 /* ~Do you spend all day wandering around town?~ */ GOTO 13
  IF ~  Global("Know_Hailee_Secret","GLOBAL",1)
~ THEN REPLY #22498 /* ~Hailee, what kind of secrets do you know?~ */ GOTO 16
  IF ~~ THEN REPLY #22546 /* ~I wanted to ask you about the barbarians.~ */ GOTO 37
  IF ~~ THEN REPLY #22500 /* ~I must take my leave. Farewell, Hailee.~ */ EXIT
END
