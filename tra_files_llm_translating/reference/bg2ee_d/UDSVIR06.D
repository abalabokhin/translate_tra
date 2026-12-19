// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDSVIR06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDSVIR06~

IF ~Global("PermissionToOpenDoor","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #50800 /* ~This passage is unpassable unless sent by the lord of this place. Speak to our lead, and he may grant access.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #50801 /* ~Until then, gnomish magic protects the seal. Tamper not or you endanger us all.~ */
  IF ~~ THEN EXIT
END

IF ~Global("PermissionToOpenDoor","GLOBAL",1)~ THEN BEGIN 2 // from:
  SAY #50802 /* ~I have been informed of the permission given. You may pass into the depths if you wish, though I worry for the dangers you may face.~ */
  IF ~~ THEN DO ~Unlock("Door01")
Spell(Myself,DO_NOTHING)
OpenDoor("Door01")
EscapeArea()~ EXIT
END
