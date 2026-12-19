// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MUMMY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MUMMY~

IF ~~ THEN BEGIN 0 // from:
  SAY #2416 /* ~Sssssstinking meat... cursssssed with life. There are lawssss even here, rulessss. Final resssst musssst be maintained... defilerssss will die... it is the way of all flesssshhhh. Kaza'sss tome isss gone! Nevaziah'sss ssssstudent ssshall be thy doom. Join me in death...~ */
  IF ~~ THEN EXTERN ~KORGANJ~ 3
END
