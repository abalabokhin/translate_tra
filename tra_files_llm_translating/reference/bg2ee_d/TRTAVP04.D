// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRTAVP04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRTAVP04~

IF ~!Dead("cefald01")
See("Cernd")
InParty("Cernd")~ THEN BEGIN 0 // from:
  SAY #44398 /* ~Bah! Begone from my sight and take that old man druid with you 'ere I gather up another group of locals and finish the job we started!~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
OR(2)
!See("Cernd")
!InParty("Cernd")~ THEN BEGIN 1 // from:
  SAY #44399 /* ~You be a stranger, <SIRMAAM>. I'll tell ye quick that we don't be trustin' strangers here any longer.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
RandomNum(5,1)~ THEN BEGIN 2 // from:
  SAY #44400 /* ~Fair enough. Ye've proven yerself, stoppin' them druids an' all. Ye be welcome enough here in town, if it be up t' me.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
RandomNum(5,2)~ THEN BEGIN 3 // from:
  SAY #44401 /* ~So the druids are back to their normal selves, are they? I never cared for them an' their like anyway. They should stay in the forest and be silent.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
RandomNum(5,3)~ THEN BEGIN 4 // from:
  SAY #44402 /* ~Ah, the druids be not our only problem. It is just the first of many, I'm afraid. But ye've done well enough, bein' adventurers and all.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
RandomNum(5,4)~ THEN BEGIN 5 // from:
  SAY #44403 /* ~Did ye know that some animals were skinnin' their victims? Aye... a friend in the militia says he's found three bodies in an' out o' town, all with their skins missin'. Tsk.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
RandomNum(5,5)~ THEN BEGIN 6 // from:
  SAY #44404 /* ~I be only here t' drink an' listen to the lady play. If ye wish an ale, speak to Vyatri, aye?~ */
  IF ~~ THEN EXIT
END
