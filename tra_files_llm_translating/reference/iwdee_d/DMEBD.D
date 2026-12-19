// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DMEBD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMEBD~

IF ~  NumberOfTimesTalkedTo(0)
Global("Press_Preview","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21336 /* ~Tainted outlanders, leave this place at once! Your presence defiles the already corrupted barrow of my lord, Wylfdene!~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Soul","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #21337 /* ~What happened here?~ */ DO ~SetGlobal("Know_Soul","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #21338 /* ~I will do as you wish. Farewell.~ */ DO ~SetGlobal("Know_Soul","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21339 /* ~Who am I?! Know this, desecrator, I am Mebdinga, formerly of the Bear Tribe, sacrificed to attend to the great chieftain Wylfdene in his afterlife! Now leave this place at once!~ */
  IF ~~ THEN REPLY #21337 /* ~What happened here?~ */ GOTO 2
  IF ~~ THEN REPLY #21341 /* ~Why does our presence anger you?~ */ GOTO 4
  IF ~~ THEN REPLY #21342 /* ~I will trouble you no longer, spirit. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #21343 /* ~Our lord and master, Wylfdene, has risen from the sleep of death, the sleep from which no man should awaken. His rising compelled us to return to the Burial Isle.~ */
  IF ~~ THEN DO ~SetGlobal("Know_Soul","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #21344 /* ~It was not his spirit that lived on in the body. It was a poisoned soul... corrupt... LEAVE NOW! No more questions! You must depart immediately or face the wrath of this tomb's guardians!~ */
  IF ~~ THEN REPLY #21341 /* ~Why does our presence anger you?~ */ DO ~Enemy()
AddJournalEntry(34114,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #21345 /* ~I will go wherever I please and will leave when I choose to do so. I will not cater to the whims of a ghost.~ */ DO ~Enemy()
AddJournalEntry(34114,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #21346 /* ~Very well. We shall depart.~ */ DO ~AddJournalEntry(34114,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #21347 /* ~Only the dead are welcome here. Your souls have been tainted by contact with evil. Leave now!~ */
  IF ~~ THEN REPLY #21348 /* ~Of what evil do you speak?~ */ GOTO 6
  IF ~~ THEN REPLY #21349 /* ~I will not bow to the demands of a spectre. I will leave when I choose to do so.~ */ DO ~Enemy()
~ GOTO 5
  IF ~~ THEN REPLY #21350 /* ~I apologize for angering you. I will take my leave now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1 4.1 6.0 6.1
  SAY #21351 /* ~Enough! If you will not respect the purpose of this burial chamber, you will join the dead in serving as its guardians!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #21352 /* ~I speak of the same evil that befouled my lord's body. The stench of its touch is also on you. Go! The contagion you carry with you infects the land!~ */
  IF ~~ THEN REPLY #21353 /* ~I must know more about what has happened here.~ */ DO ~Enemy()
~ GOTO 5
  IF ~~ THEN REPLY #21349 /* ~I will not bow to the demands of a spectre. I will leave when I choose to do so.~ */ DO ~Enemy()
~ GOTO 5
  IF ~~ THEN REPLY #21355 /* ~I apologize for angering you. I will take my leave now. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Press_Preview","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #21356 /* ~Your lies stab into my heart like the sacrificial knife. You gave me your word that you would leave, and yet you dare to speak with me again. We cannot tolerate this.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  Global("Press_Preview","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #26532 /* ~Heed me, outlander. Although you have come far indeed, you may proceed no farther without the full version of Heart of Winter.~ */
  IF ~~ THEN REPLY #26533 /* ~So this is the end of the preview? How do you expect me to set things right if the land beyond this isle is closed to me?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #26534 /* ~I beg of you—write of what you have found in Lonelywood, what you have heard of the words of Wylfdene, and of the cries of the lost here on the Burial Isle in your Heart of Winter review. The call must go out to players, for the land is in dire need of heroes.~ */
  IF ~~ THEN REPLY #26535 /* ~What can they do?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #26536 /* ~They must discover what plagues our people and forestall the war that threatens to scar the land. If not... the skies shall run thick with souls of fallen warriors, and a great darkness shall consume us all.~ */
  IF ~~ THEN REPLY #26537 /* ~Very well. I shall see what I can do... word count and deadlines permitting, of course.~ */ EXIT
END
