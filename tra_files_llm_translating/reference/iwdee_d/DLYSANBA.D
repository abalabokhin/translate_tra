// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DLYSANBA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLYSANBA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #18710 /* ~Welcome, traveler. May I be of service to you?~ */
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 2
  IF ~~ THEN REPLY #1422 /* ~Not right now, farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #1423 /* ~Welcome back, it's good to see you again. May I be of service to you?~ */
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 2
  IF ~~ THEN REPLY #1422 /* ~Not right now, farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0 3.1 4.1 5.5 6.4 7.4 8.4 9.4 10.4 11.0 12.1 13.0
  SAY #1427 /* ~I will help you if I can. What would you like to know?~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Lysan","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #1429 /* ~What can you tell me about this tavern?~ */ GOTO 11
  IF ~~ THEN REPLY #1430 /* ~I would like to know more about Kuldahar.~ */ GOTO 12
  IF ~~ THEN REPLY #1431 /* ~Have you heard any rumors you can share with me?~ */ GOTO 5
  IF ~~ THEN REPLY #1432 /* ~Nothing for now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #1433 /* ~I'm Lysan, the barmaid. If I may be of service to you, you need but ask.~ */
  IF ~~ THEN REPLY #1434 /* ~What do you do here, Lysan?~ */ GOTO 4
  IF ~~ THEN REPLY #1435 /* ~I would like to ask you some more questions.~ */ GOTO 2
  IF ~~ THEN REPLY #1436 /* ~Farewell for now.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #1437 /* ~As I said, I'm a barmaid. I help take care of the customers. I serve food and drinks, chat with folks, and listen to what they have to say. You learn a lot if you take the time to listen.~ */
  IF ~~ THEN REPLY #1438 /* ~Have you heard any rumors you can share with me?~ */ GOTO 5
  IF ~~ THEN REPLY #1435 /* ~I would like to ask you some more questions.~ */ GOTO 2
  IF ~~ THEN REPLY #1440 /* ~I will take my leave of you now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.3 4.0
  SAY #1441 /* ~Well... I hear tales. Folks have been talking about the recent avalanche, the haunted vale, missing folks, monsters, and Arundel.~ */
  IF ~~ THEN REPLY #1442 /* ~What are they saying about the avalanche?~ */ GOTO 6
  IF ~~ THEN REPLY #1443 /* ~A haunted vale? That sounds interesting.~ */ GOTO 7
  IF ~~ THEN REPLY #1444 /* ~Who or what is Arundel?~ */ GOTO 8
  IF ~~ THEN REPLY #1445 /* ~You say people are missing?~ */ GOTO 9
  IF ~~ THEN REPLY #1446 /* ~Are monsters a problem here?~ */ GOTO 10
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #1440 /* ~I will take my leave of you now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.0 8.0 9.0 10.0
  SAY #1449 /* ~I hear it was a bad one. The pass out of the valley's been blocked and won't be open again until... who knows when? Some folks are trapped here and none too happy about it. Not much that can be done though, just wait for spring and see if it clears enough for travel.~ */
  IF ~~ THEN REPLY #1450 /* ~You mentioned a haunted vale. Can you tell me about it?~ */ GOTO 7
  IF ~~ THEN REPLY #1451 /* ~Who is this Arundel you mentioned?~ */ GOTO 8
  IF ~~ THEN REPLY #1452 /* ~What were you saying about missing people?~ */ GOTO 9
  IF ~~ THEN REPLY #1453 /* ~You said something about monsters. Are they a problem here?~ */ GOTO 10
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #1440 /* ~I will take my leave of you now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.0 8.1 9.1 10.1
  SAY #1456 /* ~Most folks call it the Vale of Shadows. It's always dark there, like twilight or a moonlit night. Anyway, there are those who say spirits of the dead wander the vale. Folks don't go there anymore. They're afraid to. Maybe someone should do something about that...~ */
  IF ~~ THEN REPLY #1457 /* ~You spoke of the avalanche. What can you tell me about it?~ */ GOTO 6
  IF ~~ THEN REPLY #1451 /* ~Who is this Arundel you mentioned?~ */ GOTO 8
  IF ~~ THEN REPLY #1460 /* ~I would like to hear more about the missing people.~ */ GOTO 9
  IF ~~ THEN REPLY #1453 /* ~You said something about monsters. Are they a problem here?~ */ GOTO 10
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #1440 /* ~I will take my leave of you now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.2 6.1 7.1 9.2 10.2
  SAY #1464 /* ~Arundel... he's the local sage or hermit. I don't know rightly what to call him. Folks have a lot of respect for him though. Anyway, I guess he's taken an interest in a lot of the goings on around here of late. He's been seen out and about more than is usual for him. That's all I know.~ */
  IF ~~ THEN REPLY #1465 /* ~Earlier you mentioned an avalanche. Can you tell me about it?~ */ GOTO 6
  IF ~~ THEN REPLY #1466 /* ~I would like to hear more about the haunted vale you spoke of.~ */ GOTO 7
  IF ~~ THEN REPLY #1467 /* ~Did you say something about missing people earlier?~ */ GOTO 9
  IF ~~ THEN REPLY #1468 /* ~I believe you said monsters were of concern. Are they a problem here?~ */ GOTO 10
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #1440 /* ~I will take my leave of you now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.3 6.2 7.2 8.2 10.3
  SAY #1469 /* ~Aye, folks have been vanishing without a trace... I recall something about a man's wife gone missing. He packed up and left his home and all to go find her. Another is the smithy's young son. You might want to talk to him if you have an interest.~ */
  IF ~~ THEN REPLY #1465 /* ~Earlier you mentioned an avalanche. Can you tell me about it?~ */ GOTO 6
  IF ~~ THEN REPLY #1466 /* ~I would like to hear more about the haunted vale you spoke of.~ */ GOTO 7
  IF ~~ THEN REPLY #1451 /* ~Who is this Arundel you mentioned?~ */ GOTO 8
  IF ~~ THEN REPLY #1468 /* ~I believe you said monsters were of concern. Are they a problem here?~ */ GOTO 10
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #1440 /* ~I will take my leave of you now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.4 6.3 7.3 8.3 9.3
  SAY #1478 /* ~A sore subject that one is... It seems they're on the rise lately. More monsters are spotted in the surrounding countryside every day. Orcs, goblins, you know the like. It has people worried.~ */
  IF ~~ THEN REPLY #1465 /* ~Earlier you mentioned an avalanche. Can you tell me about it?~ */ GOTO 6
  IF ~~ THEN REPLY #1466 /* ~I would like to hear more about the haunted vale you spoke of.~ */ GOTO 7
  IF ~~ THEN REPLY #1451 /* ~Who is this Arundel you mentioned?~ */ GOTO 8
  IF ~~ THEN REPLY #1467 /* ~Did you say something about missing people earlier?~ */ GOTO 9
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #1440 /* ~I will take my leave of you now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 2.1
  SAY #1485 /* ~Why, this is the best tavern in all of Kuldahar. The food is good, the ale isn't watered down, and the service is friendly.~ */
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #1440 /* ~I will take my leave of you now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 2.2
  SAY #1488 /* ~I don't rightly know what to say about Kuldahar. It's a bit of a wonder. I'll give it that. The only thing that allows the town to survive is the great tree and the warmth it provides... It doesn't seem right somehow...~ */
  IF ~~ THEN REPLY #1489 /* ~Not right? What do you mean by that?~ */ GOTO 13
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #1440 /* ~I will take my leave of you now. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #1495 /* ~Oh, nothing really... I'm just... awed by the tree and all. Did you have more questions?~ */
  IF ~~ THEN REPLY #1496 /* ~Yes, if I may.~ */ GOTO 2
  IF ~~ THEN REPLY #1497 /* ~No, I think not. Farewell.~ */ DO ~EscapeArea()
~ EXIT
END
