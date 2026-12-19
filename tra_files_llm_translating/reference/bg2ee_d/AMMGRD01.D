// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMGRD01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMGRD01~

IF ~GlobalLT("Enclave","GLOBAL",2)
!Global("METBAL","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #71667 /* ~The monastery gate is sealed, except to those who have business within. So move on.~ */
  IF ~~ THEN EXIT
END

IF ~!GlobalLT("Enclave","GLOBAL",2)~ THEN BEGIN 1 // from:
  SAY #71781 /* ~It's <PRO_HIMHER>! Destroy <PRO_HIMHER>, in the name of all that is righteous!~ */
  IF ~~ THEN DO ~Shout(151)
Enemy()~ EXIT
END

IF ~Global("METBAL","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #72768 /* ~You there! You must be the one that Balthazar is expecting.~ */
  IF ~~ THEN REPLY #72769 /* ~That's right. Is Melissan—?~ */ GOTO 3
  IF ~~ THEN REPLY #72770 /* ~Perhaps. I have some questions.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #72771 /* ~Any questions you have you can direct to Balthazar himself. Gather any of your friends... Balthazar comes.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cutamk01")~ EXIT
END
