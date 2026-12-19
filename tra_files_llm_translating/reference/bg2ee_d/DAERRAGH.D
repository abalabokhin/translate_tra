// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DAERRAGH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAERRAGH~

IF ~GlobalGT("DAERRAGH","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #10965 /* ~Ah. Well, I'll be on my way, then.~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DAERRAGH)~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #11874 /* ~No, master. I have not had the golem open the cells. He has no key.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
