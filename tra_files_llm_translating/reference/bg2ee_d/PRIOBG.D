// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PRIOBG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PRIOBG~

IF ~false()~ THEN BEGIN 0 // from:
  SAY #15401 /* ~*yawn*... I'm... I live to see the Earthmother's dawn once more? Then... then you have succeeded. Excellent. And Ployer? What of him?~ */
  IF ~~ THEN REPLY #15402 /* ~Never mind.~ */ DO ~~ EXIT
  IF ~~ THEN REPLY #15403 /* ~He will not bother you further, of that I am certain. Let's go.~ */ DO ~~ EXIT
END
