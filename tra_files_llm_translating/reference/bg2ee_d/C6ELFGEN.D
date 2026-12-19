// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6ELFGEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6ELFGEN~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #61205 /* ~Speak through General Sovalidaas or Elhan if you must speak at all, outsider. I have nothing for you.~ */
  IF ~~ THEN EXIT
END
