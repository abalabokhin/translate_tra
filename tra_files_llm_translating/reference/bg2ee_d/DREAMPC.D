// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DREAMPC.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DREAMPC~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #67358 /* ~I... I am <CHARNAME>, spawn of Bhaal. Why am I here?! Answer me!~ [DREPC01] */
  IF ~~ THEN EXTERN ~SOLAR~ 38
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67377 /* ~So, this... this is a copy of myself that I address, solar?~ [DREPC02] */
  IF ~~ THEN EXTERN ~SOLAR~ 43
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67382 /* ~Yes, I... I suppose it makes sense. I was once taught of the prophecy in this way, wasn't I? It only makes sense that I would do it myself in the future.~ [DREPC03] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #67383 /* ~Listen closely.~ [DREPC04] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #67396 /* ~You are the center of the prophecy. But not in the way you think. You bring murder to all you touch, that is true... the ones you hate, the ones you help, even the ones you love. This is part of your nature.~ [DREPC05] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #67398 /* ~But this is not what the prophecy speaks of. The Bhaalspawn shall bring chaos and destroy much of Faerûn... but this is not done by you.~ [DREPC06] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #67401 /* ~You have already killed several of those Bhaalspawn who the prophecy speaks of, those who would bring this destruction. You bring death, yes, but it is nothing like what they would do if they are successful.~ [DREPC07] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #67403 /* ~You are here to stop them, <CHARNAME>. Whether you intend to or not, you exist to prevent the prophecy from coming true. The prophecy warns of your failure... not of you.~ [DREPC08] */
  IF ~~ THEN REPLY #67404 /* ~That's ridiculous... I am far more terrible than any of these Bhaalspawn I kill!~ */ DO ~IncrementGlobal("Dream2","GLOBAL",-2)~ GOTO 8
  IF ~~ THEN REPLY #67405 /* ~I have no desire to stop anyone. They can destroy all of Faerûn; I care not.~ */ DO ~IncrementGlobal("Dream2","GLOBAL",-2)~ GOTO 9
  IF ~~ THEN REPLY #67407 /* ~But if I succeed, I will become greater than any of them, right?~ */ DO ~IncrementGlobal("Dream2","GLOBAL",-1)~ GOTO 10
  IF ~~ THEN REPLY #67408 /* ~If I exist to stop the prophecy instead of making it true, then so be it.~ */ DO ~IncrementGlobal("Dream2","GLOBAL",1)~ GOTO 11
  IF ~~ THEN REPLY #67410 /* ~That is a relief... I had no desire to cause the destruction the prophecy tells of.~ */ DO ~IncrementGlobal("Dream2","GLOBAL",2)~ GOTO 11
  IF ~~ THEN REPLY #67412 /* ~I don't care about anything you say. I'll do as I like, not as I'm directed.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #67424 /* ~If their plans succeed, <CHARNAME>, the result shall be worse than anything you could do by accident. This does not mean that power does not await you. Not at all.~ [DREPC09] */
  IF ~~ THEN EXTERN ~SOLAR~ 44
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #67425 /* ~But succeeding in their plans means they must eventually destroy you. And they will try... it's up to you to decide whether they succeed or not. Seems like an easy decision to me.~ [DREPC10] */
  IF ~~ THEN EXTERN ~SOLAR~ 44
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #67426 /* ~The prophecy does not concern itself with what will happen to you, <CHARNAME>. But... I'm sure you can well imagine the possibilities.~ [DREPC11] */
  IF ~~ THEN EXTERN ~SOLAR~ 44
END

IF ~~ THEN BEGIN 11 // from: 7.3 7.4 7.5
  SAY #67427 /* ~I felt as you do once. Brace yourself for what comes next, <CHARNAME>... I'll tell you that much.~ [DREPC12] */
  IF ~~ THEN EXTERN ~SOLAR~ 44
END
