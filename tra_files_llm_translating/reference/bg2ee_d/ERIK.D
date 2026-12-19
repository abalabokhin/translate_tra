// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ERIK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ERIK~

IF ~Global("JonHit","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #17639 /* ~I shall have to think on this. Farewell.~ */
  IF ~~ THEN DO ~SetGlobal("JonHit","GLOBAL",2)
ChangeEnemyAlly(Myself,NEUTRAL)
ChangeEnemyAlly("Jondal",NEUTRAL)
ClearAllActions()
ActionOverride("Jondal",EscapeArea())
EscapeArea()
~ EXIT
END
