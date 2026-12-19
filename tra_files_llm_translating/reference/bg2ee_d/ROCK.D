// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ROCK.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ROCK~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #68589 /* ~Ha, brother! Fools have come for our treasure!~ */
  IF ~~ THEN DO ~SetGlobal("IceSalamanderSpawn","AR3017",1)~ EXIT
  IF ~!Dead("Garock")
See("Garock")
!StateCheck("Garock",STATE_SLEEPING)~ THEN DO ~SetGlobal("IceSalamanderSpawn","AR3017",1)~ EXTERN ~GAROCK~ 0
END
