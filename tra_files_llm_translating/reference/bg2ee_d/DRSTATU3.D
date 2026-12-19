// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRSTATU3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRSTATU3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #59656 /* ~You would not have this chance if the god of your blood were living. No mortal can stand before a living god defiant.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #59657 /* ~Master the essence, the lingering consciousness of murder. The Slayer walks, and you must block its path.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut72b")
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 2 // from:
  SAY #59674 /* ~You have mastered the death that walks within, tamed the destruction that exists without will. This part of you is subdued for now.~ */
  IF ~~ THEN DO ~AddexperienceParty(30000)
ActionOverride("drstatu2",StartDialogueNoSet(Player1))
~ EXIT
END
