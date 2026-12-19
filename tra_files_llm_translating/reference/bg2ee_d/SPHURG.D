// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SPHURG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SPHURG~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #17088 /* ~Wadda you want here? Ain't nothing here for public to see. We just take care of cleanin' the sewers and such. ~ */
  IF ~~ THEN REPLY #17471 /* ~I was just walking by. No reason to get excited.~ */ GOTO 1
  IF ~~ THEN REPLY #33601 /* ~Manual labor dogs. Don't speak to your betters in such a manner.~ */ EXTERN ~SPJEAG~ 2
  IF ~~ THEN REPLY #33602 /* ~No reason to get all huffy. I won't stay long.~ */ EXTERN ~SPJEAG~ 3
  IF ~~ THEN REPLY #33603 /* ~I hear you might have a sword I seek. It should have spiderlike patterns on it.~ */ GOTO 4
  IF ~~ THEN REPLY #33604 /* ~You found a weapon that you use to kill spiders. I demand that you give it to me.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #33605 /* ~Ain't excited. I just wants ya to leave. Bossmen won't take kindly to us speaking to strangers while we's supposed to be working. ~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #33608 /* ~Yeah, we do good work, so you take your high 'n mighty and get packin'. Get outta here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #33610 /* ~Yeah, dirty work. So get lost.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #33611 /* ~I don't know nothing about weapons, really. Trained a bit in hammers, but I don't keep none myself. Not sure what you want.~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #33613 /* ~Ohhhh, I know the one. Yeah, scares 'em good for some reason. Sure wish I knew how to swing it proper. Always end up on me arse when I take a whack with it.~ */
  IF ~~ THEN REPLY #33614 /* ~Well, if you can't use it, perhaps I could buy it off of you? Say, 50 gold?~ */ GOTO 7
  IF ~~ THEN REPLY #33615 /* ~If you have no need of it, I could buy it. Say, 200 gold or so?~ */ GOTO 10
  IF ~~ THEN REPLY #33616 /* ~I'll pay you 1,000 gold, no questions asked.~ */ GOTO 12
  IF ~~ THEN REPLY #33617 /* ~Your problems are irrelevant. Just give me the sword, and I'll be on my way.~ */ GOTO 14
END

IF ~~ THEN BEGIN 6 // from: 0.4
  SAY #33618 /* ~I don't know what yous is talking about, but if I did, I sure wouldn't help you. You got a bad mouth. Besides, we ain't got any tools like that.~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 4
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #33619 /* ~50 gold? By Waukeen's purse, are you serious? That's more gold than I seen all year! You got a deal!~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #33621 /* ~Ya think? Yeah, maybe. Okay, maybe you gotta pay so I don't get in trouble with the bossmen. How about, uh, 75 gold?~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #33623 /* ~Hey! I'll do the dealing here. I'm the one that's gotta haul it around. So, we gots a deal? 75 gold?~ */
  IF ~~ THEN REPLY #33624 /* ~That will be fine. Here you go.~ */ EXTERN ~SPJEAG~ 9
  IF ~~ THEN REPLY #33625 /* ~No, I'll stick with the 50 gold I offered. ~ */ GOTO 13
  IF ~~ THEN REPLY #33626 /* ~Sorry, can't afford it. Couldn't you just give it to me?~ */ GOTO 14
  IF ~~ THEN REPLY #33633 /* ~Just hand it over! I'll pay you with your lives!~ */ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 5.1
  SAY #33627 /* ~200! Cripes a'mighty, you got a deal! ~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 7
END

IF ~~ THEN BEGIN 11 // from:
  SAY #33629 /* ~You right, it's not ours. It's mine! I gots it, I'm packing it around, I gottat scare the spiders, so I'm sellin' it and you get squat. 200 is more than I make in years! Here! Take it!~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 9
END

IF ~~ THEN BEGIN 12 // from: 5.2
  SAY #33630 /* ~Yeah, right. You just happen to have 1,000 gold layin' about. I ain't that stupid. Get lost.~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 8
END

IF ~~ THEN BEGIN 13 // from: 9.1
  SAY #33632 /* ~That works too. Here you go. ~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 9
END

IF ~~ THEN BEGIN 14 // from: 5.3 9.2 9.3
  SAY #33635 /* ~Sorry, but it's city property and I can't give it up. ~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 10
END

IF ~~ THEN BEGIN 15 // from:
  SAY #33637 /* ~Bene just wandered off like a drunkard. Aw, don't get all frothed up, Jeag. It's not like we used it much anymore since we got the new pry bar. If'n this deeppockets can get some use outta it, so be it.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 16 // from:
  SAY #33638 /* ~You back again? What do you want now?~ */
  IF ~~ THEN EXTERN ~SPJEAG~ 11
END
