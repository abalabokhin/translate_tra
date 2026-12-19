// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AERIE25P.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AERIE25P~

IF ~Global("KickedOut","LOCALS",0)
Global("AerieHardened","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #65107 /* ~You... you want me to leave already? I—I could still be a lot of help to you!~ [AERI2536] */
  IF ~~ THEN REPLY #65109 /* ~Actually, I've changed my mind. Stay with the party.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~AreaCheck("AR4500")~ THEN REPLY #65110 /* ~I'm sure. Just wait right here for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1700.1175])
Face(14)~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #65111 /* ~I'm sure. I'll send you back to the pocket plane for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[1700.1175],14)

~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #70935 /* ~I'm sure. Just wait right here for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)~ EXIT
END

IF ~Global("KickedOut","LOCALS",0)
Global("AerieHardened","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #65115 /* ~Are you certain you wish me to go? There's still much left undone...~ [AERI2537] */
  IF ~~ THEN REPLY #65116 /* ~Actually, I've changed my mind. Stay with the party.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~AreaCheck("AR4500")~ THEN REPLY #65117 /* ~I'm sure. Just wait right here for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1700.1175])
Face(14)~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #65118 /* ~I'm sure. I'll send you back to the pocket plane for now.~ */ DO ~CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[1700.1175],14)~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #71083 /* ~I'm sure. Just wait right here for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)~ EXIT
END

IF ~Global("KickedOut","LOCALS",1)
Global("AerieHardened","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #65119 /* ~Do... do you need my help, then? I'd be glad to travel with you again.~ */
  IF ~~ THEN REPLY #65120 /* ~Yes, join with me now.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~~ THEN REPLY #65121 /* ~No, wait here for a while yet.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #65122 /* ~All—all right... although I feel rather useless just... just standing around.~ */
  IF ~~ THEN EXIT
END

IF ~Global("KickedOut","LOCALS",1)
Global("AerieHardened","GLOBAL",1)~ THEN BEGIN 4 // from:
  SAY #65123 /* ~Do you need me again? I am willing to take up the fight.~ [AERI2538] */
  IF ~~ THEN REPLY #65124 /* ~Yes, join with me now.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~~ THEN REPLY #65125 /* ~No, wait here for a while yet.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #65126 /* ~All right. But I will not remain here idle forever.~ */
  IF ~~ THEN EXIT
END
