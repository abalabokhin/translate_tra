// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELEARB06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELEARB06~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #47943 /* ~The desolation of this place reflects the choices you have made. Tell me, what thoughts have you on this barren landscape?~ */
  IF ~~ THEN REPLY #47944 /* ~I refuse to speak to you anymore. You are little more than a mindless golem.~ */ GOTO 1
  IF ~~ THEN REPLY #47945 /* ~It is wasted as it is. Would that it had the fertile nature of the previous room.~ */ GOTO 2
  IF ~~ THEN REPLY #47946 /* ~I shall raze the entire building to this condition. ~ */ GOTO 4
  IF ~~ THEN REPLY #47947 /* ~I have no insight as to why it is like this. Should I worry over what I cannot help?~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47948 /* ~That may well be, but I must still fulfill the duty that I am assigned. Were I living and breathing, your fate would be the same. The path gets harder still.~ */
  IF ~~ THEN DO ~IncrementGlobal("MindTestBad","GLOBAL",1)
StateOverrideFlag(TRUE)
CreateVisualEffectObject("SPCLOUD1",Player1)
CreateVisualEffectObject("SPCLOUD1",Player2)
CreateVisualEffectObject("SPCLOUD1",Player3)
CreateVisualEffectObject("SPCLOUD1",Player4)
CreateVisualEffectObject("SPCLOUD1",Player5)
CreateVisualEffectObject("SPCLOUD1",Player6)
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

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #47949 /* ~A naive view, but a hopeful one. Had I a soul, I am sure I would be moved. So be it; I will take this as a good sign, though I find your mind to be more complicated than these simple tests illustrate.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #47950 /* ~The path is made easier, though not totally without hazard.~ */
  IF ~~ THEN DO ~IncrementGlobal("MindTestGood","GLOBAL",1)
StateOverrideFlag(TRUE)
CreateVisualEffectObject("SPCLOUD1",Player1)
CreateVisualEffectObject("SPCLOUD1",Player2)
CreateVisualEffectObject("SPCLOUD1",Player3)
CreateVisualEffectObject("SPCLOUD1",Player4)
CreateVisualEffectObject("SPCLOUD1",Player5)
CreateVisualEffectObject("SPCLOUD1",Player6)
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

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #47951 /* ~Unproductive. You are not responding to these evaluations well at all. Would that I had a director here to study you properly. ~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #47952 /* ~As it stands, I can only discourage the thoughts. The path gets harder. ~ */
  IF ~~ THEN DO ~IncrementGlobal("MindTestBad","GLOBAL",1)
StateOverrideFlag(TRUE)
CreateVisualEffectObject("SPCLOUD1",Player1)
CreateVisualEffectObject("SPCLOUD1",Player2)
CreateVisualEffectObject("SPCLOUD1",Player3)
CreateVisualEffectObject("SPCLOUD1",Player4)
CreateVisualEffectObject("SPCLOUD1",Player5)
CreateVisualEffectObject("SPCLOUD1",Player6)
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

IF ~~ THEN BEGIN 6 // from: 0.3
  SAY #47953 /* ~I suppose this view is unavoidable, since I reinforce it by subjecting you to the tests in the first. ~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #47954 /* ~Very well. This acceptance shall be taken as a good sign. The path is made easier.~ */
  IF ~~ THEN DO ~IncrementGlobal("MindTestGood","GLOBAL",1)
StateOverrideFlag(TRUE)
CreateVisualEffectObject("SPCLOUD1",Player1)
CreateVisualEffectObject("SPCLOUD1",Player2)
CreateVisualEffectObject("SPCLOUD1",Player3)
CreateVisualEffectObject("SPCLOUD1",Player4)
CreateVisualEffectObject("SPCLOUD1",Player5)
CreateVisualEffectObject("SPCLOUD1",Player6)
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
