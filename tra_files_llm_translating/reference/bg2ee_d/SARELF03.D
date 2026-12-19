// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARELF03.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARELF03~

IF ~Global("elfsanctuary","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #71429 /* ~Gromnir's soldiers follow us everywhere we go in this city! They won't leave us alone!~ */
  IF ~~ THEN EXIT
END

IF ~OR(2)
Global("elfsanctuary","GLOBAL",1)
Global("elfsanctuary","GLOBAL",2)~ THEN BEGIN 1 // from:
  SAY #73361 /* ~We must wander the streets like vagabonds!~ */
  IF ~~ THEN EXTERN ~SARELF01~ 2
END

IF ~Global("elfsanctuary","GLOBAL",3)~ THEN BEGIN 2 // from:
  SAY #73371 /* ~We owe you our lives, my <LADYLORD>! Thank you, from all of us.~ */
  IF ~~ THEN EXIT
END
