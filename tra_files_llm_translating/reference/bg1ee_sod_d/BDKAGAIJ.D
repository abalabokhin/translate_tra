// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKAGAIJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKAGAIJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #57713 /* ~Твоей честью? Давай сделаем поинтереснее, Аджантис. У этого дварфа есть 20 золотых, и он ставит на то, что она избежит правосудия.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 43
  IF ~  IsValidForPartyDialogue("Yeslick")
~ THEN EXTERN ~BDYESLIJ~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #59594 /* ~Ну давай, подходи, заставь меня поплатиться - если считаешь, что сможешь.~ */
  IF ~~ THEN DO ~ActionOverride("bdmummy",Enemy())
~ EXIT
END
