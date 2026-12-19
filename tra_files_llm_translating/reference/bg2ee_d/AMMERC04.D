// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMERC04.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMERC04~

IF ~~ THEN BEGIN 0 // from:
  SAY #66805 /* ~We will make a harsh example of you, and maybe others will think twice before they steal from us!~ [4AMERC07] */
  IF ~~ THEN EXTERN ~AMMAYOR~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66810 /* ~The problems of your town are not our problems, Mayor. Your excuses cannot justify your daughter's crimes!~ [4AMERC08] */
  IF ~~ THEN EXTERN ~AMMERC03~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66843 /* ~For the crime of theft, Asana Haraad, we sentence you to death!~ */
  IF ~~ THEN DO ~SetGlobal("amasanaDead","GLOBAL",1)
SetGlobal("AsanaPlot","GLOBAL",2)
StartCutSceneMode()
StartCutScene("cut213a")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #66864 /* ~We are guests in this town, and the daughter of the mayor dares to take our gold! This is an insult which must be repaid in blood!~ */
  IF ~~ THEN EXTERN ~AMMERC03~ 9
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66869 /* ~Repay us? You're talking about nearly 2... uh, I mean 4,000 gold!~ */
  IF ~~ THEN EXTERN ~AMMERC03~ 10
END
