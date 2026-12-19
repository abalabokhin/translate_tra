// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DVAARGLN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DVAARGLN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #26463 /* ~Hail and well met, strangers. My name is Varglann, humble scribe and scholar from the city of Luskan. I have just arrived in your lovely town on an errand of great importance. Perhaps you would be so kind as to furnish me with some information that may aid me in my task?~ */
  IF ~  CheckStatGT(LastTalkedToBy,13,INT)
~ THEN REPLY #26478 /* ~Just arrived, eh? Tell me, how'd you manage to get past the barbarians camped in Bremen's Run?~ */ GOTO 1
  IF ~~ THEN REPLY #26480 /* ~What kind of information do you seek?~ */ GOTO 2
  IF ~~ THEN REPLY #26481 /* ~Not interested. Farewell.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #26464 /* ~My means of travel are not important. On the other hand, the business that brings us to Lonelywood is *very* important.~ */
  IF ~~ THEN REPLY #26482 /* ~Us? I take it you are not alone?~ */ DO ~StartCutSceneMode()
StartCutScene("WizWar2")
~ EXIT
  IF ~~ THEN REPLY #26483 /* ~And what sort of business may that be?~ */ GOTO 2
  IF ~~ THEN REPLY #26484 /* ~Best of luck to you, then. Farewell.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #26466 /* ~I seek an old colleague of mine. I heard he may have relocated somewhere in this region. I thought perhaps I would drop in and surprise him... you know, to catch up on old times and such.~ */
  IF ~~ THEN REPLY #26485 /* ~Who is this colleague you seek?~ */ GOTO 3
  IF ~~ THEN REPLY #26486 /* ~Sorry, we can't help you. Farewell.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0 5.0
  SAY #26467 /* ~His name is Alacander, though I wouldn't be surprised if he's changed his name. Ever has he been the fickle one. You would surely remember him if you've met him. He's a thin, dark-haired man in his late forties. He is also a mage of considerable skill.~ */
  IF ~~ THEN REPLY #26487 /* ~I know of no mages in Lonelywood. You must have the wrong town.~ */ DO ~SetGlobal("Kieran_Protected","GLOBAL",1)
StartCutSceneMode()
StartCutScene("WizWar2")
~ EXIT
  IF ~  Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #26488 /* ~A mage, eh? Kieran, the innkeeper of the Whistling Gallows, certainly fits that description. Perhaps he's the one you seek.~ */ DO ~SetGlobal("Kieran_Betrayed","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #26468 /* ~An innkeeper? Ha! Very clever, my old friend... though not clever enough, I'm afraid. He's at the inn! You all know what to do! And remember... no witnesses!~ */
  IF ~~ THEN DO ~SetGlobal("Hosttower_Encounter","GLOBAL",2)
StartCutSceneMode()
StartCutScene("WizWar1")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2 1.2 2.1
  SAY #26469 /* ~Hold! I mean... please, do not leave just yet. My business here is quite urgent, and I do not have much time. I would *appreciate* any information that would help me locate my long lost colleague.~ */
  IF ~~ THEN REPLY #26489 /* ~Very well. Who is this colleague you seek?~ */ GOTO 3
  IF ~~ THEN REPLY #26490 /* ~And *I* would appreciate you stepping aside so we can go about our business.~ */ DO ~StartCutSceneMode()
StartCutScene("WizWar2")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #26470 /* ~That won't be necessary, Apheus. Their attempt at deception merely confirms my suspicion that Alacander is somewhere in the area. It is only a matter of time before we discover where he has hidden himself.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 8.0
  SAY #26471 /* ~Now... I'm feeling particularly generous today, so I'm going to offer you a deal. You will tell us exactly where to find our friend, and, in exchange, I promise that no one in this town shall come to harm. What say you?~ */
  IF ~~ THEN REPLY #26491 /* ~Sorry, I can't help you. Now if you don't mind, we've business of our own to tend to.~ */ GOTO 9
  IF ~~ THEN REPLY #26492 /* ~I'd sooner strike a deal with a pit-fiend. Now, I suggest you and your lackey leave town before I shove that wand so far up your robes, you'll be coughing up fireballs for weeks.~ */ GOTO 9
  IF ~  Global("Know_Mirror_Door","GLOBAL",2)
~ THEN REPLY #26493 /* ~Very well... since you'll probably find him anyway. I believe Kieran, the innkeeper at the Whistling Gallows, may be the man you seek.~ */ DO ~SetGlobal("Kieran_Betrayed","GLOBAL",1)
SetGlobal("Kieran_Protected","GLOBAL",0)
~ GOTO 11
END

IF ~~ THEN BEGIN 8 // from:
  SAY #26472 /* ~Calm yourself, Alpheus. There's no need for such heavy-handed tactics. These folk seem reasonable enough. Surely they see that it is in their best interest to cooperate.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 7.0 7.1
  SAY #26473 /* ~*sigh* Why must they always be so difficult?~ */
  IF ~~ THEN DO ~SetGlobal("Kieran_Protected","GLOBAL",1)
~ EXTERN ~DALPHEUS~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #26474 /* ~Very well. But dispatch them quickly. Alacander cannot be far off. The sooner we find him, the sooner we can remove his traitorous heart and return it to the Host Tower.~ */
  IF ~~ THEN DO ~Enemy()
StartCutSceneMode()
StartCutScene("WizWar3")
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.2
  SAY #26468 /* ~An innkeeper? Ha! Very clever, my old friend... though not clever enough, I'm afraid. He's at the inn! You all know what to do! And remember... no witnesses!~ */
  IF ~~ THEN DO ~SetGlobal("Hosttower_Encounter","GLOBAL",2)
StartCutSceneMode()
StartCutScene("WizWar4")
~ EXIT
END
