// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDMNK04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDMNK04~

IF ~~ THEN BEGIN 0 // from:
  SAY #28908 /* ~Хорошая работа, Соррем. Твое вступление в орден теперь обеспечено.~ [RSF103] */
  IF ~~ THEN EXTERN ~RSSORREM~ 15
END

IF ~  Dead("RSSORREM")
~ THEN BEGIN 1 // from:
  SAY #28909 /* ~Этот растяпа Соррем провалился. Монах Солнечной Души здесь! Избавьтесь от него!~ [RSF203] */
  IF ~~ THEN DO ~SetGlobal("SORREM_SEVEN_SUNS","GLOBAL",6)
StartCutSceneMode()
StartCutScene("CUTRS1D")
Enemy()
Shout(99)
EscapeAreaMove("AR1102",758,643,S)
~ EXIT
END
