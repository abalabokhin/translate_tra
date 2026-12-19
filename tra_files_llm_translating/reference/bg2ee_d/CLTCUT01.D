// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CLTCUT01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CLTCUT01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #50152 /* ~Do you revoke the weakness of the sighted?~ */
  IF ~~ THEN EXTERN ~CLTCUT02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #50154 /* ~Then you revoke the false power of sight and embrace the true vision of Holy Blindness?~ */
  IF ~~ THEN EXTERN ~CLTCUT02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #50156 /* ~Then what must done to set things aright?~ */
  IF ~~ THEN EXTERN ~CLTCUT02~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #50158 /* ~So shall it be done! Be you pure of intent, and you shall live. Cling to the foul sight, and you shall die. Let it be done!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut43a")
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 4 // from:
  SAY #50161 /* ~The Unseeing Eye is always here. He sees that you are not worthy, and the blood at my feet proves it. Take him away. Throw the body down into the Pit of the Faithless.~ */
  IF ~~ THEN EXTERN ~CLTCUT03~ 0
END
