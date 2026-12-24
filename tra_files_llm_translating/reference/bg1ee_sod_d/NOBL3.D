// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #3733 /* ~Послушай! Этот рулеточный стол сегодня неплохо раздает! Попробуй, я уверен, тебе тоже повезет.~ */
  IF ~~ THEN EXTERN ~NOBW3~ 0
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6321 /* ~Как мужчина благородного происхождения, я редко снисхожу до того, чтобы следить за событиями среди простого народа. Вряд ли мне удастся сообщить тебе что-нибудь полезное. Извини, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9139 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
