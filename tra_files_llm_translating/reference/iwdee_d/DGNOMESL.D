// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGNOMESL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGNOMESL~

IF ~  RandomNum(10,1)
~ THEN BEGIN 0 // from:
  SAY #9852 /* ~This is hell. Urdlen and his Worm Realm have nothing on Marketh's mines.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,2)
~ THEN BEGIN 1 // from:
  SAY #9854 /* ~Move along, stranger. You'll only find death down here.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,3)
~ THEN BEGIN 2 // from:
  SAY #9859 /* ~You picked the wrong place to poke your nose. Get out of here before Marketh and his goons find you.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,4)
~ THEN BEGIN 3 // from:
  SAY #9865 /* ~Another day, another ton of gemstones dumped in the lap of a madman.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,5)
~ THEN BEGIN 4 // from:
  SAY #9866 /* ~I used to like mining, you know...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,6)
~ THEN BEGIN 5 // from:
  SAY #9868 /* ~It's said that some of our people escaped from Dorn's and are safe somewhere. Tarnelm in the oubliette may know more.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,7)
~ THEN BEGIN 6 // from:
  SAY #9871 /* ~The mad mage allied with Marketh has bull-headed men and umber hulks serving him. When we fail, the hulks rip us to pieces.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,8)
~ THEN BEGIN 7 // from:
  SAY #9875 /* ~Elementals are being destroyed nearby. I can feel the ground cry out when the earth elementals are harmed.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,9)
~ THEN BEGIN 8 // from:
  SAY #9876 /* ~No! No! Don't hit me! The crossed hands, the bloody wrists! No more!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,10)
~ THEN BEGIN 9 // from:
  SAY #9877 /* ~Stay away from the Artisan's District and Malavon's Dome. Shikata's salamanders are kind compared to the monsters there.~ */
  IF ~~ THEN EXIT
END
