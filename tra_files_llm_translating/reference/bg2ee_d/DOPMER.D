// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DOPMER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOPMER~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16585 /* ~Oh, ah, no. Perhaps I should be leaving.~ */
  IF ~~ THEN REPLY #16586 /* ~Jail Cell Key~ */ DO ~SetGlobal("Laola","GLOBAL",1)
SetGlobal("CheckedSevenSuns","GLOBAL",2)
~ GOTO 1
  IF ~~ THEN REPLY #16587 /* ~Giant Troll's Head~ */ DO ~SetGlobal("Laola","GLOBAL",1)
SetGlobal("CheckedSevenSuns","GLOBAL",2)
~ GOTO 2
  IF ~~ THEN REPLY #16588 /* ~Excellent. This is Cominda, and she will accompany you to your room, my lord. You may speak with her further there, as you wish.~ */ DO ~SetGlobal("Laola","GLOBAL",1)
SetGlobal("CheckedSevenSuns","GLOBAL",2)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #16589 /* ~Rielev~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #16591 /* ~Excellent. This is Kerstia, and she will accompany you to your room, my lord. You may speak with her further there, as you wish.~ */
  IF ~~ THEN REPLY #16592 /* ~Excellent. This is Jenthan, and he will accompany you to your room, my lady. You may speak with him further there, as you wish.~ */ DO ~~ GOTO 4
  IF ~~ THEN REPLY #16593 /* ~So... do you wish a companion for the evening, then?~ */ DO ~~ GOTO 5
  IF ~~ THEN REPLY #16594 /* ~Actually, no. Please excuse me.~ */ DO ~~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.2 5.0
  SAY #16595 /* ~Yes, actually I think I would.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 5.1
  SAY #16596 /* ~Yes, actually I think I would.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #16597 /* ~Yes, actually I think I would.~ */
  IF ~~ THEN REPLY #16598 /* ~Er, no. I will be on my way.~ */ DO ~~ GOTO 3
  IF ~~ THEN REPLY #16599 /* ~You all have been far too much trouble, my <LADYLORD>! Begone, before I call the guards!~ */ DO ~~ GOTO 4
  IF ~~ THEN REPLY #16600 /* ~I will show you to your room, my lord. Please follow me.~ */ DO ~~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #16601 /* ~I will show you to your room, my lord. Please follow me.~ */
  IF ~~ THEN DO ~SetGlobal("Doppleganger","GLOBAL",1)
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 7 // from:
  SAY #16602 /* ~I hope your room pleases you, my lord. And I hope that I please you as well. Do you wish to spend the night?~ */
  IF ~~ THEN REPLY #16605 /* ~I'm sorry to bother you. I don't think I can afford this.~ */ DO ~~ GOTO 8
  IF ~~ THEN REPLY #16603 /* ~Yes, I think I would like that. Here is my 50 gold.~ */ DO ~~ GOTO 9
  IF ~~ THEN REPLY #16606 /* ~I would prefer to get to know you a bit better, I think.~ */ DO ~~ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #16607 /* ~No, I'm not interested after all.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1 7.2
  SAY #16608 /* ~As you wish, my lord. I am sorry to disappoint.~ */
  IF ~~ THEN DO ~SetGlobal("Doppleganger","GLOBAL",1)
~ EXIT
END

IF ~NumTimesTalkedTo(2)
~ THEN BEGIN 10 // from:
  SAY #16609 /* ~As you wish, my lord. I hope my companionship will please you.~ */
  IF ~~ THEN REPLY #16610 /* ~Ah, I see, my lord. As my lord says, of course.~ */ DO ~~ GOTO 11
  IF ~~ THEN REPLY #16611 /* ~Get to know me better? As I am sure my lord is aware, I am but a simple slave assigned the task of bringing pleasure to others. There is little else to know.~ */ DO ~~ GOTO 12
  IF ~~ THEN REPLY #16612 /* ~You are a slave? Slaves are allowed here?~ */ DO ~~ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #16613 /* ~I have no interest in hiring a slave, whether it for the purpose of companionship or anything else.~ */
  IF ~~ THEN DO ~SetGlobal("Doppleganger","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #16614 /* ~Very well, then. Here is my 50 gold pieces. I would like to spend the night, I suppose.~ */
  IF ~~ THEN DO ~SetGlobal("Doppleganger","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #16615 /* ~I should not speak but... Slavery is illegal, but the trade goes on. There is a terrible compound here in the slums, and many come through it, as did I.~ */
  IF ~~ THEN DO ~SetGlobal("Doppleganger","GLOBAL",1)
~ EXIT
END
