// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDIMP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDIMP~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #52109 /* ~Ahhh, here am I, here am I. Wondering you who I am must you be, yes? Servant loyal to the silver one forever! The silver one serve you, or her bidding do you, matters it does not.~ */
  IF ~PartyHasItem("MISC9t")~ THEN UNSOLVED_JOURNAL #6405 /* ~The drow summoning ritual

An imp claiming to come from the silver dragon appeared, telling me that in order for me to be able to flee the city with the eggs, Matron Ardulace must first be killed. Doing so will only leave me minutes to get out of the city before my disguise is revealed by the angry Handmaidens of Lolth. No doubt my chance will come during the ritual... cutting it close, indeed.~ */ GOTO 1
  IF ~!PartyHasItem("MISC9t")~ THEN UNSOLVED_JOURNAL #9649 /* ~The drow summoning ritual

An imp claiming to come from the silver dragon appeared, telling me that the eggs must be rescued before the ritual is completed and the eggs are sacrificed to the demon. The ritual will have to be stopped... and then the Matron Ardulace must be killed to lift the magical seal off the city. Once that is done, I will have only minutes to flee the city with the eggs before my disguise is discovered. Cutting it close, indeed.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #52110 /* ~Watching you, have I been. Most interesting a time, watching you. Tricky, tricky, tricky! Deceit upon deceit, the silver one's eggs safe from immediate harm they be.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #52111 /* ~Watching you, have I been. Most interesting, watching you has been. Time for action upon you almost is! Silver one's eggs rescued they must be!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #52112 /* ~But get them out of city you must! Closed magically, sealed, the city is. Dead the Matron Mother Ardulace's first must be, if leave you wish to.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #52113 /* ~Once dead the matron mother be, fleeing with eggs you should. Much anger from priestesses there will come... minutes you have, maybe, before revealed your disguise is. Quickly leaving you must be.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #52114 /* ~Stopping the ritual you must before to the demon given the eggs are! Dead the matron mother must be before leaving sealed city you can.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #52115 /* ~Taking eggs must you then, and fleeing. Much anger will the priestesses have, and minutes have you maybe before revealed your disguise is. Quickly moving you must.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 4.0 6.0
  SAY #52116 /* ~Failing the silver one if you do... coming to you, she will. Liking that, you will not. Saving eggs you must.~ */
  IF ~Dead("Phaere")~ THEN GOTO 8
  IF ~!Dead("Phaere")~ THEN GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #52117 /* ~Shhh! Quiet must I be! Coming, someone is! Ritual beginning soon, thinks I! Wishing you luck I am, manling!~ */
  IF ~~ THEN DO ~SetGlobal("udDrowPlot","GLOBAL",25)
Wait(2)
ApplySpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #52118 /* ~To the matron mother's daughter, go you must... waiting in the temple for you she is. Of the essence, time is very! Wishing you luck, am I, manling...~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DRYAD_TELEPORT)~ EXIT
END
