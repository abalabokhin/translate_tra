// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VALYG25P.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VALYG25P~

IF ~Global("KickedOut","LOCALS",0)
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #65690 /* ~I'm not averse to being on my own for a while, if that's what you want. Your decision.~ [VALY2518] */
  IF ~~ THEN REPLY #65691 /* ~No, stay with the group for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~AreaCheck("AR4500")~ THEN REPLY #65692 /* ~Just wait here, then.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1543.1721])
Face(0)~ GOTO 1
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #65693 /* ~I'll send you back to the pocket plane... wait there.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[1543.1721],0)
~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #70978 /* ~Just wait here, then.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.3
  SAY #65694 /* ~All right. I hope to see you later.~ */
  IF ~~ THEN EXIT
END

IF ~Global("KickedOut","LOCALS",0)
Global("ValygarRomanceActive","GLOBAL",2)~ THEN BEGIN 2 // from:
  SAY #65695 /* ~Are... are you sure you want to part ways? I'd hate it if anything happened to you and I wasn't there.~ */
  IF ~~ THEN REPLY #65696 /* ~Stay with the group, then, my mistake.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~AreaCheck("AR4500")~ THEN REPLY #65697 /* ~Just wait here awhile. I'll be back.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1543.1721])
Face(0)~ GOTO 3
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")~ THEN REPLY #65698 /* ~I'll send you back to the pocket plane... wait for me there.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[1543.1721],0)~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")~ THEN REPLY #70979 /* ~Just wait here awhile. I'll be back.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1 2.3
  SAY #65699 /* ~See you soon, then. Take care of yourself.~ */
  IF ~~ THEN EXIT
END

IF ~Global("KickedOut","LOCALS",1)
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN BEGIN 4 // from:
  SAY #65700 /* ~Good to see you again. Do you need me back in the group?~ [VALY2519] */
  IF ~~ THEN REPLY #65701 /* ~Yes, let's go.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~~ THEN REPLY #65702 /* ~Not yet. Wait here a while longer.~ */ GOTO 6
END

IF ~Global("KickedOut","LOCALS",1)
Global("ValygarRomanceActive","GLOBAL",2)~ THEN BEGIN 5 // from:
  SAY #65703 /* ~I'm relieved to see you still well. I hate to admit it, but I worry about you. Do you need me to rejoin you yet?~ */
  IF ~~ THEN REPLY #65704 /* ~Yes, let's go.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~~ THEN REPLY #65705 /* ~Not yet, wait here a while longer.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.1
  SAY #65706 /* ~No problem. I'll be fine.~ */
  IF ~~ THEN EXIT
END
