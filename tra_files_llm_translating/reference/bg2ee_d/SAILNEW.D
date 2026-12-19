// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAILNEW.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAILNEW~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19636 /* ~Jaheira judged by the Harpers

The man who gave me Jaheira's note returned, appearing to have full knowledge of the incident with Galvarey and Dermin, and more than a little knowledge of myself. His only concern, it seems, was to ask Jaheira if she regretted her actions... and she was not sure. The man was disappointed and told her that perhaps she was not as in the right as he thought... and that her doubt would be punishment enough. And then he left.~ */
  IF ~~ THEN EXIT
END
