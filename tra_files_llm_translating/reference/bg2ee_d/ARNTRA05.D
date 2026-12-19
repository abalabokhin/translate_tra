// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNTRA05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNTRA05~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #39121 /* ~Hee hee! They always fall for that! Pelanna! I need a new trainee!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Yoshimo")~ THEN DO ~MoveToPointNoInterrupt([2911.788])
DestroySelf()
~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~MoveToPointNoInterrupt([2911.788])
DestroySelf()~ EXTERN ~KELDORJ~ 183
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Nalia")~ THEN DO ~MoveToPointNoInterrupt([2911.788])
DestroySelf()~ EXTERN ~NALIAJ~ 266
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Nalia")
IsValidForPartyDialog("Yoshimo")~ THEN DO ~MoveToPointNoInterrupt([2911.788])
EscapeArea()~ EXTERN ~YOSHJ~ 88
END
