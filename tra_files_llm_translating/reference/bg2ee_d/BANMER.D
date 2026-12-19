// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BANMER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BANMER~

IF ~~ THEN BEGIN 0 // from:
  SAY #1937 /* ~I agree. Follow me. I must speak with my mother.~ */
  IF ~~ THEN REPLY #1938 /* ~I have no need for you, <CHARNAME>. It was not necessary to insult my family. Please leave this house.~ */ GOTO 1
  IF ~CheckStatLT(LastTalkedToBy,10,STR)
~ THEN REPLY #1939 /* ~These tales are best kept for another time. Follow me. I must speak with my mother.~ */ GOTO 2
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #1940 /* ~Jan! Did ya bring me some candy?~ */ GOTO 5
  IF ~CheckStatGT(LastTalkedToBy,14,STR)
~ THEN REPLY #1947 /* ~Shut up! I saw you looking at her.~ */ GOTO 3
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #1948 /* ~What will you do if I do touch your cat?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 1.0
  SAY #1941 /* ~It's my cat, stupid! I get to flash him.~ */
  IF ~~ THEN REPLY #1949 /* ~I'll bite your kneecaps!~ */ GOTO 1
  IF ~CheckStatLT(LastTalkedToBy,10,STR)
~ THEN REPLY #1950 /* ~I'm sorry, Ma. The turnip trade is a demanding mistress.~ */ GOTO 2
  IF ~CheckStatGT(LastTalkedToBy,14,STR)
~ THEN REPLY #1951 /* ~Of course not, Ma. I've been very good. Why, look at the fine bunch of people I'm traveling with!~ */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #1952 /* ~What's going on, Ma? Beeloo made it sound quite urgent. ~ */ GOTO 5
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #1953 /* ~Is she all right? Did he... did he hurt her?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #1942 /* ~Mommy! Jan's back!~ */
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #1954 /* ~Okay, Ma. I'll head upstairs immediately. <CHARNAME>, please come with me.~ */ GOTO 5
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #1955 /* ~It is good to see you, Jan. You don't stop to see your old mother anymore. I have to send your no-good cousins out to find you.~ */ GOTO 4
  IF ~Global("JoinedBandits","GLOBAL",1)
~ THEN REPLY #1956 /* ~Not so demanding as your own mother, boy. You've been in trouble, I suppose.~ */ EXIT
  IF ~~ THEN REPLY #1957 /* ~Hmph! If you say so.~ */ DO ~~ EXIT
  IF ~Global("JoinedBandits","GLOBAL",2)
~ THEN REPLY #1958 /* ~Lissa has been staying with us for a while. Her daughter, too. We just thought that you might want to know. She does seem to need your help, with her parents passed on and all.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3 1.2
  SAY #1943 /* ~I wanna use it right now! Where's the cat?~ */
  IF ~~ THEN JOURNAL #6443 /* ~Finding Irenicus in Hell

I encountered a demon who encouraged me to use my prowess to enter a cavern and wrest the Tear of Bhaal from a terrible creature. I have no problem with that; if I am truly a master of this place, I shall defeat whatever stands in my way.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.4 1.4 2.1
  SAY #1944 /* ~Ye're really, really ugly.~ */
  IF ~~ THEN REPLY #1959 /* ~Lissa's not hurt. It's the little girl. I gave them your old room. The girl is sick and Lissa is with her. Why don't you go and talk to her? She's been waiting for you.~ */ GOTO 5
  IF ~~ THEN REPLY #1960 /* ~Oh, Jan! I've missed you. I wish I'd known you were coming today. I would have prepared a meal for you and your companions. I'm an awful mess.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 0.2 1.3 2.0 4.0
  SAY #1945 /* ~Leave my kitty alone!~ */
  IF ~~ THEN REPLY #1961 /* ~I missed you, Jan. You disappeared for a long time after the wedding, and when you returned, I hardly saw you at all. You should've come to visit me, Jan.~ */ EXIT
  IF ~Global("JoinedBandits","GLOBAL",1)
~ THEN REPLY #1962 /* ~I'm sorry, Jan. I've been terrible to you. Everything has come crashing down on me. Please forgive me, Jan.~ */ EXIT
  IF ~Global("JoinedBandits","GLOBAL",2)
~ THEN REPLY #1963 /* ~She's hurt, Jan. I don't know what's wrong with her. She just lies in bed staring at the wall. Won't even eat. Please heal her, Jan. She's just a little girl.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #1946 /* ~I wasn't going to touch your cat.~ */
  IF ~~ THEN DO ~~ JOURNAL #6443 /* ~Finding Irenicus in Hell

I encountered a demon who encouraged me to use my prowess to enter a cavern and wrest the Tear of Bhaal from a terrible creature. I have no problem with that; if I am truly a master of this place, I shall defeat whatever stands in my way.~ */ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #5778 /* ~Child Spirit~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #8931 /* ~I do not think of the future much.~ */
  IF ~~ THEN EXIT
END
