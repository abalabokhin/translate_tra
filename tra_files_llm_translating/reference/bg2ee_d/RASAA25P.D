// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RASAA25P.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RASAA25P~

IF ~  Global("OHR_FINALE","GLOBAL",22)
~ THEN BEGIN 0 // from:
  SAY #83231 /* ~Gamaz! I'll join you soon, and I'll not come alone!~ [OH83231] */
  IF ~~ THEN EXTERN ~OHRSHAD2~ 0
END

IF ~  Global("OHR_KickedOut","LOCALS",0)
~ THEN BEGIN 1 // from:
  SAY #84994 /* ~So this is how it ends. Do you truly wish for our threads to become untangled?~ [OH84994] */
  IF ~~ THEN REPLY #84995 /* ~No, my friend. It's not over for us—not yet.~ */ DO ~JoinParty()
~ EXIT
  IF ~  !AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")
~ THEN REPLY #84996 /* ~Don't say it's an end. Think of it rather as an intermission. I'll send you back to the pocket plane. Wait for me there.~ */ DO ~SetGlobal("OHR_KickedOut","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[2260.1239],SWW)
~ EXIT
  IF ~  !AreaCheck("AR4500")
~ THEN REPLY #84997 /* ~I do. Wait for me here, and I shall return.~ */ DO ~SetGlobal("OHR_KickedOut","LOCALS",1)
~ EXIT
  IF ~  AreaCheck("AR4500")
~ THEN REPLY #84997 /* ~I do. Wait for me here, and I shall return.~ */ DO ~SetGlobal("OHR_KickedOut","LOCALS",1)
MoveToPointNoInterrupt([2260.1239])
Face(SWW)
~ EXIT
END

IF ~  Global("OHR_KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #84998 /* ~Ho there! Is there any way I can assist you, my friend?~ [OH84998] */
  IF ~~ THEN REPLY #84999 /* ~Let's find out.~ */ DO ~SetGlobal("OHR_KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #85000 /* ~None that I can think of.~ */ EXIT
END
