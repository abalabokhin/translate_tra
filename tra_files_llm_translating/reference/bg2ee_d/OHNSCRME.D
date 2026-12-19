// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSCRME.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSCRME~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #91675 /* ~I sell scrolls. Looks like we're both lucky the Cowled Wizards leave this place alone, eh?~ */
  IF ~~ THEN REPLY #91676 /* ~Let me see what you have.~ */ DO ~StartStore("OHNSCRME",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #91677 /* ~Scrolls? On second thought, never mind.~ */ EXIT
END
