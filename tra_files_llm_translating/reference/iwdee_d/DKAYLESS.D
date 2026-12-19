// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DKAYLESS.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DKAYLESS~

IF ~  NumberOfTimesTalkedTo(0)
Global("K_Done","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #8354 /* ~Adventurers? Here in the Hand of the Seldarine? You must have fought past the horde below. Battle ready, I take it? Tell me, why are you here?~ */
  IF ~~ THEN REPLY #8355 /* ~We seek to find Larrel. Evil stalks the land, and we need his powers to find the source.~ */ GOTO 1
  IF ~~ THEN REPLY #8357 /* ~Very battle ready, I might add. More than adequate to deal with another ghost if she thinks to attack us.~ */ DO ~AddJournalEntry(14416,QUEST)
~ GOTO 2
  IF ~~ THEN REPLY #8358 /* ~We seek Larrel, the only one who can summon forth the divining power of the Heartstone Gem.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8359 /* ~A noble cause. That's something my heart has yearned for—what I wouldn't give to ride once again for such causes. Well met, adventurers. My name is Kaylessa. I am... was... the weapons master of the Hand.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8360 /* ~A hearty lot you are! It's good to see the fighting spirit still alive after so many decades. That same spirit used to drive all my thoughts and actions... before the fall. My name is Kaylessa. I am... was... the weapons master of the Hand.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8362 /* ~Hmmm. I don't know much about this Heartstone Gem, but it must be powerful indeed if only Larrel can use its powers. My name is Kaylessa. I am... was... the weapons master of the Hand.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 3.0 10.1 12.1
  SAY #8363 /* ~With that all said, you must have some questions that need answering.~ */
  IF ~~ THEN REPLY #8364 /* ~Well met, Kaylessa. We would know more about you—you're very different from most of the spirits we've encountered here.~ */ GOTO 5
  IF ~~ THEN REPLY #8366 /* ~As we had mentioned, we need to find Larrel. Can you help us?~ */ GOTO 8
  IF ~~ THEN REPLY #8367 /* ~Unfortunately my questions will have to wait for now. Farewell, Kaylessa.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0 17.0
  SAY #8368 /* ~When the Hand was at the pinnacle of its glory, I trained my people in the ways of combat. No one could best my deftness with the sword or my accuracy with the bow.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #8369 /* ~All my soldiers were honed to perfection. When we were called to battle, it did not take long before our enemies found their forces in chaos and retreat.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #8370 /* ~Those days are long gone now. Any of my soldiers that remain are twisted shadows of their former selves. I differ from them only in that I have retained my senses. It is a curse, knowing what we've become and powerless to do anything about it.~ */
  IF ~~ THEN REPLY #8371 /* ~Kaylessa, I'd like to talk about how to find Larrel. Perhaps something can be done to help you if we find him.~ */ GOTO 8
  IF ~~ THEN REPLY #8372 /* ~You have my sympathies, Kaylessa. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.1 7.0 17.1
  SAY #8373 /* ~Finding Larrel will not be easy. When the Hand fell, he was damned. He is now a Baelnorn, an elven lich-like creature doomed to live forever. How this came about? I do not know.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #8374 /* ~You may have seen Larrel as you have explored the Hand, but what you saw is not truly him—it is more a "sending," a figment of himself that wanders the Hand. Larrel—the true Larrel—is atop Labelas Tower.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #8375 /* ~Every time I have seen Larrel's sending, it has rambled on like a village idiot—with one exception. Once, it mentioned something about Larrel's great astrolabe and how it was no longer turning.~ */
  IF ~~ THEN REPLY #8376 /* ~Can you tell me more about Larrel's astrolabe?~ */ GOTO 11
  IF ~~ THEN REPLY #8377 /* ~Kaylessa, I have other questions for you.~ */ GOTO 4
  IF ~~ THEN REPLY #8378 /* ~Very interesting. I must depart for now.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #8379 /* ~Larrel's astrolabe is a wondrous device constructed to help him and his wizards research space and time. As I recall, Larrel and his wizards were using it during the last days of the Hand.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #8380 /* ~In the aftermath of the Hand's destruction, I found this piece of machinery, which I believe to be a piece of Larrel's astrolabe. After seeing the state of mind of most everyone left in the Hand, I have held onto it and guarded it. The last thing I wanted was someone using the power held within this piece to cause further harm to the Hand.~ */
  IF ~  Global("KaylessaQuest","GLOBAL",0)
~ THEN REPLY #8381 /* ~Kaylessa, we may need that item if we are to have Larrel help us.~ */ GOTO 13
  IF ~~ THEN REPLY #8382 /* ~I'd like to ask some other questions.~ */ GOTO 4
  IF ~~ THEN REPLY #8383 /* ~Many thanks for your time. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #8385 /* ~Your intentions may be noble, but I'm afraid I cannot entrust you with this item yet. You will need to prove yourselves first.~ */
  IF ~~ THEN REPLY #8386 /* ~How?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #8387 /* ~The elves atop this tower were among my most dedicated soldiers. Whatever curse befell the Hand not only twisted their bodies, but twisted their minds as well. They act and live as if in the final moments of the Hand. Forever prepared to defend against any intrusion to this tower.~ */
  IF ~~ THEN REPLY #8388 /* ~What of them?~ */ DO ~SetGlobal("KaylessaQuest","GLOBAL",1)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #8389 /* ~My soldiers do not deserve what has befallen them—they deserve to die in battle. They would want to meet their end with steel in their hands upon the battlefield. I would ask that you climb the tower and send them to eternal rest.~ */
  IF ~  GlobalGT("SPRITE_IS_DEADELVEN_SOLDIER","GLOBAL",24)
Global("K_Done","GLOBAL",0)
~ THEN REPLY #8399 /* ~Kaylessa, I have already encountered your soldiers on the upper levels. They all fought with great honor. They rest in peace now.~ */ DO ~AddXP2DA("Level_8_Hard")
DisplayStringNoNameDlg(Myself,8142)
SetGlobal("K_Done","GLOBAL",1)
AddJournalEntry(14415,QUEST_DONE)
EraseJournalEntry(14416)
~ GOTO 18
  IF ~~ THEN REPLY #8390 /* ~I will put them to rest as you wish.~ */ DO ~AddJournalEntry(14416,QUEST)
~ GOTO 16
  IF ~~ THEN REPLY #8391 /* ~Let me think about it. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #8392 /* ~You have my heartfelt thanks. Return to me when my soldiers are at peace.~ */
  IF ~~ THEN EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("K_Done","GLOBAL",0)
~ THEN BEGIN 17 // from:
  SAY #8393 /* ~I see you have returned, adventurers.~ */
  IF ~~ THEN REPLY #8394 /* ~Greetings once again, Kaylessa. You had mentioned you were the Hand's weapon master?~ */ GOTO 5
  IF ~~ THEN REPLY #8395 /* ~We still seek to find Larrel. Can you help us?~ */ GOTO 8
  IF ~  GlobalGT("SPRITE_IS_DEADELVEN_SOLDIER","GLOBAL",24)
Global("KaylessaQuest","GLOBAL",1)
Global("K_Done","GLOBAL",0)
~ THEN REPLY #8396 /* ~Kaylessa, your soldiers all fought with great honor. Their suffering has ended, and they rest now.~ */ DO ~AddXP2DA("Level_8_Hard")
DisplayStringNoNameDlg(Myself,8142)
SetGlobal("K_Done","GLOBAL",1)
AddJournalEntry(14417,QUEST_DONE)
EraseJournalEntry(14416)
~ GOTO 18
  IF ~~ THEN REPLY #8397 /* ~Good to see you, Kaylessa. I must depart.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 15.0 17.2
  SAY #8398 /* ~I thank you for helping with one of my last tasks in this realm. Before I give you your reward, I would have you help me one last time. With my soldiers at rest, there is only one thing left for me to do—to join them. I would ask for the honor of dying in battle.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
