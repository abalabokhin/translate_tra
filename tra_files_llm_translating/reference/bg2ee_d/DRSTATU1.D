// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRSTATU1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRSTATU1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #59651 /* ~Your soul governs your will. Without it, you are divided. Your fate is contested within you. ~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #59652 /* ~You are being pulled apart and must take back the right to direct your life.~ */
  IF ~~ THEN DO ~ActionOverride("drstatu2",StartDialogueNoSet(Player1))
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 2 // from:
  SAY #59663 /* ~You have rescued your fate, but Irenicus holds your spirit within him. You must reclaim your soul, or you will have no life to guide.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #59686 /* ~Accept this guidance, protect your fate. Know that trials come often for those that walk in the shadow of gods.~ */
  IF ~~ THEN DO ~SetGlobal("MasteredTheSlayer","GLOBAL",1)
ActionOverride("drstatu2",DestroySelf())
ActionOverride("drstatu3",DestroySelf())
DestroySelf()
~ EXIT
END
