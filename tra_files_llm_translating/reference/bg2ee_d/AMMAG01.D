// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMAG01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMAG01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #66678 /* ~Cease this at once! You dare raise your hand to an emissary of the monastery?~ */
  IF ~~ THEN REPLY #66680 /* ~He was attacking an old man—I had to step in!~ */ GOTO 1
  IF ~~ THEN REPLY #66681 /* ~I fight who I want, when I want!~ */ GOTO 1
  IF ~~ THEN REPLY #66682 /* ~I'm not looking for trouble with Balthazar or the order.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #66683 /* ~Balthazar cannot be bothered with such petty matters as these, so I will let you off with a warning. In the future, do not involve yourself in the business of Balthazar or his monks!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut216a")
~ EXIT
END
