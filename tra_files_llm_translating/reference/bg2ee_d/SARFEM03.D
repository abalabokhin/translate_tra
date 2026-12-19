// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARFEM03.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARFEM03~

IF ~!Dead("gromnir")
~ THEN BEGIN 0 // from:
  SAY #64264 /* ~Please help us! Gromnir's men terrorize us in the streets, and I fear the army outside will soon burn Saradush to the ground.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("gromnir")
~ THEN BEGIN 1 // from:
  SAY #64265 /* ~You have saved us from the tyrant Gromnir. Please don't abandon us now! The army of Yaga-Shura will burn Saradush to the ground if you don't save us!~ */
  IF ~~ THEN EXIT
END
