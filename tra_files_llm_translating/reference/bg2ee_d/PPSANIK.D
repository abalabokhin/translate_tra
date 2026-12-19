// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPSANIK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPSANIK~

IF ~~ THEN BEGIN 0 // from:
  SAY #53473 /* ~You?! The girl is free, and you have no claim on her. Leave us be!~ */
  IF ~~ THEN EXTERN ~PIRMUR02~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #53482 /* ~Speak not of my Claire as if she is an object! She is no longer Galvena's lackey! She is my love, and she is free of your foul touch!~ */
  IF ~~ THEN EXTERN ~PIRMUR02~ 2
END

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 2 // from:
  SAY #53509 /* ~Greetings, friend. I am Sanik. You must be new to fair Brynnlaw. Whom do I have the pleasure of addressing?~ */
  IF ~~ THEN REPLY #53522 /* ~I am <GABBER>. I've just recently arrived from Athkatla.~ */ GOTO 3
  IF ~~ THEN REPLY #53525 /* ~It is none of your affair. Excuse me.~ */ GOTO 4
  IF ~~ THEN REPLY #53526 /* ~I've been told that you might be able to give me some information that I require.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #53528 /* ~Welcome then! There will soon be a vacancy here in town, for I intend to leave at the earliest opportunity.~ */
  IF ~~ THEN REPLY #53531 /* ~Truly? What is it that causes you to flee?~ */ GOTO 6
  IF ~~ THEN REPLY #53533 /* ~I wish you a fair journey then. Now, if you'll excuse me.~ */ GOTO 4
  IF ~~ THEN REPLY #53536 /* ~I was told that you might be able to provide information for me.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.1 5.2
  SAY #53542 /* ~As you say. Farewell, then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2 3.2 11.1
  SAY #53545 /* ~That depends on what it is that you wish to know. I am but a simple merchant and trader.~ */
  IF ~~ THEN REPLY #53561 /* ~Do you trade with the asylum?~ */ GOTO 8
  IF ~~ THEN REPLY #53565 /* ~I wish to enter the asylum. I have reason to believe that a friend of mine is held there.~ */ GOTO 8
  IF ~~ THEN REPLY #53567 /* ~Perhaps I have bothered the wrong person. Excuse me.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 3.0 9.0 10.0 11.0
  SAY #53569 /* ~"Flee" is not a word I like. It is merely a misunderstanding with a local guildmistress. My new wife and I shall take an extended trip until things settle.~ */
  IF ~~ THEN GOTO 12
END

IF ~Global("SpawnAssasin","ar1602",1)~ THEN BEGIN 7 // from:
  SAY #53571 /* ~What treachery is this? Who are you?~ */
  IF ~~ THEN EXTERN ~PIRMUR02~ 0
END

IF ~~ THEN BEGIN 8 // from: 5.0 5.1
  SAY #53574 /* ~Spellhold? I supply them with their basic needs, such as food and spell components. Some sort of magic is being planned for the place. The orders have recently increased manyfold.~ */
  IF ~~ THEN REPLY #53577 /* ~I need to gain entrance to the place. Do you have any idea how I might do so?~ */ GOTO 9
  IF ~~ THEN REPLY #53579 /* ~What do you suppose is happening there?~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #53581 /* ~Perhaps so, if the need is true. There is little to worry about, for I must vacate the town very soon.~ */
  IF ~~ THEN REPLY #53583 /* ~From what do you flee?~ */ GOTO 6
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #53585 /* ~I don't know and, to be frank, I care even less. My business with Spellhold is finished, for I must leave town rather quickly.~ */
  IF ~~ THEN REPLY #53586 /* ~From what do you flee?~ */ GOTO 6
END

IF ~Global("SpawnAssasin","ar1602",0)~ THEN BEGIN 11 // from:
  SAY #53590 /* ~So you return, my friend. Be quick, if you please, for I must leave town in but a short time.~ */
  IF ~~ THEN REPLY #53592 /* ~From what do you flee?~ */ GOTO 6
  IF ~~ THEN REPLY #53593 /* ~I have been told that you may be able to provide me with the information that I seek.~ */ GOTO 5
END

IF ~~ THEN BEGIN 12 // from: 6.0
  SAY #56587 /* ~What in the...? Is someone behind me?~ */
  IF ~~ THEN DO ~SetGlobal("SpawnAssasin","ar1602",1)
StartCutSceneMode()
StartCutScene("cut51a")~ EXIT
END
