// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KORSCROO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KORSCROO~

IF ~Global("KorganTomb","GLOBAL",1)
Dead("Pimlico")
!InParty("Korgan")
!Dead("korshag")
!StateCheck("korshag",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #30603 /* ~A fine days the days the days. Heheee, I's the gold to dance wit' queens... Hey! Get out of me view! You'll get a coin o'er yer eyes if you bother me again.~ */
  IF ~~ THEN EXTERN ~KORSHAG~ 5
END
