// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CARBOS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CARBOS~

IF ~NumTimesTalkedTo(0)
!Dead("Shank")
!StateCheck("Shank",STATE_SLEEPING)
!Dead("Bubbles")
!StateCheck("Bubbles",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #26331 /* ~You shall never have her, you ridiculous fool!~ [CARBOS01] */
  IF ~~ THEN EXTERN ~SHANK~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #26336 /* ~No! She loves ME. ME!~ [CARBOS02] */
  IF ~~ THEN EXTERN ~BUBBLES~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #26343 /* ~Fight over her? What an excellent idea! Yes, we shall fight over our beloved Bubbles!~ */
  IF ~~ THEN EXTERN ~SHANK~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #26346 /* ~Certainly, if you wish to.~ */
  IF ~~ THEN EXTERN ~SHANK~ 2
END

IF ~Dead("Shank")
!Dead("Bubbles")
!StateCheck("Bubbles",STATE_SLEEPING)
Global("spoke","LOCALS",0)~ THEN BEGIN 4 // from:
  SAY #26359 /* ~Aha! That moron, Shank, is now dead! I am victorious! Come, my Bubbles... let us go and celebrate this blessed event!~ */
  IF ~~ THEN EXTERN ~BUBBLES~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #26361 /* ~Bubbles? But... but Bubbles?! Honey melon, where are you going?~ */
  IF ~~ THEN DO ~SetGlobal("spoke","LOCALS",1)
ActionOverride("Bubbles",MoveToPoint([1076.2318]))
ActionOverride("Bubbles",EscapeArea())
Wait(4)
MoveToPoint([1076.2318])
EscapeArea()
~ EXIT
END
