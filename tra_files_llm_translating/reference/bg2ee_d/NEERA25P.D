// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NEERA25P.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NEERA25P~

IF ~  Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #89616 /* ~Are you sure you want me to go? I feel a helpful wild surge just around the corner—well, that or an unhelpful one.~ [OH89616] */
  IF ~  !AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")
~ THEN REPLY #89617 /* ~Return to the pocket plane for now.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[2172.1168],SW)
~ EXIT
  IF ~  !AreaCheck("AR4500")
~ THEN REPLY #88553 /* ~Wait for me here. I'll return for you when I need you.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
  IF ~  AreaCheck("AR4500")
~ THEN REPLY #88553 /* ~Wait for me here. I'll return for you when I need you.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
MoveToPointNoInterrupt([2172.1168])
Face(SW)
~ EXIT
  IF ~~ THEN REPLY #89618 /* ~If that's the case, you can stay.~ */ DO ~JoinParty()
~ EXIT
END

IF ~  Global("KickedOut","LOCALS",1)
~ THEN BEGIN 1 // from:
  SAY #89619 /* ~Oh good, you're back! Do you want me to join you after all? Hint: The answer is "yes!"~ [OH89619] */
  IF ~~ THEN REPLY #89620 /* ~Thanks for the hint. Yes!~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #89621 /* ~Sorry, Neera. Wait here for now.~ */ EXIT
END
