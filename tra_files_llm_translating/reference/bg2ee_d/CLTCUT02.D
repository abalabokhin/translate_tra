// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CLTCUT02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CLTCUT02~

IF ~~ THEN BEGIN 0 // from:
  SAY #50153 /* ~I do. ~ */
  IF ~~ THEN EXTERN ~CLTCUT01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #50155 /* ~I revoke it.~ */
  IF ~~ THEN EXTERN ~CLTCUT01~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #50157 /* ~Take my foul sight, master. Let the orbs and their poisonous sight be torn from my body! Let me be made pure!~ */
  IF ~~ THEN EXTERN ~CLTCUT01~ 3
END

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 3 // from:
  SAY #50159 /* ~Aaaaghhh!~ */
  IF ~~ THEN DO ~ActionOverride("cltcut01",Wait(2))
ActionOverride("cltcut01",StartDialogueNoSet([PC]))
PlayDeadInterruptable(50)
~ EXIT
END
