// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RESUNA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RESUNA~

IF ~Global("RandomEncounters","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #51197 /* ~Hold! You will go no further! You have wandered free long enough!~ */
  IF ~~ THEN REPLY #51316 /* ~Who are you, and why should I submit to you?~ */ DO ~SetGlobal("MetSuna","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #51319 /* ~Ruffians! Never shall I surrender!~ */ DO ~SetGlobal("MetSuna","GLOBAL",1)~ GOTO 2
  IF ~~ THEN REPLY #51320 /* ~I do not wish to fight. I will surrender, and we can talk about this.~ */ DO ~SetGlobal("MetSuna","GLOBAL",1)~ GOTO 11
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51321 /* ~A wise decision, <CHARNAME>. Clea! Take <PRO_HIMHER>, if you would...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.0
  SAY #51329 /* ~You force my hand, <CHARNAME>! I have no answers other than this! Attack!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Encounter2End","GLOBAL",90)
ActionOverride("reeldar",Enemy())
ActionOverride("refigh01",Enemy())
ActionOverride("remage01",Enemy())
ActionOverride("recler01",Enemy())
ActionOverride("rethie01",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #51344 /* ~You are a wanted <PRO_MANWOMAN>, <CHARNAME>. I am merely a woman who seeks bounties. Again I say that you have wandered freely long enough!~ */
  IF ~~ THEN REPLY #51346 /* ~I shall not surrender to a bounty hunter! What's this all about?~ */ GOTO 2
  IF ~~ THEN REPLY #51347 /* ~I do not wish to fight. Tell me what this is about, and I might surrender.~ */ GOTO 11
END

IF ~Global("RandomEncounters","GLOBAL",4)
!IsValidForPartyDialog("Valygar")~ THEN BEGIN 4 // from:
  SAY #51457 /* ~I allowed you to escape the first time, but I shall not make the same mistake twice. Attack!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #51477 /* ~Take <CHARNAME>, my companions and kill all others. They are nothing. <CHARNAME> must be taken alive! To it!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Encounter4End","GLOBAL",90)
Enemy()
~ EXIT
END

IF ~Global("RandomEncounters","GLOBAL",4)
IsValidForPartyDialog("Valygar")~ THEN BEGIN 6 // from:
  SAY #52274 /* ~I allowed you to escape the first time, but I shall not... not... Valygar?~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 70
END

IF ~~ THEN BEGIN 7 // from:
  SAY #52276 /* ~I am hunting the Bhaalspawn, Valygar. You... you should not be with <PRO_HIMHER>. Go, leave, before I am forced to deal with you the same as the rest of <PRO_HISHER> companions!~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 71
END

IF ~~ THEN BEGIN 8 // from:
  SAY #52278 /* ~I... have little choice. Please, Valygar... if our past means anything to you, leave now. I don't want to have to hurt you.~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 72
END

IF ~~ THEN BEGIN 9 // from:
  SAY #52280 /* ~Valygar, I... you cannot help me. Men... take <CHARNAME> and... kill the rest.~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 73
END

IF ~~ THEN BEGIN 10 // from:
  SAY #52282 /* ~I'm sorry, my old love. I truly am.~ */
  IF ~~ THEN DO ~SetGlobal("SunaTalkedToValygar","GLOBAL",1)
SetGlobalTimer("Encounter4End","GLOBAL",90)
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 0.2 3.1
  SAY #53029 /* ~No... no, I do not believe you. I can take no chances until I hear from... I waste time here! Take <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Encounter2End","GLOBAL",90)
ActionOverride("reeldar",Enemy())
ActionOverride("refigh01",Enemy())
ActionOverride("remage01",Enemy())
ActionOverride("recler01",Enemy())
ActionOverride("rethie01",Enemy())
Enemy()
~ EXIT
END
