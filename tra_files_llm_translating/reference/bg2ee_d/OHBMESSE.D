// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBMESSE.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBMESSE~

IF ~~ THEN BEGIN 0 // from:
  SAY #90497 /* ~Try it. You won't get three steps before you're sliced to ribbons. Now go eat your dinner.~ */
  IF ~~ THEN EXTERN ~OHBTIMMO~ 69
END

IF ~~ THEN BEGIN 1 // from:
  SAY #90510 /* ~Proceed south to the banquet hall. You can't miss it.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("ohbcut05")
~ EXIT
END

IF ~  OR(2)
Global("OHB_DINNERBELL","MYAREA",0)
Global("OHB_DINNERBELL","MYAREA",1)
~ THEN BEGIN 2 // from:
  SAY #90491 /* ~Quit yer jabbering and listen up! All performers are to report to the banquet hall for the welcoming feast!~ */
  IF ~~ THEN DO ~SetGlobal("OHB_DINNERBELL","MYAREA",2)
~ EXTERN ~OHBGEZZT~ 59
END

IF ~~ THEN BEGIN 3 // from:
  SAY #90494 /* ~The cook's really outdone himself this time, so enjoy. For some of you, it'll be your last meal. Now get going!~ */
  IF ~~ THEN EXTERN ~OHBHORT~ 46
END

IF ~~ THEN BEGIN 4 // from:
  SAY #90507 /* ~Enough.You aren't fighting anyone, orc. Not yet. And you, drow, save the wit for the arena.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #90508 /* ~I'll not say it again. On your way!~ */
  IF ~~ THEN EXTERN ~OHBVOGHI~ 65
END
