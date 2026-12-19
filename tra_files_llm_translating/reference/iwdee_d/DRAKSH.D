// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DRAKSH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRAKSH~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27545 /* ~Ah, there you are. I'm so glad to see you. I was beginning to think that something terrible happened to you.~ */
  IF ~~ THEN REPLY #27556 /* ~How did you get inside the keep?~ */ GOTO 1
  IF ~~ THEN REPLY #27557 /* ~You're *glad* to see us?~ */ GOTO 7
  IF ~~ THEN REPLY #27558 /* ~What are you doing here?~ */ GOTO 9
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27546 /* ~How did I get in? That's easy. I came in through the secret entrance.~ */
  IF ~~ THEN REPLY #27559 /* ~What secret entrance?~ */ GOTO 2
  IF ~~ THEN REPLY #27560 /* ~You little sneak. Why didn't you tell us there was a secret way into the keep?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #27547 /* ~Well, if I told you, it wouldn't be a secret anymore, now would it? But forget about such trivial details. What's important now is the task at hand.~ */
  IF ~~ THEN REPLY #27561 /* ~You mean solving the Luremaster's second riddle.~ */ GOTO 3
  IF ~~ THEN REPLY #27562 /* ~You're right... we'd better get to it. Farewell, Hobart.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 2.0 7.0
  SAY #27548 /* ~Exactly. And I think I know where the answer lies.~ */
  IF ~~ THEN REPLY #27563 /* ~Really? Tell us.~ */ GOTO 4
  IF ~~ THEN REPLY #27564 /* ~Why are you suddenly being so helpful? A while ago, you couldn't care less if we lived or died.~ */ GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 3.0 8.0 9.0 10.0
  SAY #27549 /* ~First, you must do something for me. I've been looking for a key that is hidden somewhere inside this keep. I believe it must be upstairs, possibly within the bedchambers of the late lord himself.~ */
  IF ~~ THEN REPLY #27565 /* ~Why should we help you? You certainly haven't shown much interest in helping us.~ */ GOTO 5
  IF ~~ THEN REPLY #27566 /* ~Why is this key so important to you?~ */ GOTO 5
  IF ~~ THEN REPLY #27567 /* ~I don't understand. If you know where it is, why don't you get it yourself?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.2
  SAY #27550 /* ~Look, I don't have time for your ridiculous questions. I *need* this key. I *must* have it. Now are you going to get it for me or not?~ */
  IF ~~ THEN REPLY #27568 /* ~No, we're not. Find it yourself.~ */ GOTO 6
  IF ~~ THEN REPLY #27569 /* ~We're not going anywhere until you give us some answers.~ */ GOTO 6
  IF ~~ THEN REPLY #27570 /* ~I don't think I like your tone.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2
  SAY #27551 /* ~*growl* I knew this was a waste of time! Fine! We *will* find the key. And if you won't help us... you will die!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("keRakRev")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.1
  SAY #27552 /* ~Of course I am. We're old friends, aren't we? However, now is not the time for catching up. What's important now is the task at hand.~ */
  IF ~~ THEN REPLY #27561 /* ~You mean solving the Luremaster's second riddle.~ */ GOTO 3
  IF ~~ THEN REPLY #27562 /* ~You're right... we'd better get to it. Farewell, Hobart.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 2.1 7.1
  SAY #27553 /* ~Wait! Do not go just yet. I know how we can escape from this place. I can lead you out.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 9 // from: 0.2
  SAY #27554 /* ~Looking for a way out, just like you. And I think I may have found it.~ */
  IF ~~ THEN REPLY #27563 /* ~Really? Tell us.~ */ GOTO 4
  IF ~~ THEN REPLY #27564 /* ~Why are you suddenly being so helpful? A while ago, you couldn't care less if we lived or died.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 3.1 9.1
  SAY #27555 /* ~Of course I care. That's why I came in here... to find a means to escape this evil place.~ */
  IF ~~ THEN REPLY #27575 /* ~Well, have you found a way out?~ */ GOTO 4
END
