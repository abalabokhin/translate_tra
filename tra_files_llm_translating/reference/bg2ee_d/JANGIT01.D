// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JANGIT01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JANGIT01~

IF ~NumTimesTalkedTo(0)
!Dead("Jangith2")
!StateCheck("Jangith2",STATE_SLEEPING)
~ THEN BEGIN 0 // from:
  SAY #34464 /* ~Ho, Seeker. What information do you have of our prey?~ */
  IF ~~ THEN EXTERN ~JANGIT02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #34466 /* ~You dare to betray the githyanki, manling? Taste righteous death and know that your master will be next!~ */
  IF ~!IsValidForPartyDialog("HaerDalis")
!IsValidForPartyDialog("Edwin")~ THEN DO ~Enemy()~ EXIT
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN DO ~Enemy()~ EXTERN ~HAERDAJ~ 133
  IF ~!IsValidForPartyDialog("HaerDalis")
IsValidForPartyDialog("Edwin")~ THEN DO ~Enemy()~ EXTERN ~EDWINJ~ 138
END
