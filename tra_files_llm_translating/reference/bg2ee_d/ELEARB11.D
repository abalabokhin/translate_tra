// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELEARB11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELEARB11~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #47929 /* ~And now comes judgment. Have your thoughts been focused by your ordeal? Have you gained clarity?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47930 /* ~Who can say? It has been quite some time since the process has been refined. Really, I do not think you were intended to survive. ~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #47931 /* ~But I will fulfill my purpose as best I can and use your own words to judge your fate.~ */
  IF ~GlobalsGT("MindTestGood","MindTestBad")
~ THEN GOTO 3
  IF ~GlobalsLT("MindTestGood","MindTestBad")
~ THEN GOTO 4
  IF ~GlobalsEqual("MindTestGood","MindTestBad")
~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #47932 /* ~Your will is satisfactory. You have passed what tests I had to offer. This session is now done. You are free.~ */
  IF ~~ THEN DO ~TriggerActivation("Tran1516",TRUE)
AddXPObject(Player1,51250)
AddXPObject(Player2,51250)
AddXPObject(Player3,51250)
AddXPObject(Player4,51250)
AddXPObject(Player5,51250)
AddXPObject(Player6,51250)
DestroySelf()~ SOLVED_JOURNAL #15719 /* ~Escaping the asylum

I have encountered some kind of arbiter in the asylum maze. I was free to continue after passing his judgment... perhaps out of this madhouse, once and for all?~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 2.2
  SAY #47933 /* ~You have failed to measure up to the standards I have applied. A final test then, to determine your worth. ~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #47934 /* ~Defeat a creature of mind, the embodiment of control over the mental. Do this, and you shall perhaps see the light of day. ~ */
  IF ~~ THEN DO ~CreateCreatureObjectEffect("elmind01","SPFLESHS",Myself)
SetGlobal("Deactivate","AR1508",1)
Deactivate(Myself)
~ EXIT
END

IF ~Dead("elmind01")~ THEN BEGIN 6 // from:
  SAY #47935 /* ~This is all I am capable of judging. You are free of this place, having conquered the madness of it. Go.~ */
  IF ~~ THEN DO ~SetGlobal("Deactivate","AR1508",3)
TriggerActivation("Tran1516",TRUE)
AddXPObject(Player1,41250)
AddXPObject(Player2,41250)
AddXPObject(Player3,41250)
AddXPObject(Player4,41250)
AddXPObject(Player5,41250)
AddXPObject(Player6,41250)
DestroySelf()~ SOLVED_JOURNAL #15719 /* ~Escaping the asylum

I have encountered some kind of arbiter in the asylum maze. I was free to continue after passing his judgment... perhaps out of this madhouse, once and for all?~ */ EXIT
END
