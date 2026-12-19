// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ANOME25P.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ANOME25P~

IF ~Global("KickedOut","LOCALS",0)
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #65165 /* ~If you want to part company, then so be it. What would you have me do?~ [ANOM2531] */
  IF ~~ THEN REPLY #65166 /* ~Never mind. Stay in the party, Anomen.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~AreaCheck("AR4500")~ THEN REPLY #65167 /* ~Just wait here.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1470.1400])
Face(0)~ GOTO 1
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #65168 /* ~I'll send you back to the pocket plane. Wait for me there.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
CreateVisualEffectObject("spdimndr",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[1470.1400],0)
~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #70936 /* ~Just wait here.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.3 2.1
  SAY #65169 /* ~As you say... although I have no desire to be standing about if there is something else to be done.~ */
  IF ~~ THEN EXIT
END

IF ~Global("KickedOut","LOCALS",1)
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN BEGIN 2 // from:
  SAY #65170 /* ~Have you changed your mind? I would prefer to be on the road rather than waiting here.~ [ANOM2532] */
  IF ~~ THEN REPLY #65171 /* ~Yes, come with me, Anomen.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~~ THEN REPLY #65172 /* ~Wait here a while longer, actually.~ */ GOTO 1
END

IF ~Global("KickedOut","LOCALS",0)
Global("AnomenRomanceActive","GLOBAL",2)~ THEN BEGIN 3 // from:
  SAY #65173 /* ~You wish to part company, my love? I hope you're only considering a temporary parting... I would not be away from you for long.~ [ANOM2533] */
  IF ~~ THEN REPLY #65174 /* ~My mistake... stay with the party, Anomen.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~AreaCheck("AR4500")~ THEN REPLY #65175 /* ~Wait here... it will not be for long.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([1470.1400])
Face(0)~ GOTO 4
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #65176 /* ~I'll send you back to the pocket plane. Wait for me there.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
CreateVisualEffectObject("spdimndr",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[1470.1400],0)~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #70937 /* ~Wait here... it will not be for long.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.3 5.1
  SAY #65177 /* ~As you wish. I shall await your return eagerly.~ */
  IF ~~ THEN EXIT
END

IF ~Global("KickedOut","LOCALS",1)
Global("AnomenRomanceActive","GLOBAL",2)~ THEN BEGIN 5 // from:
  SAY #65178 /* ~Do you need me to join with you once again, my love?~ [ANOM2534] */
  IF ~~ THEN REPLY #65179 /* ~Yes, come with me.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~~ THEN REPLY #65180 /* ~Actually, wait here a while longer.~ */ GOTO 4
END
