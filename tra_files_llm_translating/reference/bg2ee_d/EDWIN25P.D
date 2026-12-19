// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EDWIN25P.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EDWIN25P~

IF ~Global("KickedOut","LOCALS",0)~ THEN BEGIN 0 // from:
  SAY #65239 /* ~One might assume that there is some logic behind asking such a skilled wizard as I to leave... but I shall be damned if I can figure it out.~ [EDWI2514] */
  IF ~~ THEN REPLY #65240 /* ~Never mind. Stay with me for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~AreaCheck("AR4500")~ THEN REPLY #65241 /* ~Just wait here for a while.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([2552.1445])
Face(2)~ GOTO 1
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #65242 /* ~I'll send you back to the pocket plane... wait for me there.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[2552.1445],2)
~ EXIT
  IF ~!AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")~ THEN REPLY #70948 /* ~Just wait here for a while.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.3
  SAY #65243 /* ~Well, certainly! There is sooo much to keep a great magus such as myself busy here. Look! A rock! How fascinating!~ */
  IF ~~ THEN EXIT
END

IF ~Global("KickedOut","LOCALS",1)~ THEN BEGIN 2 // from:
  SAY #65244 /* ~You have regained your senses and finally recognized my indispensability. This is good! This is good... (Another hour of standing about, I swear, and poof! Fireball!)~ [EDWI2515] */
  IF ~~ THEN REPLY #65245 /* ~Uhhh... okay, yeah. Glad to have you back.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~~ THEN REPLY #65246 /* ~Let's go.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
  IF ~~ THEN REPLY #65247 /* ~Actually, just continue waiting here a while longer.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #65248 /* ~Oh, good. Here I was thinking I would not have enough time to finish my treatise on the rate of grass growth. (Damned monkeys should be drawn and quartered! All of them!)~ */
  IF ~~ THEN EXIT
END
