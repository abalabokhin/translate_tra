// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CROTHF01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CROTHF01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #45378 /* ~So, Aulava... that's it then?~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45380 /* ~That's what... my family says too. I didn't think we did that bad. A few scraps here and there...~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45382 /* ~Yeah. Father said he can't keep it quiet any longer. Don't know what the fuss is about though.~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #45384 /* ~Yeah... I guess. ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #45385 /* ~Hey, looks like we have an audience. Hey you! Get a portrait painted; it lasts longer!~ */
  IF ~~ THEN REPLY #45386 /* ~Sorry to have bothered you. It's really none of my business. I'll leave.~ */ EXTERN ~CROTHF02~ 3
  IF ~~ THEN REPLY #45387 /* ~I'm <CHARNAME>. I heard about your families trying to split you two up.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #45389 /* ~Yeah, I'd hate to have to hurt you or something. ~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 4
END

IF ~~ THEN BEGIN 6 // from:
  SAY #45391 /* ~Maybe. Sometime.~ */
  IF ~~ THEN DO ~SetGlobal("BonnieClyde","GLOBAL",4)
ActionOverride("crothf02",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #45392 /* ~Word certainly gets around. Hear that, Aulava? We're famous.~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #45394 /* ~It is kind of interesting. What did you hear, stranger? What are they saying?~ */
  IF ~~ THEN REPLY #45395 /* ~Actually, it's really none of my business. I'll just leave you to do what you must.~ */ EXTERN ~CROTHF02~ 3
  IF ~~ THEN REPLY #45396 /* ~It sounded like they were embarrassed that you two were together.~ */ GOTO 9
  IF ~~ THEN REPLY #45397 /* ~It doesn't matter. Don't listen to them. Love is all that matters in the end.~ */ GOTO 17
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #45398 /* ~That's one word for it. Embarrassed, horrified, outright angry.~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 6
END

IF ~~ THEN BEGIN 10 // from:
  SAY #45400 /* ~Not like they've been help so far. They've just had guards following us, making sure we don't do anything wrong. ~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 7
END

IF ~~ THEN BEGIN 11 // from:
  SAY #45404 /* ~Oh, hush up, you. You know we're not supposed to talk about that. Father kept it quiet.~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 8
END

IF ~~ THEN BEGIN 12 // from:
  SAY #45409 /* ~Well, that's true enough, but what do they know? It's not their lives.~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 9
END

IF ~~ THEN BEGIN 13 // from:
  SAY #45411 /* ~I know. I'm not sure.~ */
  IF ~~ THEN REPLY #45412 /* ~If you don't think you're ready, then that's your answer. Not my business though.~ */ EXTERN ~CROTHF02~ 3
  IF ~~ THEN REPLY #45413 /* ~You seem to know what you want. You don't need to hear it from me.~ */ EXTERN ~CROTHF02~ 10
  IF ~~ THEN REPLY #45414 /* ~Risk it! How you feel is all that should matter to you young lovers!~ */ EXTERN ~CROTHF02~ 10
END

IF ~~ THEN BEGIN 14 // from:
  SAY #45416 /* ~You know, I think so too. What do we care what others think? This life is too short to worry about it.~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 11
END

IF ~~ THEN BEGIN 15 // from:
  SAY #45418 /* ~You are so right, Aulava! Let's make our time short and sweet! Like we planned! Larger than life!~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 12
END

IF ~~ THEN BEGIN 16 // from:
  SAY #45420 /* ~That's right. Everything we do we'll dedicate to you.~ */
  IF ~~ THEN DO ~SetGlobal("BonnieClyde","GLOBAL",2)
~ EXTERN ~CROTHF02~ 13
END

IF ~~ THEN BEGIN 17 // from: 8.2
  SAY #45422 /* ~Is it? Is that all that matters? Even if you do things that others don't approve of? ~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 14
END

IF ~Global("TakenBlame","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #45445 /* ~Aulava! Look! It's <CHARNAME>! Our benefactor!~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 15
END

IF ~~ THEN BEGIN 19 // from:
  SAY #45447 /* ~We've been enjoying life, just like you suggested. Burning bright as we can!~ */
  IF ~~ THEN REPLY #45448 /* ~Burn as bright as you want, but stop telling people it's because of me!~ */ EXTERN ~CROTHF02~ 16
  IF ~~ THEN REPLY #45449 /* ~I didn't realize the evil you would cause. I have no choice but to end this now.~ */ GOTO 21
  IF ~~ THEN REPLY #45450 /* ~I can't have my name linked to your rampage! Prepare to die!~ */ GOTO 21
  IF ~~ THEN REPLY #45451 /* ~Perhaps it would have been better if you broke up. Have you thought about that?~ */ GOTO 24
END

IF ~~ THEN BEGIN 20 // from:
  SAY #45453 /* ~Aulava is right. This is all for you.~ */
  IF ~~ THEN REPLY #45459 /* ~I don't want it to be all for me! Stop telling people I put you up to this!~ */ GOTO 21
  IF ~~ THEN REPLY #45460 /* ~Do not use me as an excuse for your immorality. I won't have it! This ends now!~ */ GOTO 21
  IF ~~ THEN REPLY #45461 /* ~I don't care! I'll kill you for dragging my name through the mud!~ */ GOTO 21
  IF ~~ THEN REPLY #45462 /* ~You know, maybe I should give you some more advice. You should really split up. ~ */ GOTO 24
END

IF ~~ THEN BEGIN 21 // from: 19.1 19.2 20.0 20.1 20.2 25.0 25.1 25.2
  SAY #45454 /* ~What? Aulava, I don't think <CHARNAME> appreciates how we feel. In spite of all <PRO_HESHE> has done, I think we should deal with <PRO_HIMHER>.~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 17
END

IF ~~ THEN BEGIN 22 // from:
  SAY #45456 /* ~I don't know. What does it matter? Maybe we live, maybe we don't.~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 18
END

IF ~~ THEN BEGIN 23 // from:
  SAY #45458 /* ~Yes, let's!~ */
  IF ~~ THEN DO ~SetGlobal("BonnieClyde","GLOBAL",3)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 19.3 20.3
  SAY #45463 /* ~We haven't given a thought to that since we talked with you. We realized we were the only ones who mattered.~ */
  IF ~~ THEN EXTERN ~CROTHF02~ 19
END

IF ~~ THEN BEGIN 25 // from:
  SAY #45465 /* ~And if we want to go out in a blaze of glory, that's our business! ~ */
  IF ~~ THEN REPLY #45466 /* ~But slandering my name is *my* business. I didn't think your would act like this!~ */ GOTO 21
  IF ~~ THEN REPLY #45467 /* ~I cannot let this continue! This is just not right!~ */ GOTO 21
  IF ~~ THEN REPLY #45468 /* ~You'll pay for this! I'll not have my name dragged down with you!~ */ GOTO 21
END
