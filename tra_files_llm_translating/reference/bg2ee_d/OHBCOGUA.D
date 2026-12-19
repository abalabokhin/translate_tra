// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBCOGUA.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBCOGUA~

IF ~~ THEN BEGIN 0 // from:
  SAY #90620 /* ~I could fry you and your friends a dozen ways. Stay out of the kitchen.~ */
  IF ~~ THEN EXTERN ~OHBCOOK~ 5
END

IF ~  GlobalLT("OHB_COOK_POISON","GLOBAL",5)
Global("OHB_COOK_MUSHROOM","GLOBAL",0)
RandomNum(4,1)
~ THEN BEGIN 1 // from:
  SAY #91861 /* ~You have no business in the kitchen. Get out of here, now.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("OHB_COOK_POISON","GLOBAL",5)
Global("OHB_COOK_MUSHROOM","GLOBAL",0)
RandomNum(4,2)
~ THEN BEGIN 2 // from:
  SAY #91862 /* ~Move! You're in the way.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("OHB_COOK_POISON","GLOBAL",5)
Global("OHB_COOK_MUSHROOM","GLOBAL",0)
RandomNum(4,3)
~ THEN BEGIN 3 // from:
  SAY #91863 /* ~Why are you still here? Go away before I get angry.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("OHB_COOK_POISON","GLOBAL",5)
Global("OHB_COOK_MUSHROOM","GLOBAL",0)
RandomNum(4,4)
~ THEN BEGIN 4 // from:
  SAY #91864 /* ~What did I tell you? Get out!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #93816 /* ~Can I have a bit of the soup too, boss?~ */
  IF ~~ THEN EXTERN ~OHBCOOK~ 28
END

IF ~  OR(2)
Global("OHB_COOK_MUSHROOM","GLOBAL",1)
Global("OHB_COOK_MUSHROOM","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #93890 /* ~Cook's waiting on that mushroom chunk. Don't disappoint him.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
Global("OHB_COOK_POISON","GLOBAL",5)
Global("OHB_COOK_MUSHROOM","GLOBAL",3)
~ THEN BEGIN 7 // from:
  SAY #93891 /* ~Cook doesn't mind you so much. Just don't bother him.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 8 // from:
  SAY #93892 /* ~Move. You're not needed here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #90643 /* ~Out! Out of here, now!~ */
  IF ~~ THEN EXTERN ~OHBCOOK~ 47
END
