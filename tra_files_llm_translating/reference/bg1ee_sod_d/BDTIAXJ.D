// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTIAXJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTIAXJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #57751 /* ~Тиакс - это Тиакс, который ищет свою судьбу, чтобы стать хозяином всего!~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 11
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN EXTERN ~BDVICONJ~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #59600 /* ~Ты думаешь, чтобы можешь приказывать Тиаксу? Тиаксу, избраннику Цирика, хвала его имени? Нет, нет, это Тиакс приказывает ТЕБЕ. Оставайся здесь, грязное существо, и никогда не высовывайся на поверхность, иначе на тебя обрушится гнев Тиакса. И это тебе не понравится, будь уверен!~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 32
END
