// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WILSONP.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WILSONP~

IF ~  Global("KickedOut","LOCALS",0)
!GlobalGT("Chapter","GLOBAL",7)
~ THEN BEGIN 0 // from:
  SAY #87149 /* ~Sniff? Snork! GRROAR!~ */
  IF ~~ THEN REPLY #87150 /* ~I hadn't thought of it that way. All right, you may rejoin me.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87151 /* ~You are eloquent as always, but I'm afraid it changes nothing. This is where we part ways.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
  IF ~~ THEN REPLY #87152 /* ~Hah! I know exactly what you mean. Perhaps another day, we will walk together again.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  Global("KickedOut","LOCALS",1)
~ THEN BEGIN 1 // from:
  SAY #87153 /* ~Growl?~ */
  IF ~~ THEN REPLY #87154 /* ~Of course, Wilson. I'd like nothing more than to have you join me.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87155 /* ~I'm so sorry, Wilson. Where I am heading, bears will not be welcome. Return to where we met.~ */ EXIT
END

IF ~  Global("KickedOut","LOCALS",0)
GlobalGT("Chapter","GLOBAL",7)
~ THEN BEGIN 2 // from:
  SAY #87159 /* ~Mroak? SNORT.~ */
  IF ~~ THEN REPLY #87160 /* ~I'd be lost without your counsel. I need you at my side.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~  !AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")
~ THEN REPLY #87161 /* ~Would that that were possible. For now, however, you must return to the forest. Perhaps we shall meet again.~ */ DO ~SetGlobal("OHR_KickedOut","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[2558.1573],W)
~ EXIT
  IF ~  !AreaCheck("AR4500")
~ THEN REPLY #87162 /* ~I cannot argue the philosophical point, but in practical terms, nothing has changed. Stay here. I will return for you as soon as I can.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
  IF ~  AreaCheck("AR4500")
~ THEN REPLY #87162 /* ~I cannot argue the philosophical point, but in practical terms, nothing has changed. Stay here. I will return for you as soon as I can.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([2558.1573])
Face(W)
~ EXIT
END

IF ~  Global("KickedOut","LOCALS",1)
GlobalGT("Chapter","GLOBAL",7)
~ THEN BEGIN 3 // from:
  SAY #87163 /* ~Rff? Snufflesnuff.~ */
  IF ~~ THEN REPLY #87164 /* ~Yes, of course.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87165 /* ~I fear not. Not yet, at any rate.~ */ EXIT
END
