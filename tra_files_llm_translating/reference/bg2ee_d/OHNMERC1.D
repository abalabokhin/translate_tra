// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNMERC1.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNMERC1~

IF ~~ THEN BEGIN 0 // from:
  SAY #93301 /* ~Hurrah!~ */
  IF ~~ THEN EXTERN ~OHNMERC2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #90848 /* ~Hurrah!~ */
  IF ~~ THEN EXTERN ~OHNMERC2~ 1
END

IF ~  RandomNum(8,1)
~ THEN BEGIN 2 // from:
  SAY #90817 /* ~So I kicked him in the head till he was dead!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,2)
~ THEN BEGIN 3 // from:
  SAY #90818 /* ~ I feel like a tune. Anyone know "The Landlord's Daughter"?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,3)
~ THEN BEGIN 4 // from:
  SAY #90819 /* ~Halflings aren't much for a stand-up fight; their standing up is our sitting!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,4)
~ THEN BEGIN 5 // from:
  SAY #90820 /* ~We risk our hides, and the wizards risk their robes. It ain't right.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,5)
~ THEN BEGIN 6 // from:
  SAY #90821 /* ~This ale's been watered down, or I'm a xvart.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,6)
~ THEN BEGIN 7 // from:
  SAY #90822 /* ~Play cards? Not on yer life. I've barely enough money to keep myself from starving.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,7)
~ THEN BEGIN 8 // from:
  SAY #90823 /* ~...And THAT is how I got me first horse.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,8)
~ THEN BEGIN 9 // from:
  SAY #90824 /* ~How many you think we'll lose when the next one surges?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #93152 /* ~Hear, hear! Our commander has something to say!~ */
  IF ~~ THEN EXTERN ~OHNMERC2~ 10
END

IF ~~ THEN BEGIN 11 // from:
  SAY #93159 /* ~Hurrah!~ */
  IF ~~ THEN EXTERN ~OHNMERC2~ 11
END
