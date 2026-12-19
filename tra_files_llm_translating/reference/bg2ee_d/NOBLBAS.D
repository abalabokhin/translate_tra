// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBLBAS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBLBAS~

IF ~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #9780 /* ~I see. So such dreams are the sole property of spent poets like you? A drow cannot aspire to the same? I don't know why I bother with you, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #9781 /* ~No? Is it not possible then? Could she exist: a woman who makes your pulse quicken by her closeness... who enflames you by a mere glance?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #9782 /* ~I suppose I could admit that such a woman could exist, yes.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #9851 /* ~So you say. We should continue now; I am sure you have heard enough of drow customs.~ */
  IF ~~ THEN EXIT
END
