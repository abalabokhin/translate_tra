// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPWANEV2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPWANEV2~

IF ~~ THEN BEGIN 0 // from:
  SAY #45112 /* ~HeeheeheeHEEheehee... He did this... HE did this! I wi—uh, *we* must find him! He is the cause! He is the one that brings the tests! *snicker*~ [PPWANE10] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #45121 /* ~I will not rest until his head is mine and mine and mine alone!~ [PPWANE11] */
  IF ~~ THEN REPLY #45122 /* ~That's the spirit. All of us can take him on. Downstairs is where we must go!~ */ GOTO 2
  IF ~~ THEN REPLY #45123 /* ~He has tortured the lot of you! Aid yourselves and help me defeat him!~ */ EXTERN ~PPTIAX2~ 4
  IF ~~ THEN REPLY #45124 /* ~Yes, yes, now would you crazies please just get downstairs?!~ */ EXTERN ~PPDRA2~ 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #45125 /* ~Follow all... follow and we fight... he will enjoy this test, I know. I will teleport us directly in front of him and we'll surprise him!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut41l")~ UNSOLVED_JOURNAL #5802 /* ~Escaping the asylum

I have set the inmates free and goaded them into turning on Irenicus. They have gone downstairs en masse, and I will have to move quickly to catch up to them. Hopefully this will be enough to defeat the wizard... but I have the feeling this is far, far from over.~ */ EXIT
END

IF ~False()~ THEN BEGIN 3 // from:
  SAY #45132 /* ~This place... destroyed the work *I* did... but now... I shall have him! Restore me I will!~ [PPWANE12] */
  IF ~~ THEN EXTERN ~PPTIAX2~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #45186 /* ~I'll take back what is mine now! I'll take it back! You perverted this place, and I'll take it back!~ */
  IF ~~ THEN EXTERN ~PPIRENI2~ 35
END
