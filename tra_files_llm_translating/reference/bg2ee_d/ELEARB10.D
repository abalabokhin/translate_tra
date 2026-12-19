// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELEARB10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELEARB10~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #47936 /* ~This place is a momentary relapse. It has little to do with the testing. That you found your way here at all is interesting. ~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47937 /* ~We shall see how this affects your final evaluation. You are to proceed to judgment when ready.~ */
  IF ~~ THEN REPLY #53407 /* ~I would like to further explore this area first. There is something odd about the altar.~ */ GOTO 2
  IF ~~ THEN REPLY #53409 /* ~I am prepared to move to judgment.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #53411 /* ~It shall be as you say. I shall be here when you are prepared.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #53414 /* ~Steel yourself. We go.~ */
  IF ~~ THEN DO ~StateOverrideFlag(TRUE)
CreateVisualEffectObject("SPCLOUD1",Player1)
CreateVisualEffectObject("SPCLOUD1",Player2)
CreateVisualEffectObject("SPCLOUD1",Player3)
CreateVisualEffectObject("SPCLOUD1",Player4)
CreateVisualEffectObject("SPCLOUD1",Player5)
CreateVisualEffectObject("SPCLOUD1",Player6)
FadeToColor([20.0],0)
Wait(1)
ActionOverride(Player1,LeaveAreaLUAPanic("AR1508","",[586.437],8))
ActionOverride(Player1,LeaveAreaLUA("AR1508","",[586.437],8))
ActionOverride(Player2,LeaveAreaLUA("AR1508","",[669.465],8))
ActionOverride(Player3,LeaveAreaLUA("AR1508","",[513.454],8))
ActionOverride(Player4,LeaveAreaLUA("AR1508","",[590.518],8))
ActionOverride(Player5,LeaveAreaLUA("AR1508","",[658.577],8))
ActionOverride(Player6,LeaveAreaLUA("AR1508","",[705.518],8))
ActionOverride(Player1,CreateVisualEffectObject("SPCLOUD1",Myself))
ActionOverride(Player1,FadeFromColor([20.0],0))
ActionOverride(Player2,CreateVisualEffectObject("SPCLOUD1",Myself))
ActionOverride(Player3,CreateVisualEffectObject("SPCLOUD1",Myself))
ActionOverride(Player4,CreateVisualEffectObject("SPCLOUD1",Myself))
ActionOverride(Player5,CreateVisualEffectObject("SPCLOUD1",Myself))
ActionOverride(Player6,CreateVisualEffectObject("SPCLOUD1",Myself))
ActionOverride(Player1,StateOverrideFlag(FALSE))
ActionOverride(Player1,MultiplayerSync())
~ EXIT
END
