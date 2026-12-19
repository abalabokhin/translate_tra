// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DWEENOG.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DWEENOG~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #6412 /* ~Aieee! Phew... no sneak up on Weenog like that.~ */
  IF ~~ THEN REPLY #6430 /* ~Goblin scum! Prepare to die you filthy runt!~ */ GOTO 1
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 4
  IF ~  Global("Know_Orrick","GLOBAL",1)
~ THEN REPLY #6432 /* ~I seek the mage called Orrick. I was told this was his tower.~ */ GOTO 2
  IF ~  Global("Know_Orrick","GLOBAL",0)
~ THEN REPLY #6433 /* ~Who lives here? Surely this tower cannot belong to you.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.3
  SAY #6413 /* ~P-please... no hurt Weenog. Please? Weenog just servant. Just work here. Just do chores... clean tower, make beds, cook tasty food for the master.~ */
  IF ~  Global("Know_Orrick","GLOBAL",1)
~ THEN REPLY #6434 /* ~The master? Would that be the mage known as Orrick?~ */ GOTO 5
  IF ~  Global("Know_Orrick","GLOBAL",0)
~ THEN REPLY #6435 /* ~The master? Who is your master?~ */ GOTO 6
  IF ~~ THEN REPLY #6441 /* ~You are a goblin! That is reason enough to end your miserable little life.~ */ GOTO 7
  IF ~~ THEN REPLY #6442 /* ~Stop your sniveling... I'm not going to hurt you.~ */ GOTO 9
END

IF ~~ THEN BEGIN 2 // from: 0.2 4.0 4.2
  SAY #6414 /* ~Yes. This is the home of the master. Weenog serves the master... cleans tower, makes beds, cooks tasty food for the master.~ */
  IF ~~ THEN REPLY #6445 /* ~I see. I wish to speak with Orrick.~ */ GOTO 8
  IF ~~ THEN REPLY #6446 /* ~How nice, a goblin housekeeper. Forgive me if I don't hand you my cloak. Now, where is this master of yours?~ */ GOTO 8
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3 4.1
  SAY #6415 /* ~No. Tower belongs to master. Weenog only servant... cleans tower, makes beds, cooks tasty food for the master.~ */
  IF ~~ THEN REPLY #6435 /* ~The master? Who is your master?~ */ GOTO 6
  IF ~~ THEN REPLY #6446 /* ~How nice, a goblin housekeeper. Forgive me if I don't hand you my cloak. Now, where is this master of yours?~ */ GOTO 8
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #6416 /* ~Me Weenog. Who you?~ */
  IF ~  Global("Know_Orrick","GLOBAL",1)
~ THEN REPLY #6451 /* ~I am <GABBER>. I seek the mage called Orrick. I was told this was his tower.~ */ GOTO 2
  IF ~  Global("Know_Orrick","GLOBAL",0)
~ THEN REPLY #6452 /* ~I am <GABBER>. Who lives here? Surely this tower cannot belong to you.~ */ GOTO 3
  IF ~  Global("Know_Orrick","GLOBAL",1)
~ THEN REPLY #6503 /* ~Never mind who I am. I've come to see Orrick. Does he live here?~ */ GOTO 2
  IF ~  Global("Know_Orrick","GLOBAL",0)
~ THEN REPLY #18318 /* ~Never mind who I am! Tell me what you are doing in this tower or I'll cut your ears off and feed them to you.~ */ GOTO 1
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0 9.0
  SAY #6417 /* ~Yes. Or-uck... the master. Great wizard, the master is. Weenog serves the master so one day he can be great wizard too.~ */
  IF ~~ THEN REPLY #6445 /* ~I see. I wish to speak with Orrick.~ */ GOTO 8
  IF ~~ THEN REPLY #34557 /* ~You? A great wizard? Ha! That's a good one.~ */ DO ~IncrementGlobal("Chaotic_Weenog_1","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
