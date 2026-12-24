// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PROST6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PROST6~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #8284 /* ~И не надо, проходя мимо, так на меня смотреть, развратн<MANWOMAN>. Мы все что-то продаем, просто я делаю это более явно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8285 /* ~Отвали, не хочу видеть твою надменную рожу поблизости.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8286 /* ~Могу лишь посоветовать тебе, быть поосторожнее со Слитом и Кристин, любовь моя. Они чокнутые.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9100 /* ~Только подойди ко мне еще раз, и я подам твои потроха на блюде!~ */
  IF ~~ THEN EXIT
END
