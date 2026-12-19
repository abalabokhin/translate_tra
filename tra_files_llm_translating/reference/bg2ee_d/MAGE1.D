// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MAGE1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MAGE1~

IF ~!Class(LastTalkedToBy,MAGE)
!Class(LastTalkedToBy,MAGE_THIEF)
!Class(LastTalkedToBy,CLERIC_MAGE)
!Class(LastTalkedToBy,FIGHTER_MAGE)
!Class(LastTalkedToBy,FIGHTER_MAGE_THIEF)
~ THEN BEGIN 0 // from:
  SAY #19287 /* ~I am a member of the Cowled Wizards, and I have no interest in speaking to a mundane such as yourself. Excuse me.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #19288 /* ~I am a full member of the Cowled Wizards, fool. Either attain that level yourself or you are completely below the worth of my notice. Begone.~ */
  IF ~~ THEN EXIT
END
