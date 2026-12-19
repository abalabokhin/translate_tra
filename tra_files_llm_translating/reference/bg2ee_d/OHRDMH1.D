// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRDMH1.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRDMH1~

IF ~~ THEN BEGIN 0 // from:
  SAY #80326 /* ~No! This cannot be!~ */
  IF ~~ THEN EXTERN ~OHRDMH2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #80333 /* ~It's Collus Darathon.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 632
END

IF ~~ THEN BEGIN 2 // from:
  SAY #80344 /* ~Alorgoth!~ */
  IF ~~ THEN REPLY #80345 /* ~Alorgoth is here! Your moment is finally at hand, Rasaad!~ */ EXTERN ~RASAADJ~ 638
  IF ~~ THEN REPLY #80346 /* ~Wait, Rasaad was right? Darathon really is Alorgoth?~ */ EXTERN ~OHRDMH2~ 2
  IF ~~ THEN REPLY #80347 /* ~So Darathon is Alorgoth? Excellent. Let's kill him.~ */ EXTERN ~RASAADJ~ 638
END

IF ~~ THEN BEGIN 3 // from:
  SAY #80616 /* ~The Master of Combat is slain!~ */
  IF ~~ THEN EXTERN ~OHRDMH2~ 6
END

IF ~  OR(2)
Global("ohr_watch_rasaad_mocom","oh4100",1)
Global("ohr_watch_rasaad_mocom","oh4100",4)
Dead("ohrmocom")
~ THEN BEGIN 4 // from:
  SAY #80618 /* ~The Master of Combat is slain!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_watch_rasaad_mocom","oh4100",0)
ClearAllActions()
ActionOverride(Player1,MakeUnselectable(0))
ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
~ EXTERN ~RASAADJ~ 694
END

IF ~~ THEN BEGIN 5 // from:
  SAY #80621 /* ~As will I.~ */
  IF ~~ THEN REPLY #80622 /* ~All hail Rasaad, master of the Twofold Trust!~ */ EXTERN ~OHRDMH2~ 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #80624 /* ~The Master of Combat is slain!~ */
  IF ~~ THEN EXTERN ~OHRDMH2~ 9
END

IF ~  AreaCheck("OH4100")
Global("OHR_PLOT","GLOBAL",5)
Global("ohr_sharrans_dead","oh4100",1)
Dead("ohrmocom")
~ THEN BEGIN 7 // from:
  SAY #80644 /* ~The Twofold Trust has prevailed! The goddess smiles twice upon us!~ */
  IF ~~ THEN DO ~ClearAllActions()
SetGlobal("OHR_PLOT","GLOBAL",6)
~ EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN DO ~ClearAllActions()
SetGlobal("OHR_PLOT","GLOBAL",6)
~ EXTERN ~RASAADJ~ 701
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~ClearAllActions()
SetGlobal("OHR_PLOT","GLOBAL",6)
~ EXTERN ~VICONIJ~ 371
END

IF ~  AreaCheck("OH4100")
Global("OHR_PLOT","GLOBAL",5)
Global("ohr_sharrans_dead","oh4100",1)
!Dead("ohrmocom")
~ THEN BEGIN 8 // from:
  SAY #80644 /* ~The Twofold Trust has prevailed! The goddess smiles twice upon us!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #80718 /* ~As will I.~ */
  IF ~~ THEN REPLY #80719 /* ~All hail Rasaad, master of the Trust!~ */ EXTERN ~OHRDMH2~ 13
END

IF ~  RandomNum(5,1)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 10 // from:
  SAY #95145 /* ~Be vigilant. The Dark Moon has eyes and ears everywhere.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 11 // from:
  SAY #95146 /* ~A pity that so many cannot see past the folly of their ways, refusing to bathe in the glory of the Twofold Goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 12 // from:
  SAY #95148 /* ~The teachings of the Dark Moon are cruel and ruthless beyond comparison. How can one embrace them willingly?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 13 // from:
  SAY #95150 /* ~The tests have not been kind. But I will endure.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
GlobalLT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 14 // from:
  SAY #95156 /* ~Has the light truly blinded me? All these teachings are so strange, and yet...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,1)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 15 // from:
  SAY #95151 /* ~The Trust prevails over its enemies!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 16 // from:
  SAY #95152 /* ~Misguided faith has spelled their defeat.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 17 // from:
  SAY #95153 /* ~Together we have stood strong. Perhaps there is a truth to be gleaned from this.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 18 // from:
  SAY #95154 /* ~How long before another attack comes, and then another? We must be vigilant.~ */
  IF ~~ THEN EXIT
END
