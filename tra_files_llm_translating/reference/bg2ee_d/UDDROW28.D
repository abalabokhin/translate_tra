// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW28.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW28~

IF ~Gender(LastTalkedToBy,MALE)
RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #52860 /* ~We are the superior fighters in this place, male. Do not bar our way, and do not address us when we do not wish it.~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,MALE)
RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #52861 /* ~I lead the forces of my House in defense of Ust Natha when it is required, fool. You would be nothing but fodder in such a battle.~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,MALE)
RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #52862 /* ~Many of our forces here are... elsewhere. It is not your place to ask questions, male. The matron mothers shall do as they will.~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,FEMALE)
RandomNum(3,1)~ THEN BEGIN 3 // from:
  SAY #52863 /* ~Greetings, female. Perhaps once your position is elevated, you will be accepted into the ranks of the Female Fighters' Society. Or perhaps you will be made a slave. As Lolth wills.~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,FEMALE)
RandomNum(3,2)~ THEN BEGIN 4 // from:
  SAY #52864 /* ~Most of the city's forces are elsewhere... in preparations for a great battle that will come soon. The matron mothers will lead us to true and bloody glory.~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,FEMALE)
RandomNum(3,3)~ THEN BEGIN 5 // from:
  SAY #52865 /* ~If you meet the Handmaidens of Lolth, female, lower your eyes and do not address them. You are nothing to them, just as you are nothing to a matron mother.~ */
  IF ~~ THEN EXIT
END
