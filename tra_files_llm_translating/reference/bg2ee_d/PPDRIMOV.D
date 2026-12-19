// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDRIMOV.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDRIMOV~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #44732 /* ~Do... not... fight... To fight... is... to lose... Come to me... find me...~ [IMOEN83] */
  IF ~~ THEN REPLY #44733 /* ~Imoen? Where are you? ~ */ UNSOLVED_JOURNAL #22952 /* ~The transformation and the dream

Irenicus has started to do... whatever he is doing. And I have been transported into some kind of dream. I cannot tell what is real and what is not. All I have heard is Imoen's voice, calling to me... she says that I cannot fight alone, and that I must find her.~ */ GOTO 1
  IF ~~ THEN REPLY #44734 /* ~I do not trust you! This is another trick! ~ */ JOURNAL #22952 /* ~The transformation and the dream

Irenicus has started to do... whatever he is doing. And I have been transported into some kind of dream. I cannot tell what is real and what is not. All I have heard is Imoen's voice, calling to me... she says that I cannot fight alone, and that I must find her.~ */ GOTO 2
  IF ~~ THEN REPLY #44735 /* ~I can face any danger! I will win any fight!~ */ UNSOLVED_JOURNAL #22952 /* ~The transformation and the dream

Irenicus has started to do... whatever he is doing. And I have been transported into some kind of dream. I cannot tell what is real and what is not. All I have heard is Imoen's voice, calling to me... she says that I cannot fight alone, and that I must find her.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #44737 /* ~Within... find me within... You cannot fight alone... you cannot... Find me within...~ [IMOEN84] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #44791 /* ~Little time—you cannot fight alone... To fight is to lose... Find me... within... Find me within...~ [IMOEN85] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #44792 /* ~You cannot face this alone... Find me within... find me within...~ [IMOEN86] */
  IF ~~ THEN EXIT
END
