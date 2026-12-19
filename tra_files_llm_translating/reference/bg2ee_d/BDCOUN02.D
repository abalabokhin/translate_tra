// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDCOUN02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDCOUN02~

IF ~~ THEN BEGIN 0 // from:
  SAY #42040 /* ~Attention, everyone! The honorable Pehllus Tanislove is about to speak!~ */
  IF ~GlobalLT("playmistake","GLOBAL",3)~ THEN DO ~AddexperienceParty(49500)~ EXTERN ~BDCOUN01~ 0
  IF ~GlobalGT("playmistake","GLOBAL",2)
GlobalLT("playmistake","GLOBAL",7)~ THEN DO ~AddexperienceParty(35500)~ EXTERN ~BDCOUN01~ 8
  IF ~GlobalGT("playmistake","GLOBAL",6)~ THEN DO ~AddexperienceParty(19500)~ EXTERN ~BDCOUN01~ 9
END
