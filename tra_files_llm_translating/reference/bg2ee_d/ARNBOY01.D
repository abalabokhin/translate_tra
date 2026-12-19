// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNBOY01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNBOY01~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #38964 /* ~Oh... *erp*... you really must excuse me. I just... *erf*... don't have the stomach for this, much...~ */
  IF ~!IfValidForPartyDialogue("AERIE")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("VICONIA")~ THEN EXIT
  IF ~IfValidForPartyDialogue("AERIE")~ THEN EXTERN ~AERIEJ~ 62
  IF ~!IfValidForPartyDialogue("AERIE")
IfValidForPartyDialogue("EDWIN")~ THEN EXTERN ~EDWINJ~ 52
  IF ~!IfValidForPartyDialogue("AERIE")
!IfValidForPartyDialogue("EDWIN")
IfValidForPartyDialogue("VICONIA")~ THEN EXTERN ~VICONIJ~ 43
END

IF ~RandomNum(3,2)
!Dead("booter")~ THEN BEGIN 1 // from:
  SAY #38965 /* ~I... I'm supposed to be Booter's apprentice, but I'm beginning to have second thoughts...~ */
  IF ~~ THEN EXTERN ~BOOTER~ 9
END

IF ~~ THEN BEGIN 2 // from:
  SAY #38967 /* ~Oh... oh no... I... *erp*... I can't...!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXTERN ~BOOTER~ 10
END

IF ~RandomNum(3,3)~ THEN BEGIN 3 // from:
  SAY #38970 /* ~Y-you... you should have heard 'im screamin' earlier... and there was all th' blood... and then there was the hooks... and... and... *erp*... excuse me... I think I'm going t' be sick...~ */
  IF ~!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("KORGAN")~ THEN EXIT
  IF ~IfValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~JAHEIRAJ~ 363
  IF ~!IfValidForPartyDialogue("JAHEIRA")
IfValidForPartyDialogue("KORGAN")~ THEN EXTERN ~KORGANJ~ 72
END

IF ~~ THEN BEGIN 4 // from:
  SAY #39109 /* ~Oh... oh, oh... *erf*... I... I don't think I can...~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1955.2784])~ EXIT
END

IF ~False()~ THEN BEGIN 5 // from:
  SAY #39110 /* ~...uhhhhn... hnghhh... *erf*~ */
  IF ~~ THEN EXTERN ~BOOTER~ 16
END

IF ~~ THEN BEGIN 6 // from:
  SAY #39116 /* ~...s-sorry, Master Booter...~ */
  IF ~~ THEN EXTERN ~BOOTER~ 18
END
