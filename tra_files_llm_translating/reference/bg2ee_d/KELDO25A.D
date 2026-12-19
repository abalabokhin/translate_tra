// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KELDO25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KELDO25A~

IF ~Global("KeldornSummoned","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #65380 /* ~So it has come to this. I have heard the cries raised up against the Bhaalspawn across the land, and I thought of you. I am pleased to see you unharmed. Have you a need, then, for an old paladin?~ [KELD2501] */
  IF ~!Alignment(Player1,MASK_EVIL)~ THEN REPLY #65381 /* ~Yes, I do. Your aid would be helpful.~ */ DO ~SetGlobal("KeldornSummoned","GLOBAL",2)~ GOTO 1
  IF ~Alignment(Player1,MASK_EVIL)~ THEN REPLY #65382 /* ~Yes, I do. Your aid would be helpful.~ */ DO ~SetGlobal("KeldornSummoned","GLOBAL",2)~ GOTO 2
  IF ~~ THEN REPLY #65383 /* ~What does the Order have to say about me?~ */ DO ~SetGlobal("KeldornSummoned","GLOBAL",2)~ GOTO 3
  IF ~~ THEN REPLY #65384 /* ~I can use your help... if you can control your judgmental side.~ */ DO ~SetGlobal("KeldornSummoned","GLOBAL",2)~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0 4.0
  SAY #65385 /* ~I am willing to stand by your side, yes. It is my hope that you will continue to battle against the dark forces which rage in your soul. You have done much that is worthy, after all, and I could do no less than support you.~ */
  IF ~~ THEN REPLY #65390 /* ~Then join with me and let's go.~ */ GOTO 5
  IF ~~ THEN REPLY #65391 /* ~Then wait here for now. I will deal with you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.1 4.1
  SAY #65393 /* ~You have much that is dark within your soul. It is my hope that, in the end, you will serve the good whether you intend to or not. It is not my place to stand as your judge, so I can do no less than stand by your side.~ */
  IF ~~ THEN REPLY #65396 /* ~Then join with me and let's go.~ */ GOTO 5
  IF ~~ THEN REPLY #65397 /* ~Then wait here for now. I will deal with you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #65398 /* ~The Order bids its members to be wary. It calls you dangerous, a threat to the stability of the land. And it is right, <CHARNAME>. Whether you serve the good or evil, the Order is correct in this judgment.~ */
  IF ~!Alignment(Player1,MASK_EVIL)~ THEN REPLY #65399 /* ~So will you help me, then, or not?~ */ GOTO 1
  IF ~Alignment(Player1,MASK_EVIL)~ THEN REPLY #65400 /* ~So will you help me, then, or not?~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #65401 /* ~I have restrictions that are placed upon me by the very position that I hold. I cannot control this any more than you can control the stranglehold that your strange, divine blood has upon your destiny.~ */
  IF ~!Alignment(Player1,MASK_EVIL)~ THEN REPLY #65403 /* ~Does that mean you will help me or not?~ */ GOTO 1
  IF ~Alignment(Player1,MASK_EVIL)~ THEN REPLY #65404 /* ~Does that mean you will help me or not?~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 1.0 2.0 7.0
  SAY #65405 /* ~As you wish. Lead on, my friend.~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.1 2.1
  SAY #65406 /* ~You wish me to wait here? I would serve better, I think, either at your side or at home with my family. But if you feel this is best, I will remain here for the moment.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1561.1475])
Face(2)~ EXIT
END

IF ~Global("KeldornSummoned","GLOBAL",2)~ THEN BEGIN 7 // from:
  SAY #65409 /* ~Is it time for us to go? Call it the vanity of an old veteran, if you will, but I have the sense that great danger lies ahead for us yet.~ [KELD2514] */
  IF ~~ THEN REPLY #65412 /* ~Let's go, then.~ */ GOTO 5
  IF ~~ THEN REPLY #65413 /* ~Actually, continue waiting here for a while yet.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #65414 /* ~If you feel it must be so. Take care, then, my friend.~ */
  IF ~~ THEN EXIT
END
