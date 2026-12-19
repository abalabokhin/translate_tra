// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGNOMEBL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGNOMEBL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7927 /* ~This deep gnome has had his eyes cut out. When he hears you approach, he flinches and scuttles away. He seems too terrified to talk.~ */
  IF ~~ THEN EXIT
END
