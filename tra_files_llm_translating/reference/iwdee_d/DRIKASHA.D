// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DRIKASHA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRIKASHA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27038 /* ~Hmm. More pawns playing the Fool's game, I see... Oh, well, how may Rikasha serve you?~ */
  IF ~~ THEN REPLY #27039 /* ~What did you say your name was?~ */ GOTO 1
  IF ~~ THEN REPLY #27040 /* ~Fool's game? What are you talking about?~ */ GOTO 7
  IF ~~ THEN REPLY #27041 /* ~I seek a way out of these caverns. Do you know of one?~ */ GOTO 13
  IF ~~ THEN REPLY #27043 /* ~I am tired and need a place to rest. May I do so here?~ */ GOTO 23
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 24.0
  SAY #27045 /* ~I am Rikasha, retired warrior of the Jackals.~ */
  IF ~~ THEN REPLY #27046 /* ~Retired warrior?~ */ DO ~AddJournalEntry(27047,INFO)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #27048 /* ~Yes. I grow old, and I tire of the violence and bloodshed. I desire peace for my remaining years.~ */
  IF ~~ THEN REPLY #27049 /* ~You mentioned the Jackals. Who are they?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #27050 /* ~"Jackal" is what my people call themselves. We are born as jackals but later in life we can assume a warrior and a human form. You see me now in my warrior form.~ */
  IF ~  CheckStatGT(LastTalkedToBy,11,INT)
~ THEN REPLY #27051 /* ~I've heard of your race. I believe you're called jackalweres.~ */ GOTO 4
  IF ~  CheckStatLT(LastTalkedToBy,12,INT)
~ THEN REPLY #27052 /* ~You're a race of lycanthropes?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #27053 /* ~We prefer the term "Jackal." We are not were-creatures.~ */
  IF ~~ THEN REPLY #27054 /* ~So, you could change to a human or a jackal right now if you wanted to?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #27055 /* ~No. Lycanthropy is a disease that forces the change upon the afflicted. We are not diseased. It is within our nature to make this change.~ */
  IF ~~ THEN REPLY #27054 /* ~So, you could change to a human or a jackal right now if you wanted to?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #27058 /* ~I grow old and tired. The change... brings pain and is difficult. I choose to stay as I am now.~ */
  IF ~~ THEN REPLY #27060 /* ~When we first met, you mentioned a Fool's game. What were you talking about?~ */ GOTO 7
  IF ~~ THEN REPLY #27041 /* ~I seek a way out of these caverns. Do you know of one?~ */ GOTO 13
  IF ~~ THEN REPLY #27043 /* ~I am tired and need a place to rest. May I do so here?~ */ GOTO 23
  IF ~~ THEN REPLY #25784 /* ~I need healing. Can you help me?~ */ DO ~StartStore("Rikasha",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.1 6.0 24.1
  SAY #27064 /* ~I think you know very well what I'm talking about. Did the small one not lure you here? Do you deny that you now play his master's game?~ */
  IF ~~ THEN REPLY #27065 /* ~Let us suppose that I don't know what you're talking about. Explain yourself.~ */ DO ~SetGlobal("Know_Game","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #27067 /* ~Very well... The small one, Hobart, lures adventurers here with promises of fame, glory, and wealth. Upon arrival, they find themselves trapped and at the mercy of the master of the keep.~ */
  IF ~~ THEN REPLY #18915 /* ~Go on.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #27069 /* ~And so the game begins. The master assigns you a task. To complete the task, you must delve ever deeper into his demesne. To what purpose, I don't know...~ */
  IF ~~ THEN REPLY #27070 /* ~What can you tell me about Hobart?~ */ DO ~SetGlobal("Know_Hobart_lackey","GLOBAL",1)
AddJournalEntry(27071,INFO)
~ GOTO 10
  IF ~~ THEN REPLY #27041 /* ~I seek a way out of these caverns. Do you know of one?~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #27073 /* ~He came here many years ago. He sought a way out but could not find it. In the end, he became the master's lackey and now enjoys a limited freedom. I would not put my trust in the little one.~ */
  IF ~~ THEN REPLY #27074 /* ~What can you tell me about the master?~ */ DO ~AddJournalEntry(27077,INFO)
