// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCAPKID2.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCAPKID2~

IF ~  RandomNum(5,1)
GlobalLT("SPRITE_IS_DEADTalonite","GLOBAL",10)
~ THEN BEGIN 0 // from:
  SAY #1943 /* ~When people die, they turn into skeletons. I'm going to turn into a skeleton.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
GlobalLT("SPRITE_IS_DEADTalonite","GLOBAL",10)
~ THEN BEGIN 1 // from:
  SAY #1944 /* ~Don't let the monsters eat us!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
GlobalLT("SPRITE_IS_DEADTalonite","GLOBAL",10)
~ THEN BEGIN 2 // from:
  SAY #1945 /* ~They think we're yummy.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
GlobalLT("SPRITE_IS_DEADTalonite","GLOBAL",10)
~ THEN BEGIN 3 // from:
  SAY #1946 /* ~I want to punch the monsters in the eye.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
GlobalLT("SPRITE_IS_DEADTalonite","GLOBAL",10)
~ THEN BEGIN 4 // from:
  SAY #1947 /* ~I'm hungry! I'm thirsty!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,1)
GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
~ THEN BEGIN 5 // from:
  SAY #1948 /* ~You kicked 'em in the face! Hoo! Ha! Yah!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
~ THEN BEGIN 6 // from:
  SAY #1949 /* ~Thanks for not letting them turn me into a skeleton.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
~ THEN BEGIN 7 // from:
  SAY #1950 /* ~I get to go home!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
~ THEN BEGIN 8 // from:
  SAY #1951 /* ~Thanks for beating up the monsters.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
~ THEN BEGIN 9 // from:
  SAY #1952 /* ~Yay! Yay! Yay!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 10 // from:
  SAY #1953 /* ~I don't like this place.~ */
  IF ~~ THEN EXIT
END
