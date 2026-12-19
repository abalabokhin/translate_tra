// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRMUR07.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRMUR07~

IF ~~ THEN BEGIN 0 // from:
  SAY #54618 /* ~Galvena! We have a guest.~ */
  IF ~~ THEN EXTERN ~PIRMUR01~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #54629 /* ~Arrogance is a common trait among the dregs of adventuring. ~ */
  IF ~~ THEN EXTERN ~PIRMUR01~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #54633 /* ~With pleasure!~ */
  IF ~~ THEN DO ~ActionOverride("pirmur10",MoveToPointNoInterrupt([545.150]))
ActionOverride("pirmur10",DisplayStringHead(Myself,44005))
ActionOverride("pirmur01",Enemy())
Enemy()~ EXIT
END
