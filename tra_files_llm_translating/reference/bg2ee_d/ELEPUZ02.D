// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELEPUZ02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELEPUZ02~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #47707 /* ~Found your way to this place, did you? What, I wonder, drove you here?~ */
  IF ~~ THEN EXTERN ~ELEPUZ01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47713 /* ~None in this place, no matter how thorough the searching.~ */
  IF ~~ THEN EXTERN ~ELEPUZ03~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47718 /* ~Answer nonsense with nonsense. Let a backstep of logic move them forward.~ */
  IF ~~ THEN EXTERN ~ELEPUZ01~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #47741 /* ~Back, back to the path through hardship and pain. No extras for the wandering mad.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1510","",[449.671],8))
ActionOverride(Player1,LeaveAreaLUA("AR1510","",[449.671],8))
ActionOverride(Player2,LeaveAreaLUA("AR1510","",[400.683],8))
ActionOverride(Player3,LeaveAreaLUA("AR1510","",[498.682],8))
ActionOverride(Player4,LeaveAreaLUA("AR1510","",[364.708],8))
ActionOverride(Player5,LeaveAreaLUA("AR1510","",[445.726],8))
ActionOverride(Player6,LeaveAreaLUA("AR1510","",[534.719],8))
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

IF ~~ THEN BEGIN 4 // from:
  SAY #47744 /* ~That is more than certain. Another path of words to wander through and seek and end.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #47745 /* ~It runs as it will, but never does it walk. There is a mouth to see, but never does it talk. A bed it surely owns, but never does it sleep. Possesses it a head, but not a one that weeps.~ */
  IF ~~ THEN REPLY #47748 /* ~Slime.~ */ GOTO 7
  IF ~~ THEN REPLY #47749 /* ~Health.~ */ GOTO 7
  IF ~~ THEN REPLY #47750 /* ~Respect.~ */ GOTO 7
  IF ~~ THEN REPLY #47751 /* ~The sky.~ */ GOTO 7
  IF ~~ THEN REPLY #47752 /* ~The gods.~ */ GOTO 7
  IF ~~ THEN REPLY #47753 /* ~A river.~ */ GOTO 6
  IF ~~ THEN REPLY #47754 /* ~Children.~ */ GOTO 7
  IF ~~ THEN REPLY #47755 /* ~Old age.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.5
  SAY #47756 /* ~An answer that moves you forward, though only if you know where you began. Answer another from my kind to progress.~ */
  IF ~~ THEN EXTERN ~ELEPUZ03~ 3
END

IF ~~ THEN BEGIN 7 // from: 5.0 5.1 5.2 5.3 5.4 5.6 5.7
  SAY #47757 /* ~A failure. Unfortunate, though the loss is hard to measure when you do not know your starting point. ~ */
  IF ~~ THEN EXTERN ~ELEPUZ01~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #47785 /* ~Back to where you would have been had you not slipped into the secrets. Back, and yet forward. Such is madness.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1502","",[356.828],10))
ActionOverride(Player1,LeaveAreaLUA("AR1502","",[356.828],10))
ActionOverride(Player2,LeaveAreaLUA("AR1502","",[398.869],10))
ActionOverride(Player3,LeaveAreaLUA("AR1502","",[439.908],10))
ActionOverride(Player4,LeaveAreaLUA("AR1502","",[334.864],10))
ActionOverride(Player5,LeaveAreaLUA("AR1502","",[377.906],10))
ActionOverride(Player6,LeaveAreaLUA("AR1502","",[414.944],10))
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

IF ~~ THEN BEGIN 9 // from:
  SAY #47800 /* ~That makes very little sense at all.~ */
  IF ~~ THEN EXTERN ~ELEPUZ01~ 6
END

IF ~~ THEN BEGIN 10 // from:
  SAY #47803 /* ~That makes no sense to the right-thinking person.~ */
  IF ~~ THEN EXTERN ~ELEPUZ01~ 7
END
