// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VAELAG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VAELAG~

IF ~Global("JanLissaPlot","GLOBAL",12)
~ THEN BEGIN 0 // from:
  SAY #2120 /* ~Ah, Jansen! Been here all the time while your cronies look for a cure. She recovered on her own. No thanks to you.~ */
  IF ~~ THEN EXTERN ~LISSA~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2121 /* ~You listen, girl, this is between me and him. He's been trying to steal you from me ever since we first met.~ */
  IF ~~ THEN EXTERN ~JANP~ 12
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2122 /* ~You've been away too long, boy. You don't know whom you're talking to. Guards! Take him outside. ~ */
  IF ~~ THEN EXTERN ~LISSA~ 8
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2123 /* ~Very well. Be quick, I can't stand the stench of these slums for much longer.~ */
  IF ~~ THEN DO ~SetGlobal("JanLissaPlot","GLOBAL",13)
~ EXIT
END
