// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MOURNER6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MOURNER6~

IF ~~ THEN BEGIN 0 // from:
  SAY #26597 /* ~*sob* My poor lil wee one...~ */
  IF ~~ THEN EXIT
END

IF ~Global("WellynPeace","GLOBAL",0)
!Dead("mourner5")
!StateCheck("mourner5",STATE_SLEEPING)
~ THEN BEGIN 1 // from:
  SAY #26598 /* ~Why would someone do this? *sob* What could possess someone to kill a little boy? And a halfling too... he never hurt anyone!~ */
  IF ~~ THEN EXTERN ~MOURNER5~ 1
END

IF ~~ THEN BEGIN 2 // from: 5.0
  SAY #26608 /* ~But why?! *sob* I just... don't... understand... *sob*~ */
  IF ~~ THEN EXTERN ~MOURNER5~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #26618 /* ~*sniff* Th-thank you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #26620 /* ~*sniff* Do you... do you truly think so?~ */
  IF ~~ THEN EXTERN ~MOURNER5~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #26996 /* ~I... I know, I know, my husband. *sob* But I saw my poor little Wellyn, I saw him! He comes to me at night, and he is not at rest! He was murdered... *sob*... and he is not at rest!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 6 // from:
  SAY #27096 /* ~Yes, thank you so much. *sniff* It is... such a relief. Come, my husband... let us go home.~ */
  IF ~~ THEN DO ~AddexperienceParty(5000)
ActionOverride("mourner5",EscapeArea())
EscapeArea()~ EXIT
END

IF ~Global("WellynPeace","GLOBAL",1)
!Dead("mourner5")
!StateCheck("mourner5",STATE_SLEEPING)
~ THEN BEGIN 7 // from:
  SAY #27100 /* ~Oh... I am so happy that you have come back!~ */
  IF ~~ THEN EXTERN ~MOURNER5~ 6
END
