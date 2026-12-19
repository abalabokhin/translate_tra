// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELEARB03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELEARB03~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #47876 /* ~Now comes a test of sense. A test... to see if madness... pollutes...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47877 /* ~ 'Twas in the wood that I got it, so I sat me down to seek it. I could not find it no matter how hard I looked, and so I took it home with me. What is it?~ */
  IF ~~ THEN REPLY #47878 /* ~What is this? I do not understand your question.~ */ GOTO 2
  IF ~~ THEN REPLY #47879 /* ~Do not taunt me with nonsense! I will answer such insults with violence!~ */ GOTO 3
  IF ~~ THEN REPLY #47880 /* ~A willow?~ */ GOTO 4
  IF ~~ THEN REPLY #47881 /* ~A wood nymph?~ */ GOTO 4
  IF ~~ THEN REPLY #47882 /* ~The earth?~ */ GOTO 4
  IF ~~ THEN REPLY #47883 /* ~A splinter?~ */ GOTO 6
  IF ~~ THEN REPLY #47884 /* ~A hawk?~ */ GOTO 4
  IF ~~ THEN REPLY #47885 /* ~The sun?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #47886 /* ~Then you are right not to answer. It was but a sprig of madness, a lapse of reason. I will ask a proper question of you.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #47887 /* ~Hostility is dangerous in the face of the confused or irrational. You will receive a proper response, and your path grows harder.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1501","",[1103.652],6))
ActionOverride(Player1,LeaveAreaLUA("AR1501","",[1103.652],6))
ActionOverride(Player2,LeaveAreaLUA("AR1501","",[1040.705],6))
ActionOverride(Player3,LeaveAreaLUA("AR1501","",[967.761],6))
ActionOverride(Player4,LeaveAreaLUA("AR1501","",[1018.827],6))
ActionOverride(Player5,LeaveAreaLUA("AR1501","",[1113.744],6))
ActionOverride(Player6,LeaveAreaLUA("AR1501","",[1178.664],6))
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

IF ~~ THEN BEGIN 4 // from: 1.2 1.3 1.4 1.6 1.7
  SAY #47888 /* ~You have answered madness with inaccuracy, a dangerous thing to do. If you do not understand the ravings, best that you ignore them. ~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #47889 /* ~But then, you are likely deranged yourself. I will adjust my perceptions accordingly. Now, to punishment. The path grows more difficult.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1501","",[1103.652],6))
ActionOverride(Player1,LeaveAreaLUA("AR1501","",[1103.652],6))
ActionOverride(Player2,LeaveAreaLUA("AR1501","",[1040.705],6))
ActionOverride(Player3,LeaveAreaLUA("AR1501","",[967.761],6))
ActionOverride(Player4,LeaveAreaLUA("AR1501","",[1018.827],6))
ActionOverride(Player5,LeaveAreaLUA("AR1501","",[1113.744],6))
ActionOverride(Player6,LeaveAreaLUA("AR1501","",[1178.664],6))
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

IF ~~ THEN BEGIN 6 // from: 1.5
  SAY #47890 /* ~Clarity! You see through a muttering to pull the single piece of intelligence within... a sign of sanity? Or of understanding madness? More questions amidst the secret places!~ */
  IF ~~ THEN DO ~StateOverrideFlag(TRUE)
CreateVisualEffectObject("SPCLOUD1",Player1)
CreateVisualEffectObject("SPCLOUD1",Player2)
CreateVisualEffectObject("SPCLOUD1",Player3)
CreateVisualEffectObject("SPCLOUD1",Player4)
CreateVisualEffectObject("SPCLOUD1",Player5)
CreateVisualEffectObject("SPCLOUD1",Player6)
FadeToColor([20.0],0)
Wait(1)
ActionOverride(Player1,LeaveAreaLUAPanic("AR1511","",[424.592],6))
ActionOverride(Player1,LeaveAreaLUA("AR1511","",[424.592],6))
ActionOverride(Player2,LeaveAreaLUA("AR1511","",[483.549],6))
ActionOverride(Player3,LeaveAreaLUA("AR1511","",[547.504],6))
ActionOverride(Player4,LeaveAreaLUA("AR1511","",[616.454],6))
ActionOverride(Player5,LeaveAreaLUA("AR1511","",[692.402],6))
ActionOverride(Player6,LeaveAreaLUA("AR1511","",[758.353],6))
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

IF ~~ THEN BEGIN 7 // from: 8.0
  SAY #47891 /* ~What springs from this muck to your mind?~ */
  IF ~~ THEN REPLY #47898 /* ~I refuse to answer your questions. You have no business knowing my mind.~ */ GOTO 11
  IF ~~ THEN REPLY #47899 /* ~A primitive place, of no use to me. I would spend no more time here than I must.~ */ GOTO 12
  IF ~~ THEN REPLY #47900 /* ~The land around this place would be fertile. It is not to be discounted.~ */ GOTO 13
  IF ~~ THEN REPLY #47901 /* ~It smells. What else would you have me make note of?~ */ GOTO 14
  IF ~~ THEN REPLY #47902 /* ~A useless mire. Fill it in that it might be better appreciated.~ */ GOTO 15
END

