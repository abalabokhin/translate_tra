// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLYFGT01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLYFGT01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #35128 /* ~What in blazes is this?! You have made a grand mistake barging in here! You will never counter our secret weapons of fear, surprise... uh... ruthless efficiency and... Oh, forget it! Just kill them!~ */
  IF ~~ THEN DO ~Shout(89)
~ EXIT
END
