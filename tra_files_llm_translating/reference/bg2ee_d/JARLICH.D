// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JARLICH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JARLICH~

IF ~!PartyHasItem("miscBE")~ THEN BEGIN 0 // from:
  SAY #57038 /* ~Bah! I am to be disturbed by fleshlings, am I?! Pfeh... I shall place you somewhere where you can rot until the Handmaidens can deal with you! ~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ForceSpell(Myself,DO_NOTHING)
Kill(Player2)
Kill(Player3)
Kill(Player4)
Kill(Player5)
Kill(Player6)
EndCutSceneMode()
Kill(Player1)~ EXIT
END

IF ~PartyHasItem("miscbe")~ THEN BEGIN 1 // from:
  SAY #57061 /* ~Bah! More fleshlings to disturb me?! What is... ah... you have the twisted cord in your possession, eh? Well, it shall do you no good, fool!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut52a")~ EXIT
END

IF ~False()~ THEN BEGIN 2 // from:
  SAY #57146 /* ~What?! You return?! Impossible!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #57147 /* ~Since you cannot be imprisoned properly, it seems I shall have to deal with you fleshlings once and for all. So be it!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
