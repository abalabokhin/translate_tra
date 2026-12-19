// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SENBEH01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SENBEH01~

IF ~~ THEN BEGIN 0 // from:
  SAY #67478 /* ~Oh, Captain, my captain!~ */
  IF ~~ THEN EXTERN ~SENGUA03~ 6
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67480 /* ~I'm just thinking it would be *so* much better if you fought <CHARNAME> in single combat. Then you could claim to have killed <PRO_HIMHER> all by yourself. Even the matrons couldn't refute that. Parades, gold, a new torture rack, it'd all be yours.~ */
  IF ~~ THEN REPLY #67481 /* ~I will never agree to this!~ */ EXTERN ~SENGUA03~ 3
  IF ~~ THEN REPLY #67482 /* ~Excellent... I love a good pit fight!~ */ GOTO 2
  IF ~~ THEN REPLY #67483 /* ~How do I know you will not betray me if I agree to this?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1 1.2
  SAY #67485 /* ~Not to worry... I have it covered. I happen to have a little geas spell with me here. Loser of the match dies along with all their allies in the room. So what do you say? Are you a gambling <PRO_MANWOMAN>?~ */
  IF ~~ THEN REPLY #67486 /* ~No... this is ridiculous!~ */ EXTERN ~SENGUA03~ 3
  IF ~~ THEN REPLY #67487 /* ~Very well, I agree to these terms.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #67497 /* ~Once you're all ready to start, I'll cast the geas... so when one of you dies in the fight, everyone who followed that person dies with them.~ */
  IF ~~ THEN EXTERN ~SENGUA03~ 4
END

IF ~  Dead("sengua03")
~ THEN BEGIN 4 // from:
  SAY #67498 /* ~Ahhh... and so it ends. And so does my service with this particular drow dolt. I mean, what's with these drow? Have they nothing better to do than summon me for their stupid tasks?~ */
  IF ~  !Dead("sahbeh01")
Global("D0SpokenSpectator","GLOBAL",1)
~ THEN REPLY #70454 /* ~Hey... aren't you the spectator beholder from the sahuagin city?~ */ GOTO 11
  IF ~  !Dead("sahbeh01")
!Global("D0SpokenSpectator","GLOBAL",1)
Global("TurnHostile","AR6106",0)
~ THEN REPLY #70458 /* ~How is it that you didn't die with the drow?~ */ GOTO 6
  IF ~  !Dead("sahbeh01")
!Global("D0SpokenSpectator","GLOBAL",1)
~ THEN REPLY #70462 /* ~Enough! I cannot let you continue to live, foul beast!~ */ GOTO 5
  IF ~  !Dead("sahbeh01")
!Global("D0SpokenSpectator","GLOBAL",1)
~ THEN REPLY #67506 /* ~So what are you going to do now?~ */ GOTO 12
  IF ~  Dead("sahbeh01")
~ THEN REPLY #70455 /* ~Hey... didn't I kill you in the sahuagin city?~ */ GOTO 10
END

IF ~~ THEN BEGIN 5 // from: 4.2 6.0 6.1 10.1 11.1
  SAY #67502 /* ~Please... I've got a brain too, not just a bunch of eyes. I'm not going to fight you, of all people. Now that the good captain is dead, I'll just be on my merry way thank you very much. Things to go, places to do and all that.~ */
  IF ~~ THEN REPLY #67508 /* ~You mean I don't get to kill you?~ */ GOTO 7
  IF ~~ THEN REPLY #67509 /* ~So you're just going to let me pass unhindered?~ */ GOTO 7
  IF ~~ THEN REPLY #67510 /* ~I don't trust you. As soon as I turn my back, you'll come after me.~ */ GOTO 7
  IF ~~ THEN REPLY #70464 /* ~I see. So what are you going to do now?~ */ GOTO 12
END

IF ~~ THEN BEGIN 6 // from: 4.1 10.0 11.0
  SAY #67503 /* ~Oh, what? Did you really think I would cast that geas on myself too? That would be stupid.~ */
  IF ~~ THEN REPLY #67504 /* ~Then I suppose killing you is next on my list of things to do.~ */ GOTO 5
  IF ~~ THEN REPLY #67505 /* ~Very well, treacherous creature... prepare to die!~ */ GOTO 5
  IF ~~ THEN REPLY #67506 /* ~So what are you going to do now?~ */ GOTO 12
END

IF ~~ THEN BEGIN 7 // from: 5.0 5.1 5.2
  SAY #67511 /* ~Ha! You're way too powerful for me to even *THINK* about taking you on. Just don't collapse the whole mountainside until I'm out of here, all right?~ */
  IF ~~ THEN DO ~SetGlobal("SendaiCutScene3","GLOBAL",1)
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #70449 /* ~Oh, never mind that. I always wanted to say that, and there you go getting all upset. I just had a comment here, before this Bhaalspawn squashes you into so much mush.~ */
  IF ~~ THEN EXTERN ~SENGUA03~ 7
END

IF ~~ THEN BEGIN 9 // from:
  SAY #70451 /* ~Uh... yes. Anyhow, on the off chance that you *do* manage to kill the Bhaalspawn, won't Sendai just go to the matron mothers and take all the credit for her greedy little self?~ */
  IF ~~ THEN EXTERN ~SENGUA03~ 2
END

IF ~~ THEN BEGIN 10 // from: 4.4
  SAY #70456 /* ~Well, yes. Can't say I cared overmuch for that, although you *did* release me from one of the most boring tasks in Creation. Can't keep a good beholder down, I guess, eh? Heh heh.~ */
  IF ~Global("TurnHostile","AR6106",0)~ THEN REPLY #70458 /* ~How is it that you didn't die with the drow?~ */ GOTO 6
  IF ~~ THEN REPLY #70459 /* ~Then it is time for me to kill you again, evil beast!~ */ GOTO 5
  IF ~~ THEN REPLY #70460 /* ~I suppose not. What are you going to do now?~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 4.0
  SAY #70457 /* ~That's me. And can I say again thank you for releasing me from one of the most boring tasks in Creation? These drow will just never learn.~ */
  IF ~Global("TurnHostile","AR6106",0)~ THEN REPLY #70461 /* ~How is it that you didn't die with the drow?~ */ GOTO 6
  IF ~~ THEN REPLY #70462 /* ~Enough! I cannot let you continue to live, foul beast!~ */ GOTO 5
  IF ~~ THEN REPLY #70463 /* ~I suppose. What are you going to do now?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 4.3 5.3 6.2 10.2 11.2
  SAY #70465 /* ~Oh, you know. Find the nearest hive. Check out the ladies. The usual. You?~ */
  IF ~~ THEN REPLY #70466 /* ~The same.~ */ GOTO 13
  IF ~~ THEN REPLY #70467 /* ~I'm killing drow, I think.~ */ GOTO 13
  IF ~~ THEN REPLY #70468 /* ~Looking for power.~ */ GOTO 13
  IF ~~ THEN REPLY #70469 /* ~Fighting for my life. The usual.~ */ GOTO 13
  IF ~~ THEN REPLY #70470 /* ~Just get out of here.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2 12.3 12.4
  SAY #70471 /* ~Right. Don't take it personally, but I've got to go. Nature calls and all that. Just don't collapse the whole roof until after I'm gone, if you'd be so kind.~ */
  IF ~~ THEN DO ~SetGlobal("SendaiCutScene3","GLOBAL",1)
ForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END
