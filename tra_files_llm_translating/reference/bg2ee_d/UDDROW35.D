// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW35.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW35~

IF ~Gender(LastTalkedToBy,MALE)~ THEN BEGIN 0 // from:
  SAY #52909 /* ~Do not dare to address me, male! Look down upon the ground when I pass, and praise the Dark Mother of All Drow that you even possess your grovelling life!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,1)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 1 // from:
  SAY #52910 /* ~Praise be to Lolth, the Queen of Spiders!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 2 // from:
  SAY #52911 /* ~Have you attended your duties within the temple of late, child? If not, there shall certainly be lashes at the end of a tentacle rod awaiting you!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 3 // from:
  SAY #52912 /* ~I do not recognize you, female. You shall be looked at closely, and if you be a faithful follower of the Spider Queen, you shall do as the priestesses command soon enough.~ */
  IF ~~ THEN EXIT
END