IF ~~ THEN BEGIN 8 // from: 2.0
  SAY #47892 /* ~Here, among the filth and bile of the mire where your hostility and foolishness has lead you, what do you see? ~ */
  IF ~!IsValidForPartyDialog("Cernd")
~ THEN GOTO 7
  IF ~IsValidForPartyDialog("Cernd")
~ THEN EXTERN ~CERNDJ~ 91
END

IF ~~ THEN BEGIN 9 // from:
  SAY #47909 /* ~Is it?~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 92
END

IF ~~ THEN BEGIN 10 // from:
  SAY #47911 /* ~Your voice does well enough. Wisdom and clarity speak well of sanity. Your path is somewhat easier now. Proceed.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1504","",[230.418],10))
ActionOverride(Player1,LeaveAreaLUA("AR1504","",[230.418],10))
ActionOverride(Player2,LeaveAreaLUA("AR1504","",[255.442],10))
ActionOverride(Player3,LeaveAreaLUA("AR1504","",[279.471],10))
ActionOverride(Player4,LeaveAreaLUA("AR1504","",[179.437],10))
ActionOverride(Player5,LeaveAreaLUA("AR1504","",[215.473],10))
ActionOverride(Player6,LeaveAreaLUA("AR1504","",[171.472],10))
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

IF ~~ THEN BEGIN 11 // from: 7.0
  SAY #47912 /* ~I offer civilized discourse, and you counter with obstinance. Unfortunate. Your path is the hard one.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1501","",[1103.652],6))
ActionOverride(Player1,LeaveAreaLUA("AR1501","",[1103.652],6))
ActionOverride(Player2,LeaveAreaLUA("AR1501","",[1040.705],6))
ActionOverride(Player3,LeaveAreaLUA("AR1501","",[967.761],6))
ActionOverride(Player4,LeaveAreaLUA("AR1501","",[1018.827],6))
ActionOverride(Player5,LeaveAreaLUA("AR1501","",[1113.744],6))
ActionOverride(Player6,LeaveAreaLUA("AR1501","",[1178.664],6))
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

IF ~~ THEN BEGIN 12 // from: 7.1
  SAY #47919 /* ~Far too dismissive. You show inflexibility. Not desirable. The path will be harder still.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1501","",[1103.652],6))
ActionOverride(Player1,LeaveAreaLUA("AR1501","",[1103.652],6))
ActionOverride(Player2,LeaveAreaLUA("AR1501","",[1040.705],6))
ActionOverride(Player3,LeaveAreaLUA("AR1501","",[967.761],6))
ActionOverride(Player4,LeaveAreaLUA("AR1501","",[1018.827],6))
ActionOverride(Player5,LeaveAreaLUA("AR1501","",[1113.744],6))
ActionOverride(Player6,LeaveAreaLUA("AR1501","",[1178.664],6))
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

IF ~~ THEN BEGIN 13 // from: 7.2
  SAY #47920 /* ~You see a wider part of the picture. Such focus is good. Perhaps you are not lost after all. The path grows easier.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1504","",[230.418],10))
ActionOverride(Player1,LeaveAreaLUA("AR1504","",[230.418],10))
ActionOverride(Player2,LeaveAreaLUA("AR1504","",[255.442],10))
ActionOverride(Player3,LeaveAreaLUA("AR1504","",[279.471],10))
ActionOverride(Player4,LeaveAreaLUA("AR1504","",[179.437],10))
ActionOverride(Player5,LeaveAreaLUA("AR1504","",[215.473],10))
ActionOverride(Player6,LeaveAreaLUA("AR1504","",[171.472],10))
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

IF ~~ THEN BEGIN 14 // from: 7.3
  SAY #47921 /* ~Nothing more than you would see. Such a narrow view is not good. You could be prone to fixation. The path grows harder.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1501","",[1103.652],6))
ActionOverride(Player1,LeaveAreaLUA("AR1501","",[1103.652],6))
ActionOverride(Player2,LeaveAreaLUA("AR1501","",[1040.705],6))
ActionOverride(Player3,LeaveAreaLUA("AR1501","",[967.761],6))
ActionOverride(Player4,LeaveAreaLUA("AR1501","",[1018.827],6))
ActionOverride(Player5,LeaveAreaLUA("AR1501","",[1113.744],6))
ActionOverride(Player6,LeaveAreaLUA("AR1501","",[1178.664],6))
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

IF ~~ THEN BEGIN 15 // from: 7.4
  SAY #47922 /* ~Dismissive, but proactive. I will allow the answer, though my judgment is subjective. The path is a little easier.~ */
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
ActionOverride(Player1,LeaveAreaLUAPanic("AR1504","",[230.418],10))
ActionOverride(Player1,LeaveAreaLUA("AR1504","",[230.418],10))
ActionOverride(Player2,LeaveAreaLUA("AR1504","",[255.442],10))
ActionOverride(Player3,LeaveAreaLUA("AR1504","",[279.471],10))
ActionOverride(Player4,LeaveAreaLUA("AR1504","",[179.437],10))
ActionOverride(Player5,LeaveAreaLUA("AR1504","",[215.473],10))
ActionOverride(Player6,LeaveAreaLUA("AR1504","",[171.472],10))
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
