// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DLIZARDK.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLIZARDK~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1376 /* ~Peoplesss! What are you doing? Cave belong to Lizard King Lissspen. Me.~ */
  IF ~~ THEN REPLY #1377 /* ~It belongs to the Lizard King, eh? How did you come to own it?~ */ DO ~SetGlobal("Throne_Room_Attack","AR4001",1)
~ GOTO 1
  IF ~~ THEN REPLY #1378 /* ~This cave is going to belong to Dead Lizard King unless you tell me what your people are doing here.~ */ DO ~SetGlobal("Throne_Room_Attack","AR4001",1)
~ GOTO 2
  IF ~~ THEN REPLY #1379 /* ~Did you take the villagers away from the valley?~ */ DO ~SetGlobal("Throne_Room_Attack","AR4001",1)
~ GOTO 3
  IF ~~ THEN REPLY #1380 /* ~Where did you learn to speak Common, you ignorant savage? I've seen idiotic goblins with better speech than you.~ */ DO ~SetGlobal("Throne_Room_Attack","AR4001",1)
~ GOTO 4
  IF ~~ THEN REPLY #1381 /* ~Whoops. I didn't realize this was your cave. I'll be leaving now. Farewell.~ */ DO ~SetGlobal("Throne_Room_Attack","AR4001",1)
AddJournalEntry(18315,INFO)
~ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1382 /* ~Yxunomei bring us here. She call us.~ */
  IF ~~ THEN REPLY #1383 /* ~Who is she? Is she your queen? What do you mean she "calls you"?~ */ DO ~AddJournalEntry(485,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #1384 /* ~I think I hear her calling me, too. Farewell.~ */ DO ~AddJournalEntry(1976,QUEST)
~ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1385 /* ~Proud peoples should no be ssso proud in presenccce of Lizard King. Lizard King are brave warrior many woundsss. Many human heartsss eaten after battle. Continue proud talk if wanting to have heart eaten.~ */
  IF ~~ THEN REPLY #1386 /* ~I'd like to see you try, you scaly abomination.~ */ DO ~AddJournalEntry(1977,INFO)
~ GOTO 6
  IF ~~ THEN REPLY #1387 /* ~I apologize, Lizard King. Please grant me some of your great wisdom.~ */ DO ~AddJournalEntry(4345,INFO)
~ GOTO 7
  IF ~~ THEN REPLY #1388 /* ~No, uh... no heart eating today, thank you. I have to be getting back to civilization now. Farewell.~ */ DO ~AddJournalEntry(4345,INFO)
~ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #1389 /* ~We take some for Yxunomei. Others taken for food.~ */
  IF ~~ THEN REPLY #1390 /* ~The village? You're eating the villagers?! What kind of monsters are you?~ */ DO ~AddJournalEntry(4348,QUEST)
~ GOTO 11
  IF ~~ THEN REPLY #1391 /* ~Well, that makes sense to me. Human flesh *is* pretty tasty, after all.~ */ DO ~IncrementGlobal("Tasty_Flesh","GLOBAL",-1)
IncrementGlobal("LAW","GLOBAL",-1)
AddJournalEntry(4348,QUEST)
~ GOTO 10
  IF ~~ THEN REPLY #1392 /* ~Who is she? Is she your queen?~ */ DO ~AddJournalEntry(485,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #2948 /* ~Hmm. Interesting. Well, have fun with those villagers. I need to be going now. Farewell.~ */ DO ~AddJournalEntry(4348,QUEST)
~ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #1393 /* ~Lizard King are sssmart as you, idiot. Common not the wordsss of my people. Like to sssee you try ssspeaking lizard tongue.~ */
  IF ~~ THEN REPLY #1394 /* ~I apologize, Lizard King. Please grant me some of your great wisdom.~ */ DO ~AddJournalEntry(4349,INFO)
~ GOTO 7
  IF ~~ THEN REPLY #1395 /* ~You're pretty touchy, aren't you? I was just going anyway. Farewell.~ */ DO ~AddJournalEntry(4349,INFO)
~ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 1.0 3.2
  SAY #1396 /* ~Yxunomei not our queen. She queen of the sssnakesss. Lizard King do Yxunomei'sss tasksss to get food for hisss people. Village providesss usss much food.~ */
  IF ~~ THEN REPLY #1397 /* ~The village? You're eating the villagers?!~ */ GOTO 9
  IF ~~ THEN REPLY #1398 /* ~Well, that makes sense to me. Human flesh *is* pretty tasty, after all.~ */ DO ~IncrementGlobal("Tasty_Flesh","GLOBAL",-1)
IncrementGlobal("LAW","GLOBAL",-1)
~ GOTO 10
  IF ~~ THEN REPLY #1399 /* ~Hmm. Interesting. Well, have fun with those villagers. I need to be going now. Farewell.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 2.0
  SAY #1400 /* ~Yesss, yesss. Abominationsss. If you only knew my tasssty friends. Lizard King grow tired of playing with food now. Your time hasss come.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.1 4.0
  SAY #1401 /* ~Giving praise to Lizard King not make me want eating you any lesss. Do not ssstruggle.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.4 1.1 2.2 3.3 4.1 5.2
  SAY #1402 /* ~Lizard King not let you leave. People ssstarving, need food. You understand, yesss? Hold ssstill...~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.0
  SAY #1403 /* ~Lizard people ssstarving. Lizard King mussst make thingsss right and ssserve Yxunomei to help hisss people. You interfere. Cannot allow thisss.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.1 5.1
  SAY #1404 /* ~Ha ha. You funny, try trick Lizard King. I eat you anyway. Not ssso funny now, is it? Sssorry, funny perssson.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.0
  SAY #1405 /* ~We kind of monsters eat people because you tasty. Hold still...~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
