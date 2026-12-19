// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDPLANJ.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDPLANJ~

IF ~  Global("OHD_inscribed_dorn","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #93033 /* ~DORN IL-KHAN! Your name has been inscribed in the Scroll of Retribution. Now you will pay for your crimes!~ [OH93033] */
  IF ~~ THEN DO ~SetGlobal("OHD_inscribed_dorn","GLOBAL",4)
~ EXTERN ~DORN25J~ 91
END

IF ~~ THEN BEGIN 1 // from:
  SAY #93034 /* ~Die, half-orc!~ [OH93034] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHD_inscribed_noober","GLOBAL",4)
~ THEN BEGIN 2 // from:
  SAY #93042 /* ~Noober! Your name has been inscribed in the Scroll of Retribution!~ [OH93042] */
  IF ~~ THEN EXTERN ~OHDNOOB~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #92992 /* ~Face now the judgment of the gods!~ [OH92992] */
  IF ~~ THEN DO ~SetGlobal("OHD_inscribed_noober","GLOBAL",5)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohdnoob2")
~ EXIT
END

IF ~  Global("OHD_inscribed_noober","GLOBAL",5)
~ THEN BEGIN 4 // from:
  SAY #92993 /* ~Did he call you "<CHARNAME>"?~ [OH92993] */
  IF ~~ THEN REPLY #92997 /* ~He did.~ */ DO ~SetGlobal("OHD_inscribed_noober","GLOBAL",6)
~ GOTO 5
  IF ~~ THEN REPLY #92998 /* ~He did, but I have no idea who that is.~ */ DO ~SetGlobal("OHD_inscribed_noober","GLOBAL",6)
~ GOTO 6
  IF ~~ THEN REPLY #92999 /* ~You've done your god's work, planetar. Be on your way.~ */ DO ~SetGlobal("OHD_inscribed_noober","GLOBAL",6)
~ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0 6.0 7.0
  SAY #92994 /* ~I know you, <PRO_RACE>. I know your work. Noober is not the only one who will face the gods' judgment this day.~ [OH92994] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #92995 /* ~I've seen you before...~ [OH92995] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #92996 /* ~You dare speak to me thus? Who are— Wait.~ [OH92996] */
  IF ~~ THEN GOTO 5
END

IF ~  Global("OHD_planetar","OH5400",3)
~ THEN BEGIN 8 // from:
  SAY #89623 /* ~DORN IL-KHAN! Your name has been inscribed in the Scroll of Retribution. Now you will pay for your crimes!~ */
  IF ~~ THEN REPLY #89643 /* ~What right have you to judge Dorn, or anyone?~ */ DO ~SetGlobal("OHD_planetar","OH5400",4)
~ GOTO 10
  IF ~  Global("summur","oh5400",1)
~ THEN REPLY #89644 /* ~The Scroll of Retribution? What is that, like a hit list of the gods?~ */ DO ~SetGlobal("OHD_planetar","OH5400",4)
~ EXTERN ~OHDSWORD~ 8
  IF ~  Global("summaz","oh5400",1)
~ THEN REPLY #89644 /* ~The Scroll of Retribution? What is that, like a hit list of the gods?~ */ DO ~SetGlobal("OHD_planetar","OH5400",4)
~ EXTERN ~OHDSWORD~ 9
  IF ~  !Global("OHD_azothet_sword","GLOBAL",1)
!Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN REPLY #89644 /* ~The Scroll of Retribution? What is that, like a hit list of the gods?~ */ EXTERN ~DORN25J~ 147
  IF ~~ THEN REPLY #89645 /* ~Someday, perhaps. But not today.~ */ DO ~SetGlobal("OHD_planetar","OH5400",4)
~ EXTERN ~DORN25J~ 148
END

IF ~~ THEN BEGIN 9 // from:
  SAY #89627 /* ~Dorn Il-Khan—die!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0
  SAY #89628 /* ~I have not passed judgment—I simply carry it out.~ */
  IF ~~ THEN EXTERN ~DORN25J~ 148
END

IF ~  Global("OHD_planetar","OH5400",5)
~ THEN BEGIN 11 // from:
  SAY #89630 /* ~Those who side with that half-orc will share his damnation! I shall add your name to the Scroll of Retribution myself, <CHARNAME>!~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
SetGlobal("OHD_CRUSADERS","GLOBAL",3)
SetGlobal("OHD_planetar","OH5400",6)
ChangeAIScript("",GENERAL)
ChangeAIScript("",CLASS)
SetInterrupt(TRUE)
~ EXIT
END
