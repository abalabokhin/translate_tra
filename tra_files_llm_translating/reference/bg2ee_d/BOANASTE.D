// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOANASTE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOANASTE~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21395 /* ~Hello, friends, might I have a word away from the ears of others? I would impart a fine bit of business your way.~ [VALENX02] */
  IF ~~ THEN REPLY #21396 /* ~Would you now? And what might this be?~ */ DO ~SetGlobal("SpawnBrus","GLOBAL",1)~ GOTO 1
  IF ~~ THEN REPLY #21398 /* ~Leave me. I have no time for your nonsense.~ */ DO ~SetGlobal("SpawnBrus","GLOBAL",1)~ GOTO 2
  IF ~~ THEN REPLY #21400 /* ~I am always interested in business. If there is profit in your words, I will listen.~ */ DO ~SetGlobal("SpawnBrus","GLOBAL",1)~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21401 /* ~Well, truthfully, it is not for me to say. At least, not in full measure. My mistress would have words with you... about concerns you have no doubt developed on your own.~ [VALENX06] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #21413 /* ~Ah, but you should make time in this instance. My mistress would speak with you, about some issues you have probably sought answers for on your own.~ [VALENX07] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #21416 /* ~Oh, there is profit to be sure. There are also answers, but they shall come from my mistress. She would have words with you.~ [VALENX08] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 3.0
  SAY #21418 /* ~She has watched you for a time, though she is not the only one. Those that you are asked to trust spy as openly or more so, and she offers a solution to your problems of privacy... among others.~ [VALENX09] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #21421 /* ~She is worthy of your trust. If you feel worthy of hers, come to the Graveyard District in the near future and she will speak her offer. Make your visit after the sky has darkened; she will not be there before then.~ [VALENX10] */
  IF ~~ THEN REPLY #21422 /* ~And who shall I say has sent me? I do not wish to be seen as an intruder.~ */ GOTO 6
  IF ~~ THEN REPLY #21423 /* ~Who is this mistress of yours? I would know her name before I go wandering through the Graveyard District.~ */ GOTO 7
  IF ~~ THEN REPLY #21424 /* ~Such an unseemly place. Why should the meeting be so inaccessible?~ */ GOTO 7
  IF ~~ THEN REPLY #21425 /* ~I will be there. Tell her she will not need to wait long.~ */ GOTO 8
  IF ~~ THEN REPLY #21426 /* ~I refuse. If there are words that need be said, she can come to me.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #21427 /* ~I am Valen, but she will not need as such when you arrive. She will know it is you. Farewell. We shall meet again.~ [VALENX11] */
  IF ~~ THEN DO ~AddJournalEntry(96386,QUEST)
SetGlobal("BodhiAppear","GLOBAL",1)
EscapeArea()
~ UNSOLVED_JOURNAL #34189 /* ~Meeting with Valen's mistress

A woman by the name of Valen has approached me, alluding that my current allies are untrustworthy and that her mistress can tell me more. She would not answer any of my questions, however, saying that her mistress would be the one to satisfy my curiosity.

If I am interested, I am to meet her mistress at night in the Graveyard District.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1 5.2
  SAY #21428 /* ~Questions, questions. All will be discussed in proper course. Meet where discussed, and you will have your answers.~ [VALENX12] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 5.3
  SAY #21429 /* ~I need tell her nothing. She will know when you arrive. Farewell and good journeys to you.~ [VALENX13] */
  IF ~~ THEN DO ~SetGlobal("BodhiAppear","GLOBAL",1)
EscapeArea()
~ UNSOLVED_JOURNAL #34188 /* ~Meeting with Valen's mistress

A strange woman has approached me and told me that another party is interested in aiding me, alluding to the fact that my current allies are not to be trusted... if I am interested, I am to meet her mistress at night in the Graveyard District and speak with her further.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.4
  SAY #21431 /* ~That is foolish and premature. Should you not hear the offer first? Granted, her meeting conditions are less than ideal, but so is your current circumstance. She will wait... for a time. ~ [VALENX14] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 7.0 9.0
  SAY #21434 /* ~Think on it, but the door is closing soon. Do not delay too long. Farewell.~ [VALENX15] */
  IF ~~ THEN DO ~SetGlobal("BodhiAppear","GLOBAL",1)
EscapeArea()
~ UNSOLVED_JOURNAL #34189 /* ~Meeting with Valen's mistress

A woman by the name of Valen has approached me, alluding that my current allies are untrustworthy and that her mistress can tell me more. She would not answer any of my questions, however, saying that her mistress would be the one to satisfy my curiosity.

If I am interested, I am to meet her mistress at night in the Graveyard District.~ */ EXIT
END
