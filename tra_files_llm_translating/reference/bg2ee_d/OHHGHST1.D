// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHGHST1.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHGHST1~

IF ~~ THEN BEGIN 0 // from:
  SAY #80985 /* ~The tomb must be opened...~ */
  IF ~~ THEN EXTERN ~OHHGHST2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #80994 /* ~Awake the Sleeper!~ */
  IF ~  !IfValidForPartyDialogue("minsc")
~ THEN DO ~Enemy()
ActionOverride("OHHGHST2",Enemy())
~ EXIT
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSCJ~ 255
END
