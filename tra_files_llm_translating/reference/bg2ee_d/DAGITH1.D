// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DAGITH1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAGITH1~

IF ~RandomNumGT(5,0)
RandomNumLT(5,4)~ THEN BEGIN 0 // from:
  SAY #57245 /* ~Be standing back, drowling. Ship almost ready is... will not have dark hands of yours defiling it, will I.~ */
  IF ~~ THEN REPLY #57246 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #57247 /* ~What kind of ship is this?~ */ GOTO 2
  IF ~~ THEN REPLY #57248 /* ~Ready? What was wrong with it?~ */ GOTO 2
  IF ~~ THEN REPLY #57249 /* ~Fine, then, I'll be on my way.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3 2.4
  SAY #57250 /* ~Then seeing you leave, gladly am I. Be you gone, drow... having I here much to do yet.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 0.2
  SAY #57255 /* ~Speaking you if to me, polite will you be, drow! Having no need I for your vile kind!~ */
  IF ~~ THEN REPLY #57258 /* ~May I ask, then, who you might be, please?~ */ GOTO 4
  IF ~~ THEN REPLY #57259 /* ~Then may I ask you what kind of ship this is?~ */ GOTO 5
  IF ~~ THEN REPLY #57260 /* ~Could you please tell me, then, what was wrong with your ship that it should be here?~ */ GOTO 6
  IF ~~ THEN REPLY #57262 /* ~Forget it! I'm not bowing to a githyanki! I've had enough problems with your kind!~ */ GOTO 3
  IF ~~ THEN REPLY #57263 /* ~Then I'll just be on my way.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 2.3
  SAY #57264 /* ~Then feeling better will you be, the farther away getting you are! Go and return not, black-minded one!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #57269 /* ~I be of this ship the captain, drowling. Ahmaz, my name be, wanderer of the astral seas. Now be leaving, vile one, much there is to do for I.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #57270 /* ~Hmph. This ship on the astral seas does travel, between the thoughts of gods, and seldom to the Prime. But enough... begone, drowling.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #57271 /* ~Encountered we a vortex in the astral seas, and damaged we came limping to the Prime. Restored and sealed, the hull must be, before we can be leaving.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #57273 /* ~But enough of questions from you, drowling. Much to do have I, and little time. Begone.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)~ THEN BEGIN 8 // from:
  SAY #57274 /* ~Having no interest in your tongued conversation have I, drowling. Stepping away from my ship will you be, before skinning you alive am I!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)~ THEN BEGIN 9 // from:
  SAY #57276 /* ~Away with you, drowling. Disgusting me you are, and harming vibrations of my ship will you be. Away!~ */
  IF ~~ THEN EXIT
END
