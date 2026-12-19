// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELEPUZ01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELEPUZ01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #47706 /* ~Found your way into the secret of places? What should we do with you?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47711 /* ~Wandering to the edges of madness, did you expect to find sense and reason?~ */
  IF ~~ THEN EXTERN ~ELEPUZ02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47716 /* ~No sense to be had. Let us see how far into the strangeness you can stride. Answer me this, and decide where you end. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #47720 /* ~It is better than the best of things and worse than the worst of things. You love it more than life. You fear it more than death. The rich have need of it, and the poor have it in endless supply. ~ */
  IF ~~ THEN REPLY #47727 /* ~Life.~ */ GOTO 5
  IF ~~ THEN REPLY #47728 /* ~Good intentions.~ */ GOTO 5
  IF ~~ THEN REPLY #47729 /* ~Nothing.~ */ GOTO 4
  IF ~~ THEN REPLY #47730 /* ~Breath.~ */ GOTO 5
  IF ~~ THEN REPLY #47731 /* ~Gold.~ */ GOTO 5
  IF ~~ THEN REPLY #47732 /* ~Faith.~ */ GOTO 5
  IF ~~ THEN REPLY #47733 /* ~Respect.~ */ GOTO 5
  IF ~~ THEN REPLY #47734 /* ~Something.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #47738 /* ~Giddy I am with the clarity of your perception, but free you are not. Have my fellows questions for this young mad<MANWOMAN>?~ */
  IF ~~ THEN EXTERN ~ELEPUZ02~ 4
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1 3.3 3.4 3.5 3.6 3.7
  SAY #47739 /* ~A failure in your fathoming of the task at hand. The question is done, as are your wanderings in the secret places. ~ */
  IF ~~ THEN EXTERN ~ELEPUZ02~ 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #47801 /* ~Then it is more than I would have hoped from a room of the maddened dead.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1506","",[548.1228],8))
ActionOverride(Player1,LeaveAreaLUA("AR1506","",[548.1228],8))
ActionOverride(Player2,LeaveAreaLUA("AR1506","",[651.1236],8))
ActionOverride(Player3,LeaveAreaLUA("AR1506","",[758.1233],8))
ActionOverride(Player4,LeaveAreaLUA("AR1506","",[537.1323],8))
ActionOverride(Player5,LeaveAreaLUA("AR1506","",[653.1317],8))
ActionOverride(Player6,LeaveAreaLUA("AR1506","",[759.1310],8))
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

IF ~~ THEN BEGIN 7 // from:
  SAY #47804 /* ~What more would you ask of the maddened dead? It will suffice.~ */
  IF ~~ THEN DO ~StateOverrideFlag(TRUE)
CreateVisualEffectObject("SPCLOUD1",Player1)
CreateVisualEffectObject("SPCLOUD1",Player2)
CreateVisualEffectObject("SPCLOUD1",Player3)
CreateVisualEffectObject("SPCLOUD1",Player4)
CreateVisualEffectObject("SPCLOUD1",Player5)
CreateVisualEffectObject("SPCLOUD1",Player6)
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
PlaySound("EFF_M63")
ActionOverride(Player1,StateOverrideFlag(FALSE))
ActionOverride(Player1,MultiplayerSync())
~ EXIT
END
