// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : APPAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~APPAR~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #23177 /* ~No possessions held or worn, a form that carries its own feathered coat. To show that material things come and go, and that some do not need them at all.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23187 /* ~I... am your death! I can take no more of this!~ */
  IF ~~ THEN DO ~Kill("APPAR")
~ EXIT
END
