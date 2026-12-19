// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CGUARD1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CGUARD1~

IF ~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #23163 /* ~Bow down to the Unseeing Eye... quake before his holy gaze!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #23164 /* ~We must fight against the faithless who refuse to cast off their unholy orbs and embrace the One True God!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #23178 /* ~You have your eyes, pilgrim. Cast them off and join us in divine exultation!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #23180 /* ~Be careful, pilgrim! The faithless are everywhere!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #23183 /* ~Hold! Identify yourself, pilgrim!~ */
  IF ~~ THEN REPLY #23186 /* ~I... am but a worshipper of the Unseeing Eye, on a task for Gaal.~ */ GOTO 5
  IF ~~ THEN REPLY #23187 /* ~I... am your death! I can take no more of this!~ */ GOTO 6
  IF ~Global("KnowPassword","GLOBAL",1)
~ THEN REPLY #23189 /* ~"The eye is blind"?~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #23190 /* ~Yes, Gaal has mentioned you. You would be better served to cast aside those evil orbs of yours, however. But Gaal has spoken... move along.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #23191 /* ~Brothers! Sisters! One of the faithless is among us!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #23192 /* ~Er... indeed. And the blindness is most holy. Move along, pilgrim.~ */
  IF ~~ THEN EXIT
END
