// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MOURNER7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MOURNER7~

IF ~NumTimesTalkedTo(0)
Global("TalkedToArenthis","GLOBAL",0)
!Dead("arenthis")
!StateCheck("arenthis",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #26672 /* ~...*sniff*~ */
  IF ~~ THEN EXTERN ~ARENTHIS~ 0
END

IF ~True()~ THEN BEGIN 1 // from:
  SAY #26724 /* ~*sniff*... go 'way!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #26738 /* ~Risa. My name is Risa.~ */
  IF ~~ THEN EXTERN ~ARENTHIS~ 15
END

IF ~~ THEN BEGIN 3 // from:
  SAY #26741 /* ~Are you a knight? Your armor's awfully shiny.~ */
  IF ~~ THEN EXTERN ~KAMIR~ 19
END

IF ~~ THEN BEGIN 4 // from:
  SAY #26743 /* ~N-no...~ */
  IF ~~ THEN EXTERN ~KAMIR~ 20
END

IF ~~ THEN BEGIN 5 // from:
  SAY #26745 /* ~Don't you have any children?~ */
  IF ~~ THEN EXTERN ~KAMIR~ 21
END

IF ~~ THEN BEGIN 6 // from:
  SAY #26747 /* ~Oh... you must be very sad...~ */
  IF ~~ THEN EXTERN ~KAMIR~ 22
END

IF ~~ THEN BEGIN 7 // from:
  SAY #26749 /* ~O-okay... where do you live?~ */
  IF ~~ THEN EXTERN ~KAMIR~ 23
END
