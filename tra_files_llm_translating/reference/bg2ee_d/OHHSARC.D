// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHSARC.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHSARC~

IF ~  Global("ohh_sarc1","OH7000",1)
~ THEN BEGIN 0 // from:
  SAY #81588 /* ~The top of the ancient stone tomb slides away in an unnaturally easy fashion. Within you can see only darkness, and feel only a cold rush of air from within.~ */
  IF ~  IsGabber(Player1)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut3a")
~ EXIT
  IF ~  IsGabber(Player2)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut3b")
~ EXIT
  IF ~  IsGabber(Player3)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut3c")
~ EXIT
  IF ~  IsGabber(Player4)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut3d")
~ EXIT
  IF ~  IsGabber(Player5)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut3e")
~ EXIT
  IF ~  IsGabber(Player6)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut3f")
~ EXIT
  IF ~~ THEN REPLY #81590 /* ~(Leave the tomb alone.)~ */ EXIT
END

IF ~  Global("ohh_sarc1","OH7000",2)
~ THEN BEGIN 1 // from:
  SAY #81588 /* ~The top of the ancient stone tomb slides away in an unnaturally easy fashion. Within you can see only darkness, and feel only a cold rush of air from within.~ */
  IF ~  IsGabber(Player1)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut31")
~ EXIT
  IF ~  IsGabber(Player2)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut32")
~ EXIT
  IF ~  IsGabber(Player3)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut33")
~ EXIT
  IF ~  IsGabber(Player4)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut34")
~ EXIT
  IF ~  IsGabber(Player5)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut35")
~ EXIT
  IF ~  IsGabber(Player6)
!Name("ohhfak",LastTalkedToBy)
~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ DO ~StartCutSceneMode()
StartCutScene("ohhcut36")
~ EXIT
  IF ~~ THEN REPLY #81590 /* ~(Leave the tomb alone.)~ */ EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #87442 /* ~Neera~ */
  IF ~~ THEN REPLY #81589 /* ~(Climb into the tomb.)~ */ EXIT
  IF ~~ THEN REPLY #81590 /* ~(Leave the tomb alone.)~ */ EXIT
END
