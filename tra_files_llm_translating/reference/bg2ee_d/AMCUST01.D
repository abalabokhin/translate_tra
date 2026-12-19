// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMCUST01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMCUST01~

IF ~RandomNum(4,1)
!ReputationLT(LastTalkedToBy,10)
!CheckStatLT(LastTalkedToBy,11,CHR)~ THEN BEGIN 0 // from:
  SAY #58883 /* ~Excuse me, I'm just here to find a few things...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)
!ReputationLT(LastTalkedToBy,10)
!CheckStatLT(LastTalkedToBy,11,CHR)~ THEN BEGIN 1 // from:
  SAY #58884 /* ~Wonderful place, isn't it? My friends keep on telling me that you can find almost anything here.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)
!ReputationLT(LastTalkedToBy,10)
!CheckStatLT(LastTalkedToBy,11,CHR)~ THEN BEGIN 2 // from:
  SAY #58885 /* ~They say that Ribald was once a great adventurer himself. I wonder if that's true? Maybe it's how he collected all this... this merchandise.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
!ReputationLT(LastTalkedToBy,10)
!CheckStatLT(LastTalkedToBy,11,CHR)~ THEN BEGIN 3 // from:
  SAY #58886 /* ~This is such a large place... how will I ever find what I'm looking for?~ */
  IF ~~ THEN EXIT
END

IF ~OR(2)
ReputationLT(LastTalkedToBy,10)
CheckStatLT(LastTalkedToBy,11,CHR)~ THEN BEGIN 4 // from:
  SAY #58887 /* ~I've no interest in talking to you, <SIRMAAM>. I'm only here to do some shopping, that's all.~ */
  IF ~~ THEN EXIT
END
