// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CASSON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CASSON~

IF ~  Global("TremainMove","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #12674 /* ~*кашляет*... что?..~ */
  IF ~~ THEN EXTERN ~TREMAI~ 13
END

IF ~~ THEN BEGIN 1 // from:
  SAY #12675 /* ~Отец, я... что происходит?~ */
  IF ~~ THEN EXTERN ~TREMAI~ 14
END

IF ~~ THEN BEGIN 2 // from:
  SAY #12676 /* ~Что... но... но я не винова...~ */
  IF ~~ THEN EXTERN ~TREMAI~ 15
END

IF ~~ THEN BEGIN 3 // from:
  SAY #12677 /* ~Но я... мы... изви...~ */
  IF ~~ THEN EXTERN ~TREMAI~ 16
END

IF ~~ THEN BEGIN 4 // from:
  SAY #12678 /* ~Но... я... ой...~ */
  IF ~~ THEN DO ~SetGlobal("TremainMove","GLOBAL",3)
ActionOverride("Tremain",EscapeAreaObject("Door0618"))
EscapeAreaObject("Door0618")
~ EXIT
END
