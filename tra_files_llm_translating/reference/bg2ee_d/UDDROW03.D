// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW03~

IF ~GlobalLT("udDrowPlot","GLOBAL",30)~ THEN BEGIN 0 // from:
  SAY #52327 /* ~The time has come for the ritual... The matron mother has sent for you to come and be present for its casting. Follow me, honored ones.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut44t")~ EXIT
END

IF ~Dead("Ardulace")~ THEN BEGIN 1 // from:
  SAY #52331 /* ~The... the matron is dead?! The ritual has failed?! What has happened?! Someone will pay once the Handmaidens discover who is at fault!~ */
  IF ~~ THEN EXIT
END
