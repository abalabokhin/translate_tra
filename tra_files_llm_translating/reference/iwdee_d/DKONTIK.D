// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DKONTIK.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DKONTIK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #9214 /* ~I am Kontik, a servant of Auril. I do not wish to be disturbed. Leave here or suffer the consequences.~ */
  IF ~~ THEN REPLY #8806 /* ~I would ask you some questions.~ */ GOTO 2
  IF ~~ THEN REPLY #9218 /* ~What consequences?~ */ GOTO 3
  IF ~~ THEN REPLY #9150 /* ~Very well. Farewell.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #9217 /* ~I told you before that I did not wish to be disturbed. You have chosen to ignore me. Why?~ */
  IF ~~ THEN REPLY #8806 /* ~I would ask you some questions.~ */ GOTO 2
  IF ~~ THEN REPLY #9220 /* ~Never mind, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #9216 /* ~No. I have no time for you. This is your last warning. Leave here or suffer the consequences.~ */
  IF ~~ THEN REPLY #9218 /* ~What consequences?~ */ GOTO 3
  IF ~~ THEN REPLY #1502 /* ~Very well, farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.0
  SAY #9222 /* ~It is said that life experience is the best teacher. So, experience this. Children of Auril! Slay these intruders!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
AddJournalEntry(20452,INFO)
~ EXIT
END

IF WEIGHT #0 ~  Global("SPRITE_IS_DEADLysan","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #9223 /* ~So, at last we meet. I am Kontik, and I greet you.~ */
  IF ~~ THEN REPLY #9224 /* ~You were expecting me?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #9225 /* ~Oh, yes. Your coming was foretold to me. I have been waiting for your arrival.~ */
  IF ~~ THEN REPLY #9226 /* ~Foretold by whom?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #9227 /* ~The goddess. She cast her gaze into the future and saw our paths cross here. Thus she bid me to journey here. To await your coming.~ */
  IF ~~ THEN REPLY #9228 /* ~Who is this goddess you speak of?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #9229 /* ~Why, Auril of course... She welcomes you.~ */
  IF ~~ THEN REPLY #9230 /* ~Auril, the Frostmaiden? To what does she welcome me?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #9231 /* ~To the chill of her embrace, to the cold of her bosom, and to the black ice of her frozen heart. She has prepared a place of honor for the *bastards* who slew her chosen, Lysan... Did you think you could slay a child of Auril and not feel Her wrath? Die, wretched fools! Die that Auril may feast on your souls!~ */
  IF ~~ THEN REPLY #9232 /* ~If anyone is to die here it is to be you, Kontik!~ */ DO ~Enemy()
AddJournalEntry(16551,INFO)
~ EXIT
END