~ GOTO 10
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.1 3.0 9.1
  SAY #6418 /* ~Or-uck... the master. Great wizard, the master is. Weenog serves the master so one day he can be great wizard too.~ */
  IF ~~ THEN REPLY #6460 /* ~I see. Where might I find this great wizard?~ */ DO ~SetGlobal("Know_Orrick","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #34557 /* ~You? A great wizard? Ha! That's a good one.~ */ DO ~IncrementGlobal("Chaotic_Weenog_1","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
SetGlobal("Know_Orrick","GLOBAL",1)
~ GOTO 10
  IF ~~ THEN REPLY #6447 /* ~Whatever. Farewell.~ */ DO ~SetGlobal("Know_Orrick","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.2
  SAY #6420 /* ~Aiiiiieeeeee! Stay back! Weenog have rabies. No come near Weenog or he will bite!~ */
  IF ~~ THEN REPLY #6463 /* ~Come then, let me put you out of your misery.~ */ DO ~Enemy()
Attack(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #6470 /* ~All right, calm down. I'll let you live... for now.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 2.0 2.1 3.1 5.0 6.0 9.2 10.1 11.0 12.1 12.2
  SAY #6421 /* ~The master is in study... through door. Go in if you wants to speak with the master. Weenog not allowed in study. Master keeps powerful magicks in there. Books, papers, and wizard things that Weenog not understand.~ */
  IF ~~ THEN REPLY #6472 /* ~Thanks, Weenog. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.3 7.1
  SAY #6423 /* ~No hurt Weenog? Oh, thank you. The master will be pleased you no kill Weenog. Weenog is important... he cleans tower, makes beds, cooks tasty food for the master.~ */
  IF ~  Global("Know_Orrick","GLOBAL",1)
~ THEN REPLY #6434 /* ~The master? Would that be the mage known as Orrick?~ */ GOTO 5
  IF ~  Global("Know_Orrick","GLOBAL",0)
~ THEN REPLY #6435 /* ~The master? Who is your master?~ */ GOTO 6
  IF ~~ THEN REPLY #6446 /* ~How nice, a goblin housekeeper. Forgive me if I don't hand you my cloak. Now, where is this master of yours?~ */ GOTO 8
  IF ~~ THEN REPLY #6476 /* ~Get out of my way before I change my mind.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.1 6.1
  SAY #6424 /* ~No laugh at Weenog! You see... one day, wizard he will be. Weenog will smash houses and make big fires... all with magic waving of hands. Then all will fear Weenog.~ */
  IF ~~ THEN REPLY #6477 /* ~I hate to be the one to break this to you, but you see... you're a goblin. You have a brain the size of an acorn. There is no way you could ever be a wizard.~ */ GOTO 11
  IF ~~ THEN REPLY #6478 /* ~Sure. Whatever you say. Now, if you don't mind... I'd like to speak with your master.~ */ GOTO 8
  IF ~~ THEN REPLY #6479 /* ~Yes, well... good luck with your studies. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #6425 /* ~What? Weenog no understand.~ */
  IF ~~ THEN REPLY #6480 /* ~Exactly. Now, if you don't mind... I'd like to speak with your master.~ */ GOTO 8
  IF ~~ THEN REPLY #162 /* ~Yes. I think I should be leaving. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 12 // from:
  SAY #6428 /* ~Why you bother Weenog again? Cannot you see he has much chores to do?~ */
  IF ~  Global("Chaotic_Weenog_1","GLOBAL",1)
~ THEN REPLY #6483 /* ~Well, if it isn't the little goblin slave who wants to be a wizard. Learn any new spells lately? Heh heh.~ */ GOTO 13
  IF ~  Global("Know_Orrick","GLOBAL",1)
~ THEN REPLY #6494 /* ~I've come to see Orrick. Is he about?~ */ GOTO 8
  IF ~  Global("Know_Orrick","GLOBAL",0)
~ THEN REPLY #6495 /* ~I wish to speak to your master. Where might I find him?~ */ GOTO 8
  IF ~~ THEN REPLY #6497 /* ~Sorry, Weenog. I'll let you get back to work. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #6429 /* ~Weenog hate you. Go away.~ */
  IF ~~ THEN REPLY #6498 /* ~Very well. Farewell, oh mighty sorcerer Weenog.~ */ EXIT
END
