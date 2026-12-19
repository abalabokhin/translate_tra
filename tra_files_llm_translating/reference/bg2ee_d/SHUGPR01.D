// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHUGPR01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHUGPR01~

IF ~Global("zGarOdr1Job","GLOBAL",0)
RandomNum(2,2)~ THEN BEGIN 0 // from:
  SAY #67271 /* ~We are members of a Helmite sect, the Knights of the Vigil. We are here on a most vital mission!~ */
  IF ~~ THEN EXIT
END

IF ~Global("zGarOdr1Job","GLOBAL",0)
RandomNum(2,1)~ THEN BEGIN 1 // from:
  SAY #67272 /* ~Speak to Odren, I beg you! We must fulfill our mission for Helm!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("zGarOdr1Job","GLOBAL",0)
RandomNum(4,1)~ THEN BEGIN 2 // from:
  SAY #67273 /* ~Thank you, stranger, for aiding us in our time of need.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("zGarOdr1Job","GLOBAL",0)
RandomNum(4,2)~ THEN BEGIN 3 // from:
  SAY #67274 /* ~Good luck to you. I pray that the Imprisoned One has not yet escaped!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("zGarOdr1Job","GLOBAL",0)
RandomNum(4,3)~ THEN BEGIN 4 // from:
  SAY #67275 /* ~If you desire any of our supplies, I'm sure Sister Garlena can aid you.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("zGarOdr1Job","GLOBAL",0)
RandomNum(4,4)~ THEN BEGIN 5 // from:
  SAY #67276 /* ~We shall pray for your quick success, <BROTHERSISTER>. The future of the Knights of the Vigil rests on your shoulders!~ */
  IF ~~ THEN EXIT
END
