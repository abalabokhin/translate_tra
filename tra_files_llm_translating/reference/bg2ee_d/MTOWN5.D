// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOWN5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOWN5~

IF ~See("Jan")
InParty("Jan")
!StateCheck("Jan",STATE_SLEEPING)
RandomNum(2,1)
Global("mtown5jan","AR0406",0)
~ THEN BEGIN 0 // from:
  SAY #15141 /* ~Well, if it don't be me gnome friend, Jan. How be th' family, if ye don't mind me askin'?~ */
  IF ~~ THEN DO ~SetGlobal("mtown5jan","AR0406",1)~ EXTERN ~JANJ~ 47
END

IF ~See("Minsc")
InParty("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
RandomNum(2,1)
Global("mtown5minsc","AR0406",0)
~ THEN BEGIN 1 // from:
  SAY #15153 /* ~Hey there, big fella. Why don't ye put yer feet to a rest an' lets me buy ye a drink, aye?~ */
  IF ~~ THEN DO ~SetGlobal("mtown5minsc","AR0406",1)~ EXTERN ~MINSCJ~ 34
END

IF ~See("Aerie")
InParty("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
RandomNum(2,1)
Global("mtown5aerie","AR0406",0)
~ THEN BEGIN 2 // from:
  SAY #15159 /* ~Ahhh, lass, ye're a sight fer old eyes, lovely as ye are. Mayhap ye'll sit with a lonely man?~ */
  IF ~~ THEN DO ~SetGlobal("mtown5aerie","AR0406",1)~ EXTERN ~AERIEJ~ 14
END

IF ~See("Yoshimo")
InParty("Yoshimo")
!StateCheck("Yoshimo",STATE_SLEEPING)
RandomNum(2,1)
Global("mtown5yoshimo","AR0406",0)
~ THEN BEGIN 3 // from:
  SAY #15170 /* ~Aye now, friend... does I knows ye?~ */
  IF ~~ THEN DO ~SetGlobal("mtown5yoshimo","AR0406",1)~ EXTERN ~YOSHJ~ 3
END

IF ~RandomNum(7,1)~ THEN BEGIN 4 // from:
  SAY #15172 /* ~I be comin' here for th' little friendship I can gets in the back, when I cans afford it, that is.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,2)~ THEN BEGIN 5 // from:
  SAY #15174 /* ~Me wife is such a harpy, she is. This be the only place I can come to be away from the woman.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,3)~ THEN BEGIN 6 // from:
  SAY #15175 /* ~I hears that Lehtinan puts on a good fight, sometimes as is. I've never been seein' it for myself, however.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,4)~ THEN BEGIN 7 // from:
  SAY #15176 /* ~What kind o' watered-down dross is this? Why does I even comes here?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,5)~ THEN BEGIN 8 // from:
  SAY #15177 /* ~The brats keep whinin' for the circus, an' the wife keeps whinin' for coin. Me, I avoids 'em both. Let the brats get a job, and the wife can go to th' bleedin' circus, for all I care.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,6)~ THEN BEGIN 9 // from:
  SAY #15178 /* ~It may be a terrible thing that Sister Aya is missing, but that means that I can be comin' here instead o' going to temple, aye?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,7)~ THEN BEGIN 10 // from:
  SAY #15179 /* ~I don't be feelin' so good...~ */
  IF ~~ THEN EXIT
END
