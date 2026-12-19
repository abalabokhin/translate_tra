// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DUSHAI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DUSHAI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 15 even though they appear after this state */
~Global("MetMendas","GLOBAL",1)
Global("DushTalk","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #21351 /* ~You are selling stolen goods?~ */
  IF ~~ THEN REPLY #21365 /* ~I see. Well, I'll be moving on, Sidge.~ */ GOTO 1
  IF ~~ THEN REPLY #21369 /* ~The Bloodscalp? Who is that?~ */ GOTO 3
  IF ~~ THEN REPLY #21373 /* ~I'll take your advice to heart, Sidge. See you some other time.~ */ GOTO 2
  IF ~~ THEN REPLY #21378 /* ~Then one of your wishes must be to die, too, because if you keep up that tone here, it'll be granted soon enough.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21381 /* ~Could you tell me where I am again?~ */
  IF ~~ THEN REPLY #21382 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #21383 /* ~Who runs this place?~ */ GOTO 4
  IF ~~ THEN REPLY #21384 /* ~No, I don't think so.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0
  SAY #21387 /* ~Gaelan Bayle~ */
  IF ~~ THEN REPLY #21388 /* ~Ye been here much? I don' be recognizin' ye.~ */ GOTO 6
  IF ~~ THEN REPLY #21389 /* ~Mmm... aren't you here to speak t' Renal?~ */ GOTO 7
  IF ~~ THEN REPLY #21390 /* ~I'm nae movin' an inch. I jus' spent half th' bleedin' morning being chased by one of 'em ambitious guards in th' Graveyard District. Phew!~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #21396 /* ~Would you now? And what might this be?~ */
  IF ~~ THEN REPLY #21398 /* ~Leave me. I have no time for your nonsense.~ */ GOTO 5
  IF ~~ THEN REPLY #21401 /* ~Well, truthfully, it is not for me to say. At least, not in full measure. My mistress would have words with you... about concerns you have no doubt developed on your own.~ [VALENX06] */ GOTO 8
  IF ~~ THEN REPLY #21403 /* ~Aye now... you looks like some kinda knight? What's a fella like you doin' here?~ */ GOTO 4
END

IF WEIGHT #2 /* Triggers after states #: 15 even though they appear after this state */
~Global("DushTalk","GLOBAL",1)
Global("MetMendas","GLOBAL",1)~ THEN BEGIN 4 // from: 0.3 1.1 3.2
  SAY #21404 /* ~I can barely tolerate the vileness of this place, never mind your existence. You'll quit your tongue when you so much as look in my direction, worm!~ */
  IF ~~ THEN REPLY #21405 /* ~I've spent all day sharpening these knives... what do you think?~ */ GOTO 13
  IF ~~ THEN REPLY #21406 /* ~Watch it... the Shadow Thieves don't tolerate idiots.~ */ GOTO 12
  IF ~PartyGoldGT(99)~ THEN REPLY #21407 /* ~Back off. I may be a woman, but I'm also a Shadow Thief, and I'm not to be trifled with!~ */ GOTO 9
  IF ~PartyGoldLT(100)~ THEN REPLY #22136 /* ~I... I see, my <PRO_LADYLORD>. Very well.~ */ GOTO 16
END

IF ~~ THEN BEGIN 5 // from: 1.2 3.0 13.0
  SAY #21409 /* ~You should speak to Renal.~ */
  IF ~~ THEN DO ~SetGlobal("DushTalk","GLOBAL",1)~ JOURNAL #22930 /* ~Perform Bodhi's tasks to receive her aid

I decided to give the merchant Vulova a chance to run and hide somewhere instead of killing him. He was ungrateful enough to sic his guards on me, but at least he's gone. Now all that remains is to return to Bodhi and hope that she's fooled by my ruse.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0
  SAY #21411 /* ~Gaal~ */
  IF ~~ THEN DO ~ForceSpell(LastTalkedToBy,WIZARD_WEB)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.1
  SAY #21416 /* ~Oh, there is profit to be sure. There are also answers, but they shall come from my mistress. She would have words with you.~ [VALENX08] */
  IF ~~ THEN REPLY #21417 /* ~Hello, pretty one! My... the people here are rather friendly, aren't they? Cheshire smiles from strangers.~ */ GOTO 13
  IF ~~ THEN REPLY #21420 /* ~I'm positive of it, my dear. I'm sure you have not seen one of my kind in all of your life, or perhaps your mother's before you.~ */ GOTO 12
  IF ~PartyGoldGT(99)~ THEN REPLY #21421 /* ~She is worthy of your trust. If you feel worthy of hers, come to the Graveyard District in the near future and she will speak her offer. Make your visit after the sky has darkened; she will not be there before then.~ [VALENX10] */ GOTO 9
  IF ~PartyGoldLT(100)~ THEN REPLY #22134 /* ~Very well... what is your plan?~ */ GOTO 16
END

IF ~~ THEN BEGIN 8 // from: 2.2 3.1 13.1
  SAY #21422 /* ~And who shall I say has sent me? I do not wish to be seen as an intruder.~ */
  IF ~~ THEN DO ~ForceSpell(LastTalkedToBy,WIZARD_WEB)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.2 7.2 13.2
  SAY #21426 /* ~I refuse. If there are words that need be said, she can come to me.~ */
  IF ~~ THEN DO ~TakePartyGold(100)~ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #21428 /* ~Questions, questions. All will be discussed in proper course. Meet where discussed, and you will have your answers.~ [VALENX12] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #21429 /* ~I need tell her nothing. She will know when you arrive. Farewell and good journeys to you.~ [VALENX13] */
  IF ~~ THEN DO ~SetGlobal("Dushover","GLOBAL",1)~ JOURNAL #22931 /* ~The drow summoning ritual

My clumsy attempt at turning Phaere in to Matron Ardulace has only resulted in Ardulace turning on me and the entire drow city being alerted to my presence. My disguise is up... I shall have to fight my way out of here now if I wish any chance at living.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 4.1 7.1
  SAY #21431 /* ~That is foolish and premature. Should you not hear the offer first? Granted, her meeting conditions are less than ideal, but so is your current circumstance. She will wait... for a time. ~ [VALENX14] */
  IF ~~ THEN DO ~SetGlobal("DushTalk","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 4.0 7.0
  SAY #21433 /* ~More important... such as joining one of the Royal Orders. Or perhaps earning a career in the military. Serving your lord or your god, as it were.~ */
  IF ~~ THEN REPLY #21464 /* ~Why would you want to go to Waterdeep? It's a crowded, dirty place filled to the walls with humanity. I can't think of anything less appealing.~ */ GOTO 5
  IF ~~ THEN REPLY #21465 /* ~Well, have you ever been there?~ */ GOTO 8
  IF ~~ THEN REPLY #21466 /* ~Well, no, but—~ */ GOTO 9
END

IF WEIGHT #3 /* Triggers after states #: 15 even though they appear after this state */
~Global("MetMendas","GLOBAL",0)~ THEN BEGIN 14 // from:
  SAY #21442 /* ~None taken, Keldorn. Were that all people were of as true of purpose as yourself.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("DushOver","GLOBAL",1)~ THEN BEGIN 15 // from:
  SAY #21467 /* ~Then there's no harm in seeing it at least once, is there?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 4.3 7.3
  SAY #22135 /* ~I have my own plans... Out of my way.~ */
  IF ~~ THEN DO ~SetGlobal("DushTalk","GLOBAL",1)~ EXIT
END