~ GOTO 11
  IF ~~ THEN REPLY #27041 /* ~I seek a way out of these caverns. Do you know of one?~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #27076 /* ~Only this. His rule here is absolute. We are all his prisoners, his slaves, or his servants. It just depends on your point of view.~ */
  IF ~~ THEN REPLY #27082 /* ~And what is your point of view, Rikasha?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #27083 /* ~In my youth, I was his servant. I knew no better than to serve him. In my prime, I was his slave. I knew better, but could not defy him. Now, in my fading years, I am his prisoner. I will no longer serve, but I cannot claim my freedom...~ */
  IF ~~ THEN REPLY #27088 /* ~Is there no way out of these caverns then?~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 0.2 6.1 9.1 10.1 12.0 24.2
  SAY #27089 /* ~Perhaps... If the portal could be opened...~ */
  IF ~~ THEN REPLY #27090 /* ~There is a portal here? How is that possible?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #27091 /* ~There was a time when my people lived upon the surface of the world. One day, the sky rained fire and the earth split asunder. Our city was ravaged, and parts of it sank beneath the earth. What few of us survived found ourselves trapped here.~ */
  IF ~~ THEN REPLY #7857 /* ~Go on.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #27095 /* ~We explored every inch of these caverns, but no path led back to the surface. We then tried to tunnel our way out, but the rock above had fused into a solid mass. Out of desperation, we decided to build a portal.~ */
  IF ~~ THEN REPLY #8660 /* ~Go on. I'm listening.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #27100 /* ~It was to be a simple device, capable of just reaching the surface above. With such a short range, the power requirements would be minimal. It took years, but we managed to do it. Unfortunately, it was our undoing...~ */
  IF ~~ THEN REPLY #27101 /* ~Oh? What happened?~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #27102 /* ~During our absence, humans had settled our lands and built the keep above. The portal opened into their inner sanctum. When my people stepped through, the humans mistook us for invaders. A terrible battle raged, and we were driven back through the portal.~ */
  IF ~~ THEN REPLY #27103 /* ~I see. What happened next?~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #27104 /* ~The humans pursued us as we fled and nearly decimated us. Satisfied that we were no longer a threat, they then dismantled the portal...~ */
  IF ~~ THEN REPLY #27105 /* ~Wait. They dismantled the portal?~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #27106 /* ~Yes, but hear me out... Years later, the master of the keep arrived. He studied the portal for some time and managed to reactivate it. Afterwards, he removed certain key components and scattered them throughout the caverns...~ */
  IF ~~ THEN REPLY #27108 /* ~Do you know what these components are?~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #27109 /* ~I'm sorry, but no. These events took place long before my lifetime. Perhaps a shaman of my people knows... but they would not reveal such secrets.~ */
  IF ~~ THEN REPLY #27110 /* ~Where can I find a shaman?~ */ DO ~SetGlobal("Know_Portal","GLOBAL",1)
~ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #27112 /* ~Return from whence you came. Seek the room with the standing stones. It is there that they reside. Be warned, however: They will not welcome you as I have done.~ */
  IF ~~ THEN REPLY #27113 /* ~One last question, Rikasha. Where can the portal be found?~ */ DO ~AddJournalEntry(27114,INFO)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #27115 /* ~Continue along this passage and seek the temple of the lake. The portal lies within.~ */
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 0.3 6.2 24.4
  SAY #27117 /* ~If you so desire, then feel free. I will see that you are not disturbed.~ */
  IF ~~ THEN REPLY #27118 /* ~I am grateful.~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 24 // from:
  SAY #27119 /* ~Rikasha greets you again. How may he serve you?~ */
  IF ~~ THEN REPLY #2556 /* ~Who are you again?~ */ GOTO 1
  IF ~  GlobalLT("Know_Game","GLOBAL",1)
~ THEN REPLY #27121 /* ~When we last spoke, you said something about a Fool's game. What were you talking about?~ */ GOTO 7
  IF ~  GlobalLT("Know_Portal","GLOBAL",1)
~ THEN REPLY #27041 /* ~I seek a way out of these caverns. Do you know of one?~ */ GOTO 13
  IF ~~ THEN REPLY #25784 /* ~I need healing. Can you help me?~ */ DO ~StartStore("Rikasha",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #27043 /* ~I am tired and need a place to rest. May I do so here?~ */ GOTO 23
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END
