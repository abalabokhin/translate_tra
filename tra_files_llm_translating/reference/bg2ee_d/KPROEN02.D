// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPROEN02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPROEN02~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #40436 /* ~My lord has bade me to come within and give you this message, since you are arrogant enough to refuse him at the door.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40437 /* ~He says that he will not allow you to keep playing at being the <PRO_LADYLORD> of this keep which is rightfully his. Lady Nalia had no legal right to give Roenall land to someone else.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #40438 /* ~And since you will not be reasonable about this, Lord Roenall will return... with an army. That is all.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
MoveToPoint([1149.960])
SetGlobal("KeepPlot","GLOBAL",16)
ActionOverride("kpdomo01",StartDialogueNoSet(Player1))
EscapeArea()
~ EXIT
END

IF ~Global("KeepPlot","GLOBAL",8)~ THEN BEGIN 3 // from:
  SAY #40666 /* ~You will not harm my Lord Roenall! You will die first!~ */
  IF ~~ THEN EXIT
END
