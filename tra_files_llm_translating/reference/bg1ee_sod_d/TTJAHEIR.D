// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TTJAHEIR.DLG
// source   : data/Tutorial.Bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TTJAHEIR~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #30126 /* ~Приветствую. Надеюсь, ты хорошо усваиваешь уроки, они тебе очень пригодятся, когда ты попадешь в реальный мир.~ [JAHEIRG2] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30127 /* ~Мы с Минском хотим присоединиться к тебе и рассказать об остальных навыках.~ */
  IF ~~ THEN EXTERN ~TTMINSC~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #30128 /* ~Э-э... да, Минск, я забыла про Бу. В общем, я, Минск и БУ хотим присоединиться к тебе и рассказать об остальных навыках.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXTERN ~TTMINSC~ 1
END
