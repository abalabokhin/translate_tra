// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMSMUG01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMSMUG01~

IF ~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #71932 /* ~You don't suppose Balthazar will someday crack down on us, do you? We've always lived peacefully in Amkethran before he took over the order.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #71933 /* ~Esamon snuck into the monastery and took something valuable... he's a master thief, he is! I've, ah, never seen him personally, though.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #71934 /* ~We do all right here. Handle a route between Calimport and Athkatla, normally. Sometimes we supply goods to Myratma and Saradush as well.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #71935 /* ~Sorry, my friend... I've got work to do yet.~ */
  IF ~~ THEN EXIT
END
