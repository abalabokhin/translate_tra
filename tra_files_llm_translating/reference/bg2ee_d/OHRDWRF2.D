// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRDWRF2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRDWRF2~

IF ~  Global("ohr_dwarves_hostile_lumber","oh4200",1)
Global("ohr_dwarves_warn","global",0)
~ THEN BEGIN 0 // from:
  SAY #82211 /* ~Look there! 'Tis the murderer!~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82212 /* ~Can we talk about this?~ */ DO ~SetGlobal("ohr_dwarves_hostile_lumber","oh4200",2)
~ GOTO 7
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82212 /* ~Can we talk about this?~ */ DO ~SetGlobal("ohr_dwarves_hostile_lumber","oh4200",2)
~ GOTO 4
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82213 /* ~Murderer? Me? I believe you've mistaken me for someone else.~ */ DO ~SetGlobal("ohr_dwarves_hostile_lumber","oh4200",2)
~ GOTO 6
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82213 /* ~Murderer? Me? I believe you've mistaken me for someone else.~ */ DO ~SetGlobal("ohr_dwarves_hostile_lumber","oh4200",2)
~ GOTO 3
  IF ~~ THEN REPLY #82214 /* ~Aye. Now come forward and join your fellows in death.~ */ DO ~SetGlobal("ohr_dwarves_hostile_lumber","oh4200",2)
~ GOTO 2
END

IF ~  Global("ohr_dwarves_hostile_lemp","oh4200",1)
Global("ohr_dwarves_warn","global",0)
~ THEN BEGIN 1 // from:
  SAY #82211 /* ~Look there! 'Tis the murderer!~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82212 /* ~Can we talk about this?~ */ DO ~SetGlobal("ohr_dwarves_hostile_lemp","oh4200",2)
~ GOTO 7
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82212 /* ~Can we talk about this?~ */ DO ~SetGlobal("ohr_dwarves_hostile_lemp","oh4200",2)
~ GOTO 4
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82213 /* ~Murderer? Me? I believe you've mistaken me for someone else.~ */ DO ~SetGlobal("ohr_dwarves_hostile_lemp","oh4200",2)
~ GOTO 6
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82213 /* ~Murderer? Me? I believe you've mistaken me for someone else.~ */ DO ~SetGlobal("ohr_dwarves_hostile_lemp","oh4200",2)
~ GOTO 3
  IF ~~ THEN REPLY #82214 /* ~Aye. Now come forward and join your fellows in death.~ */ DO ~SetGlobal("ohr_dwarves_hostile_lemp","oh4200",2)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.4 1.4
  SAY #82215 /* ~Kill <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3 1.3
  SAY #82216 /* ~Liar! We know what you did!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.1 7.3
  SAY #82217 /* ~Liar! We know what you did, murderer!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 7.1
  SAY #82218 /* ~I'll leave you in pieces, you butcher!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.2 1.2 7.2
  SAY #82219 /* ~Aye? Then be on your way, and watch yourself. It's not safe 'round these parts.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.0 1.0
  SAY #82220 /* ~What've you got to say for yourself, murderer?~ */
  IF ~  CheckStatGT(Player1,15,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82221 /* ~I've no wish to add to the body count. Let me go on my way, and I'll leave you in peace.~ */ GOTO 9
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82221 /* ~I've no wish to add to the body count. Let me go on my way, and I'll leave you in peace.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,15,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82222 /* ~I didn't kill anyone—but if you don't stop accusing me, I'm not averse to starting.~ */ GOTO 6
  IF ~  OR(2)
CheckStatLT(Player1,16,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82222 /* ~I didn't kill anyone—but if you don't stop accusing me, I'm not averse to starting.~ */ GOTO 4
  IF ~~ THEN REPLY #82223 /* ~At least be accurate in your name-calling, dwarf. I'm a multi-murderer.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.4
  SAY #82224 /* ~So <PRO_HESHE> admits it! Kill <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #82225 /* ~We've lost enough people recently. Be on your way, and pray I never set eyes upon you again.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",1)
~ EXIT
END

IF ~  Global("ohr_dwarves_hostile_lemp","oh4200",1)
Global("ohr_dwarves_warn","global",1)
~ THEN BEGIN 10 // from:
  SAY #84587 /* ~The killer! I've found the killer! Get <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
SetGlobal("ohr_dwarves_hostile_lemp","oh4200",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~  Global("ohr_dwarves_hostile_lumber","oh4200",1)
Global("ohr_dwarves_warn","global",1)
~ THEN BEGIN 11 // from:
  SAY #84587 /* ~The killer! I've found the killer! Get <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
SetGlobal("ohr_dwarves_hostile_lumber","oh4200",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,1)
~ THEN BEGIN 12 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,2)
~ THEN BEGIN 13 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,3)
~ THEN BEGIN 14 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,4)
~ THEN BEGIN 15 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,5)
~ THEN BEGIN 16 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
OR(2)
RandomNum(10,6)
RandomNum(10,7)
~ THEN BEGIN 17 // from:
  SAY #84593 /* ~You must rid Deepstone of the Dark Moon.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,8)
~ THEN BEGIN 18 // from:
  SAY #84595 /* ~What're you standin' round here for, then? Git to the mountain and finish the bloody job!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,9)
~ THEN BEGIN 19 // from:
  SAY #84596 /* ~The Sharrans have no idea what's coming for them.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,10)
~ THEN BEGIN 20 // from:
  SAY #84597 /* ~Deepstone will have its revenge on the servants of Shar.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,6)
~ THEN BEGIN 21 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,7)
~ THEN BEGIN 22 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,8)
~ THEN BEGIN 23 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,9)
~ THEN BEGIN 24 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,10)
~ THEN BEGIN 25 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,1)
~ THEN BEGIN 26 // from:
  SAY #84598 /* ~Cheers for <CHARNAME>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,2)
~ THEN BEGIN 27 // from:
  SAY #84599 /* ~<CHARNAME>! Huzzah!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,3)
~ THEN BEGIN 28 // from:
  SAY #84600 /* ~Deepstone has crushed the defilers!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,4)
~ THEN BEGIN 29 // from:
  SAY #84601 /* ~The day belongs to Deepstone!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,5)
~ THEN BEGIN 30 // from:
  SAY #84602 /* ~This is so great.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,6)
~ THEN BEGIN 31 // from:
  SAY #84603 /* ~Well done, <CHARNAME>. Deepstone is forever in your debt.~ */
  IF ~~ THEN EXIT
END
