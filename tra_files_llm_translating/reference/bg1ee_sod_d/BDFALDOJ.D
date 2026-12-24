// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFALDOJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFALDOJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #45934 /* ~Ты никогда не устанешь называть себя этим бессмысленного титулом?~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 14
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57711 /* ~Ага. Крокодилы идут с цыплятами. Если мы это сделаем, давайте больше не тратить время на разговоры.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57758 /* ~Тебе предлагают подарок, Корлаз. С твоей стороны было бы мудро принять его.~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #57785 /* ~Здесь чем-то забавно пахнет... <CHARNAME>, осторожно! Это не Имоен!~ */
  IF ~~ THEN EXTERN ~BDIMOEDO~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #57797 /* ~Скажи это себе. Но в общем ходе вещей мало что действительно нужно делать. Возьми, к примеру, дуб. Он мало что делает, просто стоит и всё, но тем самым служит своей цели. Ты никогда не успокоишься, <CHARNAME>. Нет, ты всегда должен что-то делать.~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 22
END
