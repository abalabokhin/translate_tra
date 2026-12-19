// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CERND25P.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CERND25P~

IF ~Global("KickedOut","LOCALS",0)~ THEN BEGIN 0 // from:
  SAY #65203 /* ~I see you have made a decision. Am I to leave your company then, my friend?~ [CERN2516] */
  IF ~~ THEN REPLY #65204 /* ~No, my mistake. Stay with me for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~AreaCheck("AR4500")~ THEN REPLY #65205 /* ~Yes. Just wait here for a while.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1619.1790])
Face(8)~ GOTO 1
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #65206 /* ~Yes. I will send you back to the pocket plane. Wait there for a while.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[1619.1790],8)
~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #70945 /* ~Yes. Just wait here for a while.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.3
  SAY #65207 /* ~As you wish. I am sure you will proceed as you see fit... you are like a force of nature in many respects, my friend, and one that I am constantly awed to witness.~ */
  IF ~~ THEN EXIT
END

IF ~Global("KickedOut","LOCALS",1)~ THEN BEGIN 2 // from:
  SAY #65208 /* ~You have returned, my friend. I take it that you have a need of me? I am more than willing to serve.~ [CERN2517] */
  IF ~~ THEN REPLY #65209 /* ~Yes... join with me again, Cernd.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~AreaCheck("AR4500")~ THEN REPLY #65210 /* ~Not just yet. Wait a while more.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1619.1790])
Face(8)~ GOTO 3
  IF ~!AreaCheck("AR4500")~ THEN REPLY #65211 /* ~Not just yet. Wait a while longer.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #65212 /* ~That does not bother me in the slightest. Return when you wish. I find this strange plane of yours rather... fascinating.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #65213 /* ~Than I shall harbor my patience and endurance as do the trees. Return when you will, my friend, and I shall endeavor to serve you then if I am able.~ */
  IF ~~ THEN EXIT
END
