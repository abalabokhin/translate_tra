// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSKALD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSKALD~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21357 /* ~Leave this place, outsider. The living are not welcome here.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #21358 /* ~Why are we not welcome?~ */ GOTO 2
  IF ~  Global("Know_Edion","GLOBAL",1)
~ THEN REPLY #21359 /* ~What about Edion? Why do you allow him to live on the island?~ */ GOTO 3
  IF ~~ THEN REPLY #21360 /* ~We shall take our leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #21361 /* ~I am the spirit of Skaldar, shaman of the Wolf Tribe. I died many years ago in a great battle with the Elk Tribe. My remains were placed on this once-hallowed ground as a tribute to my valor.~ */
  IF ~~ THEN REPLY #21362 /* ~What do you mean, "once-hallowed"?~ */ GOTO 2
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",8)
~ THEN REPLY #21363 /* ~We're looking for a shaman named Hjollder. Have you seen him?~ */ GOTO 4
  IF ~~ THEN REPLY #21364 /* ~I must leave now. Farewell, Skaldar.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #21365 /* ~Not long ago, one of our chieftains rose from his barrow, possessed by a foreign spirit. His spirit left a black mark on this land, like a wild wolf's footprint in the snow. You carry that same mark on you.~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",8)
~ THEN REPLY #21366 /* ~We are looking for a shaman named Hjollder. Do you know where he is?~ */ DO ~SetGlobal("Know_Soul","GLOBAL",1)
AddJournalEntry(34118,QUEST)
~ GOTO 4
  IF ~~ THEN REPLY #21367 /* ~Is there any way to get rid of this mark and restore sanctity to the island?~ */ DO ~SetGlobal("Know_Soul","GLOBAL",1)
AddJournalEntry(34118,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #21369 /* ~I will leave this place as soon as I am able. Farewell.~ */ DO ~SetGlobal("Know_Soul","GLOBAL",1)
AddJournalEntry(34118,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #21370 /* ~Edion is a walking dead man, more a part of our world than yours. We would have destroyed him for his foolishness, but he is a powerful wizard, in league with strange forces. Bah! All wizards should be destroyed before they become too powerful.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 1
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",8)
~ THEN REPLY #21366 /* ~We are looking for a shaman named Hjollder. Do you know where he is?~ */ GOTO 4
  IF ~~ THEN REPLY #21372 /* ~Indeed. I will take my leave now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.0 3.1
  SAY #21373 /* ~No. The only living spirit I have sensed here is that of another tainted outsider to the northeast. No shaman would allow himself to be infected in such a way. You must leave us now. Get off of this island.~ */
  IF ~~ THEN REPLY #21374 /* ~But... I have more questions for you.~ */ GOTO 6
  IF ~~ THEN REPLY #21375 /* ~I will not accept orders from you, barbarian.~ */ GOTO 6
  IF ~~ THEN REPLY #21376 /* ~I will do so. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #21377 /* ~Do not ask foolish questions. The sanctity of our holy sites is like the virginity of those who lie with our dead chieftains. Once it is lost, nothing can be done to restore it. A spoiled fish will never be fresh again. As for the mark, find he who carries the spirit. Destroy the spirit, and you will eventually be cleansed. Go now.~ */
  IF ~~ THEN REPLY #21378 /* ~I have more questions for you.~ */ GOTO 6
  IF ~~ THEN REPLY #21380 /* ~I will leave when I feel like leaving. No sooner, no later.~ */ GOTO 6
  IF ~~ THEN REPLY #21381 /* ~Thank you for your help. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0 4.1 5.0 5.1
  SAY #21382 /* ~When I told you that the living were not welcome here, you must not have understood. I will say it again. Leave, tainted outlanders, or the spirits of this island will rend you limb from limb.~ */
  IF ~~ THEN REPLY #21383 /* ~Cease your threats. They carry no weight with me.~ */ GOTO 7
  IF ~~ THEN REPLY #21384 /* ~Very well. I will leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0 8.0 8.1
  SAY #21385 /* ~If that is the case, you are a disrespectful fool who deserves to die. When you are in the throes of death, do not cry. I warned you about what would happen.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 8 // from:
  SAY #21388 /* ~Why have you returned here? I told you to leave. Are all foreigners as lacking in respect as you are?~ */
  IF ~~ THEN REPLY #21389 /* ~No, it's just me.~ */ GOTO 7
  IF ~~ THEN REPLY #21390 /* ~I grow tired of your complaints, ghost.~ */ GOTO 7
  IF ~~ THEN REPLY #21391 /* ~I apologize. I will leave now. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(1)
~ THEN BEGIN 9 // from:
  SAY #21392 /* ~Your foolishness astounds me. Twice, I have told you to leave. Yet, like the carrion birds, you return. You are a scavenger, and will die a scavenger's death.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
