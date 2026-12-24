// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL2~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #3340 /* ~О, боги! Какой-то сброд разгуливает по моему дому. Пожалуйста, уходи отсюда сейчас же. Я отправляюсь по важным делам и не могу позволить, чтобы всякие проходимцы разгуливали в моем доме. Прошу, сделай так, чтобы к моменту моего возвращения тебя здесь уже не было.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6320 /* ~Как мужчина благородного происхождения, я редко снисхожу до того, чтобы следить за событиями среди простого народа. Вряд ли мне удастся сообщить тебе что-нибудь полезное. Извини, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9140 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
