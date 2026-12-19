// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GUARD2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GUARD2~

IF ~NumTimesTalkedTo(0)
Global("Backroom","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #16416 /* ~Excuse me, this area of the Copper Coronet is private. No entry allowed.~ */
  IF ~~ THEN REPLY #16417 /* ~But I do have permission to be back here. Honest.~ */ GOTO 2
  IF ~~ THEN REPLY #16418 /* ~Perhaps a few coins will help add me to that particular list?~ */ GOTO 3
  IF ~~ THEN REPLY #16419 /* ~Stand aside, fool! I'll go where I like!~ */ GOTO 4
  IF ~~ THEN REPLY #16420 /* ~With whom should I speak, then, to get permission?~ */ GOTO 5
  IF ~~ THEN REPLY #16421 /* ~I'll be on my way, then.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.4 2.3
  SAY #16422 /* ~Very well.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #16423 /* ~I know everyone who is allowed in the private area, <SIRMAAM>. I am afraid you are not on that list.~ */
  IF ~~ THEN REPLY #16427 /* ~Perhaps a few coins in your pocket might add me to that list?~ */ GOTO 3
  IF ~~ THEN REPLY #16428 /* ~And just how does one get added to that list, hm?~ */ GOTO 5
  IF ~~ THEN REPLY #16429 /* ~Bah! I've no patience for such idiocy. Stand aside!~ */ GOTO 4
  IF ~~ THEN REPLY #16430 /* ~I see. I'll be on my way, then.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.0
  SAY #16424 /* ~This is not open for discussion or bribery, <SIRMAAM>. If you have a problem with that, perhaps you should speak to Lehtinan.~ */
  IF ~~ THEN DO ~SetGlobal("KnowBackroom","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 2.2
  SAY #16425 /* ~I'll not tell you twice, <SIRMAAM>. Take a step back here and you will regret it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3 2.1
  SAY #16426 /* ~Speak to Lehtinan, the proprietor. Until then, no admittance.~ */
  IF ~~ THEN DO ~SetGlobal("KnowBackroom","GLOBAL",1)~ EXIT
END

IF ~Global("BackRoomTrap","GLOBAL",1)
Global("Backroom","GLOBAL",0)~ THEN BEGIN 6 // from:
  SAY #16431 /* ~Intent on breaking the rules, eh? I warned you!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~Global("BackRoomTrap","GLOBAL",1)
Global("BackRoom","GLOBAL",1)~ THEN BEGIN 7 // from:
  SAY #16432 /* ~Welcome! Restrict all fighting to the pits in the main bar. To my right is the entrance to the rooms of Madame Nin and the courtesans. To my left is the challenge pits... watch and gamble, as you wish. ~ */
  IF ~~ THEN DO ~SetGlobal("BackRoomTrap","GLOBAL",0)
~ EXIT
END

IF ~True()~ THEN BEGIN 8 // from:
  SAY #16435 /* ~You're welcome to enjoy the exclusive entertainments offered by the Copper Coronet. Feel free to look around.~ */
  IF ~~ THEN EXIT
END
