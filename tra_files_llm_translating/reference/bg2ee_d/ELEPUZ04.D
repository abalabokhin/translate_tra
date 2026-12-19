// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELEPUZ04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELEPUZ04~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #47709 /* ~Found your way to this place, did you? What, I wonder, drove you here?~ */
  IF ~~ THEN EXTERN ~ELEPUZ01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47715 /* ~Aye, it suggests imbalance even in the asking.~ */
  IF ~~ THEN EXTERN ~ELEPUZ03~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47719 /* ~It does, though not enough. One last wordplay to see if you think as we. Then you shall get what you could not have had.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #47784 /* ~Unfortunate, in the least. Still, you have gained what you could not. Onward, to see if you will be rewarded for your guile.~ */
  IF ~~ THEN DO ~StateOverrideFlag(TRUE)
CreateVisualEffectObject("SPCLOUD1",Player1)
CreateVisualEffectObject("SPCLOUD1",Player2)
CreateVisualEffectObject("SPCLOUD1",Player3)
CreateVisualEffectObject("SPCLOUD1",Player4)
CreateVisualEffectObject("SPCLOUD1",Player5)
CreateVisualEffectObject("SPCLOUD1",Player6)
PlaySound("EFF_M63")
FadeToColor([20.0],0)
Wait(1)
ActionOverride(Player1,LeaveAreaLUAPanic("AR1505","",[442.468],8))
ActionOverride(Player1,LeaveAreaLUA("AR1505","",[442.468],8))
ActionOverride(Player2,LeaveAreaLUA("AR1505","",[522.448],8))
ActionOverride(Player3,LeaveAreaLUA("AR1505","",[709.416],8))
ActionOverride(Player4,LeaveAreaLUA("AR1505","",[498.492],8))
ActionOverride(Player5,LeaveAreaLUA("AR1505","",[573.513],8))
ActionOverride(Player6,LeaveAreaLUA("AR1505","",[665.536],8))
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

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #47786 /* ~It brings back the lost as though never gone, shines laughter or tears with light long since shone. A moment to make, a lifetime to shed, valued when, but lost when you're dead.~ */
  IF ~~ THEN REPLY #47787 /* ~Pictures.~ */ GOTO 6
  IF ~~ THEN REPLY #47788 /* ~Respect.~ */ GOTO 6
  IF ~~ THEN REPLY #47789 /* ~Memory.~ */ GOTO 5
  IF ~~ THEN REPLY #47790 /* ~Greed.~ */ GOTO 6
  IF ~~ THEN REPLY #47791 /* ~Health.~ */ GOTO 6
  IF ~~ THEN REPLY #47792 /* ~Love.~ */ GOTO 6
  IF ~~ THEN REPLY #47793 /* ~Honor.~ */ GOTO 6
  IF ~~ THEN REPLY #47794 /* ~Responsibility.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.2
  SAY #47797 /* ~Your thoughts are clear and flowing, and free you are from here. Onward, to places secret and rewarding. ~ */
  IF ~~ THEN EXTERN ~ELEPUZ03~ 7
END

IF ~~ THEN BEGIN 6 // from: 4.0 4.1 4.3 4.4 4.5 4.6 4.7
  SAY #47798 /* ~Oh, I fear you have fallen at the feet of your task. Here is the end of what was asked.~ */
  IF ~~ THEN EXTERN ~ELEPUZ03~ 8
END
