// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WOMAND.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WOMAND~

IF ~~ THEN BEGIN 0 // from:
  SAY #9288 /* ~Приветствую тебя, коллега-путешественн<MANWOMAN>. Мне поручено отдать этот череп самой достойной личности.~ */
  IF ~~ THEN EXTERN ~VOICE~ 24
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9289 /* ~Эта личность должна быть доблестнее, щедрее, храбрее и СКРОМНЕЕ, чем кто-либо из живущих или уже умерших. Ты подходишь под это описание?~ */
  IF ~~ THEN EXTERN ~VOICE~ 25
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9290 /* ~Воистину, ты заслуживаешь его и всего, что он принесет. Надо обладать самосознанием божества, чтобы полагать себя с одной стороны скромнее, а с другой — лучше, чем кто-либо из умерших. Это ослабляет оковы... но не для тебя!~ */
  IF ~~ THEN EXTERN ~VOICE~ 26
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9291 /* ~Божество отвергнуто! Есть ли еще надежда? Посмотрим...~ */
  IF ~~ THEN EXTERN ~VOICE~ 27
END
