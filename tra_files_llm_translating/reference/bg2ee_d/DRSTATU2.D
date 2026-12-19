// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRSTATU2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRSTATU2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #59653 /* ~The essence of you shall be distilled, the darkness removed and given legs of its own.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #59655 /* ~You will stand apart, against each other. Physical form shall be given to the battle of wills that you face.~ */
  IF ~~ THEN GOTO 3
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 2 // from:
  SAY #59675 /* ~Now to repair, for your heart is still a void. You must retrieve what was stolen, or your efforts were wasted. The Exile must be countered.~ */
  IF ~~ THEN DO ~ActionOverride("drstatu1",StartDialogueNoSet(Player1))
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #59711 /* ~Do not oppose what comes with its own weapons. Defend your mortality with the guise of a mortal.~ */
  IF ~~ THEN DO ~ActionOverride("drstatu3",StartDialogueNoSet(Player1))
~ EXIT
END
