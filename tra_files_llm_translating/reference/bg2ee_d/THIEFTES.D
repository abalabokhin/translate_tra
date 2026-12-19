// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : THIEFTES.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~THIEFTES~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #32157 /* ~Your rewards for this week are in. Let's check on the thieves, shall we?~ */
  IF ~~ THEN GOTO 1
  IF ~~ THEN GOTO 2
  IF ~~ THEN GOTO 3
  IF ~~ THEN GOTO 4
  IF ~~ THEN GOTO 5
  IF ~~ THEN GOTO 9
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #32163 /* ~Global 1, player gets 100 gold,~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #32164 /* ~Global 2, player gets 150 gold, ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #32165 /* ~Global 3, player gets 200 gold,~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #32166 /* ~Global 4, player gets 300 gold,~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #32167 /* ~Global 5 Captured. Pay bribe to release?~ */
  IF ~~ THEN REPLY #32160 /* ~yes~ */ GOTO 6
  IF ~~ THEN REPLY #32161 /* ~no~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #32158 /* ~Bribe is 100 gold. Set global to 0~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #32159 /* ~Thief stays in jail then. ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 1.0 2.0 3.0 4.0 6.0 7.0 9.0 10.0
  SAY #32162 /* ~Let's check next thief. Repeat. Set Bif assigned global to 0.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 0.5
  SAY #32168 /* ~Thief dead~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 0.6
  SAY #32206 /* ~Bif did not do anything. He was not assigned a task after being released from prison.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 11 // from: 8.0
  SAY #32234 /* ~That's all of them. Do you wish to make changes to this weeks duties, or leave everyone as they are?~ */
  IF ~~ THEN REPLY #32239 /* ~I'll make changes now.~ */ EXIT
  IF ~~ THEN REPLY #32240 /* ~I'll check back maybe later.~ */ EXIT
END
