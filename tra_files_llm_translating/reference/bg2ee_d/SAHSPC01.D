// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHSPC01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHSPC01~

IF ~OR(4)
!Global("ImpRiddle","GLOBAL",3)
Dead("sahimp01")
Dead("sahimp02")
Global("ImpsFled","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #49723 /* ~Ahhhhaaaa... fooool you wwwweere to reeeeleeeaaasssse me... ha ha HA HA HA ha ha ha...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #49725 /* ~Nnnooowwww I mmmmayyy use your owwwwnnn life forrrrce to esssscaaaaape heeeeerrrrree... ffffaaaarrrewellll...~ */
  IF ~~ THEN DO ~EraseJournalEntry(9998)
EraseJournalEntry(6572)
ActionOverride("sahimp01",ForceSpell(Myself,DRYAD_TELEPORT))
ActionOverride("sahimp02",ForceSpell(Myself,DRYAD_TELEPORT))
Enemy()
ForceSpell(Myself,DRYAD_TELEPORT)~ SOLVED_JOURNAL #20542 /* ~Riddle of the imps

There was some kind of specter in the chest that held the drow treasure, which killed the opener rather viciously before fleeing. Perhaps I should have played the imps' game when they offered it.~ */ EXIT
END

IF ~Global("ImpRiddle","GLOBAL",3)
!Dead("sahimp01")
!Dead("sahimp02")
Global("ImpsFled","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #49726 /* ~Ahhhhaaaa... you hhhaaavvve rrrreleeeaaasssed me...~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #49728 /* ~But... whaaaat isss thiiiissss? I... I cannnnot rrrreeeeaaaach yyoouur liiifffe fffffoooorrrrce...~ */
  IF ~~ THEN EXTERN ~SAHIMP01~ 22
END

IF ~~ THEN BEGIN 4 // from:
  SAY #49731 /* ~Nnnnooo! NnNnNNOOOO! I... I aaaammmm tooo weeeeeaaaakkk...~ */
  IF ~~ THEN DO ~Kill(Myself)~ EXTERN ~SAHIMP01~ 23
END
