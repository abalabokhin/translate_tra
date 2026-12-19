// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TALKNI01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TALKNI01~

IF ~ReputationLT(LastTalkedToBy,15)
RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #28139 /* ~Blessed be Chaos!~ */
  IF ~~ THEN EXIT
END

IF ~ReputationLT(LastTalkedToBy,15)
RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #28140 /* ~Holy Destruction upon us all!~ */
  IF ~~ THEN EXIT
END

IF ~ReputationLT(LastTalkedToBy,15)
RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #28141 /* ~May the Stormlord's hatred fill you.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationGT(LastTalkedToBy,14)
~ THEN BEGIN 3 // from:
  SAY #28142 /* ~Slave of goodness, your idiocy sickens me. Go back to your starving orphans!~ */
  IF ~~ THEN EXIT
END
