// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSHAD2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSHAD2~

IF ~~ THEN BEGIN 0 // from:
  SAY #83232 /* ~You lied to us, Alorgoth! You promised us a world of light to devour!~ */
  IF ~~ THEN EXTERN ~OHRALOR2~ 32
END

IF ~~ THEN BEGIN 1 // from:
  SAY #83234 /* ~We'll sup on your soul, deceiver.~ */
  IF ~~ THEN DO ~CreateCreature("OHRSHAD3",[-1.-1],S)
CreateCreature("OHRSHAD3",[-1.-1],S)
CreateCreature("OHRSHAD3",[-1.-1],S)
CreateCreature("OHRSHAD3",[-1.-1],S)
CreateCreature("OHRSHAD3",[-1.-1],S)
Shout(112)
Attack("OHRALOR")
~ EXTERN ~OHRALOR2~ 33
END
