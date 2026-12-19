// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBNPC01.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBNPC01~

IF ~  AreaCheck("OH9000")
~ THEN BEGIN 0 // from:
  SAY #74316 /* ~Shadowstep~ */
  IF ~~ THEN REPLY #70082 /* ~Yes.~ */ DO ~SetGlobal("NPC01_HIRED","GLOBAL",1)
ChangeEnemyAlly(Myself,ALLY)
MakeGlobal()
~ EXIT
  IF ~~ THEN REPLY #70083 /* ~No.~ */ EXIT
END
