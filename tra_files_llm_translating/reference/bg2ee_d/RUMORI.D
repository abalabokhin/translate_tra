// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RUMORI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RUMORI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  RandomNum(6,1)
Global("VILLAGESAVED","GLOBAL",0)
Global("OGREALLIANCE","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #33959 /* ~The murders in Imnesvale have been caused by a group of monsters that have camped in the regions, deserters from the Sythillisian Empire led by an ogre named Madulf.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 8 3 7 2 even though they appear after this state */
~  RandomNum(2,1)
Global("OGREALLIANCE","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #33960 /* ~There's an alliance with Madulf and his mercenaries. The mayor's allowed them to trade with the village in return for protection from orcish raids from the Umar Hills.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  RandomNum(6,2)
Global("VILLAGESAVED","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #33961 /* ~Many blame the murders in the village on the band of wolves that have been active in the region for the last several years... supposedly led by an actual werewolf.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 7 even though they appear after this state */
~  RandomNum(4,1)
Global("VILLAGESAVED","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #33963 /* ~Shepherds and farmers from outlying areas are relieved that the wolf pack has been disbanded and the werewolf destroyed... flocks will be safe once again.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 5 8 7 even though they appear after this state */
~  RandomNum(3,1)
!Global("RANGERPROTECTOR","GLOBAL",4)
~ THEN BEGIN 4 // from:
  SAY #33964 /* ~Some say the witch Umar has surfaced again. She vanished seven hundred years ago, but legend holds that every century or so, her reign of murder and torture begins again.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 8 7 even though they appear after this state */
~  RandomNum(3,2)
Global("RANGERPROTECTOR","GLOBAL",0)
~ THEN BEGIN 5 // from:
  SAY #33965 /* ~The ranger-protector Merella has vanished from her cabin west of the village. If another ranger doesn't replace her, Imnesvale is without a defender.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 8 7 even though they appear after this state */
~  True()
~ THEN BEGIN 6 // from:
  SAY #33966 /* ~A few centuries ago, bands of mithral were discovered and mined. Temples sprung up, and wealthy Amnian families bought land... it was all abandoned when the mithral ran out.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  RandomNum(6,3)
Global("VILLAGESAVED","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #33968 /* ~Imnesvale's mayor, Lloyd Wainwright, needs more adventurers to seek the source of the village's problems. A group led by the knight Mazzy Fentan disappeared several weeks ago.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(4,2)
Global("VILLAGESAVED","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #33969 /* ~Herders have returned to the fields and farmers to their holds now that the strange shadow menace has been halted. The entire village is grateful to those responsible.~ */
  IF ~~ THEN EXIT
END
