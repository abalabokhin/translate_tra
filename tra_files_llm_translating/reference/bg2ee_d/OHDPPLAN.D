// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDPPLAN.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDPPLAN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #89845 /* ~Who are you that dares to corrupt Lunia?~ [OH89845] */
  IF ~~ THEN REPLY #89849 /* ~I am <CHARNAME>. I've just been visiting people in your neighborhood offering some literature about the gods.~ */ GOTO 1
  IF ~~ THEN REPLY #89850 /* ~This is Lunia?! I'm very sorry; I must have taken a wrong turn somewhere. I'm looking for Sigil.~ */ GOTO 1
  IF ~~ THEN REPLY #89852 /* ~Me! I'm the person doing that thing you just described.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #89847 /* ~You jest in the face of divine judgment? Very brave, godling. As long as the gods hold breath, we will see you cast out from this holy place! Destroy them, and cleanse this realm!~ [OH89847] */
  IF ~~ THEN DO ~Shout(777)
Enemy()
~ EXIT
END

IF ~  Global("OHD_timeout","OH5500",1)
~ THEN BEGIN 2 // from:
  SAY #92215 /* ~You cannot escape, mortal. The portals have been closed. You shall not return to the Prime. Stand and die, in justice's name!~ [OH92215] */
  IF ~~ THEN DO ~SetGlobal("OHD_timeout","OH5500",2)
SetGlobal("OHD_LuniaHostile","GLOBAL",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORN25J~ 137
END
