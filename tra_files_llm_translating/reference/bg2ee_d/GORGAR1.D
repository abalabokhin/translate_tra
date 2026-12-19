// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GORGAR1.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GORGAR1~

IF ~~ THEN BEGIN 0 // from:
  SAY #62358 /* ~Does this mean we have a chance, Odren? Does this mean our duty is not lost to us?~ */
  IF ~~ THEN EXTERN ~GORODR1~ 4
END

IF ~~ THEN BEGIN 1 // from:
  SAY #62388 /* ~Odren...? Are you... are you sure that this <CHARNAME> is powerful enough to do what we could not?~ */
  IF ~~ THEN EXTERN ~GORODR1~ 13
END

IF ~~ THEN BEGIN 2 // from:
  SAY #62455 /* ~Praise Helm—he has answered our prayers!~ */
  IF ~~ THEN EXTERN ~GORODR1~ 22
END

IF ~~ THEN BEGIN 3 // from:
  SAY #62480 /* ~You may have access to all the resources of our Order, <CHARNAME>... at a fair price, of course. Would that we were wealthy enough to offer it to you for free.~ */
  IF ~~ THEN EXTERN ~GORODR1~ 28
END

IF ~Global("zGarOdr1Job","GLOBAL",0)
Global("TalkedTozGarOdr1","GLOBAL",0)~ THEN BEGIN 4 // from:
  SAY #62690 /* ~Has Helm brought you to us to aid our mission? You must speak to our revered leader, Brother Odren.~ */
  IF ~~ THEN EXIT
END

IF ~Global("zGarOdr1Job","GLOBAL",0)
Global("TalkedTozGarOdr1","GLOBAL",1)~ THEN BEGIN 5 // from:
  SAY #62691 /* ~Please, <CHARNAME>, we Knights of the Vigil are in desperate need. I beg you to return to Odren and tell him you will help us.~ */
  IF ~~ THEN EXIT
END

IF ~Global("zGarOdr1Job","GLOBAL",2)
Global("TalkedTozGarDemo","GLOBAL",0)~ THEN BEGIN 6 // from:
  SAY #62727 /* ~You may have access both to our healing skills and supplies as well as whatever equipment we have in store, <GABBER>. Come... I will show you what we have available in our stores.~ */
  IF ~~ THEN DO ~StartStore("garlena",LastTalkedToBy())~ EXIT
END
