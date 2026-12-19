// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HABIB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HABIB~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #59844 /* ~No! My name is Habib Khalid Achmed Allafif, and I cannot be captured! I will throw my mighty scimitar at your head rather than suffer the indignity of prison! Hiiii-YAA!~ */
  IF ~~ THEN DO ~SetGlobal("SpawnHabib","GLOBAL",3)
~ EXIT
END
