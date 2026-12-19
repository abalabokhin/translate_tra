// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NALIAMES.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NALIAMES~

IF ~Global("NaliaMessage","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #414 /* ~Miss Nalia? Miss Nalia de'Arnise?~ */
  IF ~~ THEN DO ~SetGlobal("NaliaMessage","GLOBAL",1)~ EXTERN ~NALIAJ~ 76
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1700 /* ~I have a message for you, Miss Nalia, from the residents of the de'Arnise estate. I must get an imprint of your signet ring to prove I found you.~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 77
END

IF ~~ THEN BEGIN 2 // from:
  SAY #1702 /* ~Thank you, Miss Nalia, though I do hate to be the bearer of somber news. Here is your message. Safe travels to you. ~ */
  IF ~~ THEN DO ~EscapeArea()~ EXTERN ~NALIAJ~ 78
END

IF ~Global("NaliaMessage","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #61129 /* ~Miss Nalia, allow me to show you to the funeral.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("NaliaMessage","GLOBAL",2)
FadeToColor([20.0],0)
Wait(1)
MoveViewPoint([1534.754],0)
JumpToPoint([1534.754])
ActionOverride(Player1,JumpToPoint([1599.815]))
ActionOverride(Player2,JumpToPoint([1648.810]))
ActionOverride(Player3,JumpToPoint([1636.844]))
ActionOverride(Player4,JumpToPoint([1697.836]))
ActionOverride(Player5,JumpToPoint([1702.878]))
ActionOverride(Player6,JumpToPoint([1762.861]))
FadeFromColor([20.0],0)
Wait(1)
StartDialogueNoSet(Player1)
~ EXIT
END

IF ~Global("NaliaMessage","GLOBAL",2)
~ THEN BEGIN 4 // from:
  SAY #61130 /* ~They are waiting for you upstairs.~ */
  IF ~~ THEN DO ~SetGlobal("NaliaMessage","GLOBAL",3)
OpenDoor("DOOR13")
MoveToPointNoInterrupt([1242.693])
EscapeArea()
~ EXIT
END
