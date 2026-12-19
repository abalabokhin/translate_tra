// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CROTHF02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CROTHF02~

IF ~~ THEN BEGIN 0 // from:
  SAY #45379 /* ~Tiiro... I... I guess so. Nobody wants us together. Guess we shouldn't be.~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45381 /* ~It was fun... while it lasted. I guess I have to settle down though.~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45383 /* ~It's not like it's their lives. Guess they're embarrassed.~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 3
END

IF ~~ THEN BEGIN 3 // from: 8.0 14.0
  SAY #45388 /* ~That's right. None of your business. Get lost.~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #45390 /* ~Yeah! Tell <PRO_HIMHER>! Then we should... no... no, it's over. Goodbye, Tiiro. See you... sometime?~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #45393 /* ~Your father couldn't keep it totally quiet. I like that. I feel important.~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #45399 /* ~They don't like the way we act when we're together. They say we'll just end up in trouble and they won't be able to help.~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 10
END

IF ~~ THEN BEGIN 7 // from:
  SAY #45403 /* ~Can't watch us all the time though, hmm? We slipped away for a bit. Old man Maunu's barn was never the same.~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 11
END

IF ~~ THEN BEGIN 8 // from:
  SAY #45405 /* ~Maybe I don't want to be quiet. How about you, stranger? Should I be quiet?~ */
  IF ~~ THEN REPLY #45406 /* ~This is *really* none of my business. I should just leave you two alone.~ */ GOTO 3
  IF ~~ THEN REPLY #45407 /* ~It sounds like your families think you're not the best influence on each other.~ */ EXTERN ~CROTHF01~ 12
  IF ~~ THEN REPLY #45408 /* ~No, of course not. Sing your love to the four winds! That's all that matters.~ */ EXTERN ~CROTHF01~ 17
END

IF ~~ THEN BEGIN 9 // from:
  SAY #45410 /* ~I know, I know, but are we ready to go it alone? I mean, your father has kept what we do quiet. ~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 13
END

IF ~~ THEN BEGIN 10 // from: 14.2
  SAY #45415 /* ~Yeah. Yeah! The complete and total stranger is right! ~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 14
END

IF ~~ THEN BEGIN 11 // from:
  SAY #45417 /* ~Wonderfully short and getting shorter. Damn them all. Damn them all, let's go for it!~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 15
END

IF ~~ THEN BEGIN 12 // from:
  SAY #45419 /* ~Thanks, <CHARNAME>! We owe this all to you!~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 16
END

IF ~~ THEN BEGIN 13 // from:
  SAY #45421 /* ~Absolutely. Damn the parents; we'll let people know what a stranger has done for us!~ */
  IF ~~ THEN DO ~SetGlobal("RilmiSpawn","GLOBAL",1)
ActionOverride("crothf01",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #45423 /* ~Things that they think are very bad and try to cover up so people don't find out?~ */
  IF ~~ THEN REPLY #45424 /* ~If you have to ask, then you already know they are right. Not my business though.~ */ GOTO 3
  IF ~~ THEN REPLY #45425 /* ~It sounds like your families think you're not the best influence on each other.~ */ EXTERN ~CROTHF01~ 12
  IF ~~ THEN REPLY #45426 /* ~What did I just say about love?! It's all that matters! Live the dream! Love!~ */ GOTO 10
END

IF ~~ THEN BEGIN 15 // from:
  SAY #45446 /* ~Wonderful! Tell us, <CHARNAME>, what is the word on us now? We were famous before; are we infamous now?~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 19
END

IF ~~ THEN BEGIN 16 // from:
  SAY #45452 /* ~But it is, and we are grateful! We can't last much longer, but it's been wonderful so far!~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 20
END

IF ~~ THEN BEGIN 17 // from:
  SAY #45455 /* ~Do you think we can? I mean, <PRO_HESHE> looks awfully powerful.~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 22
END

IF ~~ THEN BEGIN 18 // from:
  SAY #45457 /* ~Oh, you make it sound so tragic, so epic. Let's go!~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 23
END

IF ~~ THEN BEGIN 19 // from:
  SAY #45464 /* ~The only ones! And if we love each other, it doesn't matter what we do. ~ */
  IF ~~ THEN EXTERN ~CROTHF01~ 25
END
