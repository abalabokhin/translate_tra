// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TOLGER2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TOLGER2~

IF ~  !IfValidForPartyDialogue("Valygar")
OR(2)
Global("BetrayedCowled","GLOBAL",1)
Dead("VALYGAR")
~ THEN BEGIN 0 // from:
  SAY #39663 /* ~Fool! Did you believe that you could betray the Cowled Wizards and live to tell the tale?!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #39664 /* ~You forged the path, and we followed with ease through the doors you opened! We shall continue without you! Now learn why the wrath of the Cowled Wizards is feared!~ */
  IF ~~ THEN DO ~ActionOverride("tolmag01",Enemy())
Enemy()
SetGlobal("AddEntry16302","AR0412",2)
~ EXIT
END

IF ~  IfValidForPartyDialogue("Valygar")
~ THEN BEGIN 2 // from:
  SAY #39666 /* ~Fools! Did you believe that you could betray the Cowled Wizards with impunity?! Now you will be rewarded with nothing but death, and Valygar will be ours!~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #39667 /* ~Idiot! You should have run much further! We have followed through the doors you opened, using you as we saw fit! Now suffer our wrath!~ */
  IF ~~ THEN DO ~ActionOverride("tolmag01",Enemy())
Enemy()
SetGlobal("AddEntry16302","AR0412",2)
~ EXIT
END

IF ~  !Dead("VALYGAR")
!Global("BetrayedCowled","GLOBAL",1)
!IfValidForPartyDialogue("Valygar")
Global("TalkedToTolgerias","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #39670 /* ~So, you are the fools Valygar duped into helping him. Unfortunate. We have followed through the doors you opened, and now all involved will be eliminated. Face the wrath of the Cowled Wizards!~ */
  IF ~~ THEN DO ~ActionOverride("tolmag01",Enemy())
Enemy()
~ EXIT
END

IF ~  Global("TalkedToTolgerias","GLOBAL",0)
Dead("Valygar")
~ THEN BEGIN 5 // from:
  SAY #61300 /* ~You foolish ants. You have saved us much trouble by killing Valygar and opening this sphere. But my orders are clear... you are to be destroyed.~ */
  IF ~~ THEN EXIT
END
