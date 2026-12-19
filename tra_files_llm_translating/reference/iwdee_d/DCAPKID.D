// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCAPKID.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCAPKID~

IF ~  RandomNum(5,1)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #1903 /* ~When people die, they turn into skeletons. I'm going to turn into a skeleton.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #1904 /* ~Don't let the monsters eat us!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #1905 /* ~They think we're yummy.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #1906 /* ~I want to punch the monsters in the eye.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #1907 /* ~I'm hungry! I'm thirsty!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,1)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #1908 /* ~You kicked 'em in the face! Hoo! Ha! Yah!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #1909 /* ~Thanks for not letting them turn me into a skeleton.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #1910 /* ~I get to go home!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #1911 /* ~Thanks for beating up the monsters.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #1912 /* ~Yay! Yay! Yay!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 10 // from:
  SAY #1913 /* ~I don't like this place.~ */
  IF ~~ THEN EXIT
END
