// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CELVAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CELVAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 9 13 14 15 16 even though they appear after this state */
~See("Minsc")
InParty("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
RandomNum(2,1)
Global("celvanminsc","AR0300",0)~ THEN BEGIN 0 // from:
  SAY #25448 /* ~"There once was a warrior true,
With the sense knocked out of him too.
But in a hamster he found
Some wisdom profound,
And now where goes he goes his Boo!"~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToCelvan","LOCALS",1)
SetGlobal("celvanminsc","AR0300",1)~ EXTERN ~MINSCJ~ 48
END

IF WEIGHT #12 /* Triggers after states #: 8 7 6 5 3 2 9 13 14 15 16 even though they appear after this state */
~True()
~ THEN BEGIN 1 // from:
  SAY #25453 /* ~Tee-hee hee!~ */
  IF ~~ THEN DO ~RunAwayFrom([PC],300)
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 9 13 14 15 16 even though they appear after this state */
~See("Jaheira")
InParty("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)
RandomNum(2,1)
Global("celvanjaheira","AR0300",0)
~ THEN BEGIN 2 // from:
  SAY #25454 /* ~"There once was an elf proud and fair;
Men withered once under her stare.
But she loved one man true,
And he died... as men do,
And now there is naught but grief there."~ */
  IF ~~ THEN DO ~SetGlobal("celvanjaheira","AR0300",1)~ EXTERN ~JAHEIRAJ~ 240
END

IF WEIGHT #7 /* Triggers after states #: 9 13 14 15 16 even though they appear after this state */
~See("Anomen")
InParty("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
RandomNum(2,1)
Global("celvananomen","AR0300",0)
~ THEN BEGIN 3 // from:
  SAY #25459 /* ~"There once was a man full of woes,
Strong and mighty he smote all his foes.
Soon he'll take his Test.
To him it's no jest.
If he'll pass, not even he knows."~ */
  IF ~~ THEN DO ~SetGlobal("celvananomen","AR0300",1)~ EXTERN ~ANOMENJ~ 122
END

IF ~~ THEN BEGIN 4 // from:
  SAY #25463 /* ~"There once was an elf of the Dark
Whose bite was far worse than her bark.
Left without a home,
on the surface she'll roam;
In the sun she might just make her mark."~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 14
END

IF WEIGHT #8 /* Triggers after states #: 9 13 14 15 16 even though they appear after this state */
~See("Aerie")
InParty("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)
Global("celvanaerie","AR0300",0)
~ THEN BEGIN 5 // from:
  SAY #25466 /* ~"There once was an elf who could fly;
Without wings, she was sure she would die.
But soon she'll have found
That it is on the ground
That her true destiny does lie."~ */
  IF ~~ THEN DO ~SetGlobal("celvanaerie","AR0300",1)~ EXTERN ~AERIEJ~ 28
END

IF WEIGHT #9 /* Triggers after states #: 9 13 14 15 16 even though they appear after this state */
~See("Keldorn")
InParty("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
RandomNum(2,1)
Global("celvankeldorn","AR0300",0)
~ THEN BEGIN 6 // from:
  SAY #25469 /* ~"There once was a knight pure of heart;
From his wife he is always apart.
Has his heart grown colder
As his deeds grew bolder?
What is finished can never restart."~ */
  IF ~~ THEN DO ~SetGlobal("celvankeldorn","AR0300",1)~ EXTERN ~KELDORJ~ 62
END

IF WEIGHT #10 /* Triggers after states #: 9 13 14 15 16 even though they appear after this state */
~See("Mazzy")
InParty("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
RandomNum(2,1)
Global("celvanmazzy","AR0300",0)
~ THEN BEGIN 7 // from:
  SAY #25471 /* ~"There once was a halfling so pure,
She's a paladin, as sure as she's sure.
If she's lucky one day,
Her goddess will smile and say
That the lack of one she'll no longer endure."~ */
  IF ~~ THEN DO ~SetGlobal("celvanmazzy","AR0300",1)~ EXTERN ~MAZZYJ~ 77
END

IF WEIGHT #11 /* Triggers after states #: 9 13 14 15 16 even though they appear after this state */
~See("Valygar")
InParty("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
RandomNum(2,1)
Global("celvanvalygar","AR0300",0)~ THEN BEGIN 8 // from:
  SAY #25473 /* ~"There once was a man so afraid
That his soul was to be soon waylaid;
See, the wizard's returned
In his sphere, he has learned,
But has he learned if a soul can be weighed?"~ */
  IF ~~ THEN DO ~SetGlobal("celvanvalygar","AR0300",1)~ EXTERN ~VALYGARJ~ 16
END

IF WEIGHT #4 /* Triggers after states #: 13 14 15 16 even though they appear after this state */
~Global("TalkedToCelvan","LOCALS",1)
RandomNum(2,1)
~ THEN BEGIN 9 // from:
  SAY #25480 /* ~"There once was a child of... of..."~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #25482 /* ~Oh my...~ */
  IF ~~ THEN REPLY #25484 /* ~What is it? How do you know so much about us?~ */ GOTO 11
  IF ~~ THEN REPLY #25485 /* ~Tell me what you know about us, or I'll knock you from one end of this city to the other!~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #25486 /* ~I... I... *giggle*... the gods speak! They speak and speak and speak and speak! To ME! Hee hee...~ */
  IF ~~ THEN DO ~RunAwayFrom([PC],300)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #25489 /* ~AAAAAHHHHH! DON'T MURDER ME! AAAAAHHHHH!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 14 15 16 even though they appear after this state */
~  See("rasaad")
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
RandomNum(2,2)
Global("OHR_celvan","LOCALS",0)
~ THEN BEGIN 13 // from:
  SAY #98354 /* ~"A man comes to a fork in his path
With no companions at all, save his wrath.
Will his enemy fall,
Or will he lose all?
You can't wash your hands in a bloodbath."~ */
  IF ~~ THEN DO ~SetGlobal("OHR_celvan","LOCALS",1)
~ EXTERN ~RASAADJ~ 310
END

IF WEIGHT #2 /* Triggers after states #: 15 16 even though they appear after this state */
~  See("Dorn")
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
RandomNum(2,2)
Global("OHD_celvan","LOCALS",0)
~ THEN BEGIN 14 // from:
  SAY #98499 /* ~"A blackguard obeys his patron's command,
Though he strains under constant demand.
With a choice to make
And his world at stake,
With whom shall the half-orc stand?"~ */
  IF ~~ THEN DO ~SetGlobal("OHD_celvan","LOCALS",1)
~ EXTERN ~DORNJ~ 14
END

IF WEIGHT #1 /* Triggers after states #: 16 even though they appear after this state */
~  See("hexxat")
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
RandomNum(2,2)
Global("OHH_celvan","LOCALS",0)
~ THEN BEGIN 15 // from:
  SAY #98217 /* ~"A woman trapped hundreds of years,
Awake and aware with mind's eyes and ears,
The darkness her friend
Till the bitter end,
An end she no longer fears."~ */
  IF ~~ THEN DO ~SetGlobal("OHH_celvan","LOCALS",1)
~ EXTERN ~HEXXATJ~ 261
END

IF WEIGHT #0 ~  See("Neera")
InParty("Neera")
IfValidForPartyDialogue("Neera")
RandomNum(2,2)
Global("OHN_celvan","LOCALS",0)
~ THEN BEGIN 16 // from:
  SAY #98400 /* ~"With no warning, a magical surging,
It comes regardless of urging.
Friends are burnt,
Yet lessons go unlearnt;
A new Neera will soon be emerging."~ */
  IF ~~ THEN DO ~SetGlobal("OHN_celvan","LOCALS",1)
~ EXTERN ~NEERAJ~ 429
END
