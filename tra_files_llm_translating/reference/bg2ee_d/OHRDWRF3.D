// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRDWRF3.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRDWRF3~

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,1)
~ THEN BEGIN 0 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,2)
~ THEN BEGIN 1 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,3)
~ THEN BEGIN 2 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,4)
~ THEN BEGIN 3 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,5)
~ THEN BEGIN 4 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,6)
~ THEN BEGIN 5 // from:
  SAY #84593 /* ~You must rid Deepstone of the Dark Moon.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,7)
~ THEN BEGIN 6 // from:
  SAY #84594 /* ~Please, <PRO_SIRMAAM>. You've freed us; now do the same for our clansmen.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,8)
~ THEN BEGIN 7 // from:
  SAY #84595 /* ~What're you standin' round here for, then? Git to the mountain and finish the bloody job!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,9)
~ THEN BEGIN 8 // from:
  SAY #84596 /* ~The Sharrans have no idea what's coming for them.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,10)
~ THEN BEGIN 9 // from:
  SAY #84597 /* ~Deepstone will have its revenge on the servants of Shar.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,6)
~ THEN BEGIN 10 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,7)
~ THEN BEGIN 11 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,8)
~ THEN BEGIN 12 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,9)
~ THEN BEGIN 13 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,10)
~ THEN BEGIN 14 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,1)
~ THEN BEGIN 15 // from:
  SAY #84598 /* ~Cheers for <CHARNAME>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,2)
~ THEN BEGIN 16 // from:
  SAY #84599 /* ~<CHARNAME>! Huzzah!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,3)
~ THEN BEGIN 17 // from:
  SAY #84600 /* ~Deepstone has crushed the defilers!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,4)
~ THEN BEGIN 18 // from:
  SAY #84601 /* ~The day belongs to Deepstone!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,5)
~ THEN BEGIN 19 // from:
  SAY #84602 /* ~This is so great.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,6)
~ THEN BEGIN 20 // from:
  SAY #84603 /* ~Well done, <CHARNAME>. Deepstone is forever in your debt.~ */
  IF ~~ THEN EXIT
END
