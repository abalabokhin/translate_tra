// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : THESHAL.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~THESHAL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23389 /* ~Hsss! Why do you come amongst usss? I begsss you to leave! The sssmell... the sssmell of food makesss usss wild!~ */
  IF ~~ THEN REPLY #23390 /* ~Tell us where the passage to the beholder lair is, and I'll be out of your hair quickly enough.~ */ GOTO 1
  IF ~~ THEN REPLY #23391 /* ~Tell me who you are and what this place is first.~ */ GOTO 2
  IF ~~ THEN REPLY #23392 /* ~I've never seen ghouls act like you do... what is going on here?~ */ GOTO 3
  IF ~~ THEN REPLY #23393 /* ~I'm not your food... and I'll not leave until after I've destroyed all you undead monstrosities!~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.1 3.1
  SAY #23394 /* ~You... wantsss to sssee the Great Feeder?~ */
  IF ~~ THEN REPLY #23410 /* ~The... Great Feeder? If you're referring to the one who throws you down all the dead bodies then, yes, I suppose so.~ */ GOTO 5
  IF ~~ THEN REPLY #23413 /* ~Who is the Great Feeder? What are you talking about?~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.0
  SAY #23414 /* ~I... I am the mayor of thisss town. Theshal isss my name. We havesss built it, and we triesss to be good... triesss to be ssscivilized...~ */
  IF ~~ THEN REPLY #23415 /* ~You... try to be civilized? But you feed on corpses!~ */ GOTO 3
  IF ~~ THEN REPLY #23416 /* ~I... see. Well, could you tell me where the passage to the beholder's lair above is, then?~ */ GOTO 1
  IF ~~ THEN REPLY #23417 /* ~Civilized? A bunch of ghouls? I think I'm going to kill you all now and end your little delusion!~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.0
  SAY #23418 /* ~We isss fed from the hole... they throwsss the meat to usss. We mussst eat! But we triesss not to eatsss the living! I triesss to teach the ghoulsss to be good, to have town likesss the living!~ */
  IF ~~ THEN REPLY #23419 /* ~You consider this to be a civilized town? Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #22203 /* ~So... you're the leader of this lot? Perhaps you can tell me how to get to the beholder lair above, then.~ */ GOTO 1
  IF ~~ THEN REPLY #22204 /* ~Try not to eat the living? Well, I'll try not to kill you when I rip out your undead heart!~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 2.2 3.2
  SAY #23427 /* ~HsssSSS! Feed! We mussst FEED!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0 1.1
  SAY #23425 /* ~The... the Great Feeder isss beyond the bridge, he isss... we goesss there to ssserve him and cleansss him...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #23426 /* ~...the... sssmell... it isss too much! I cannot ssstand it any moresss! HsssSSS!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END
