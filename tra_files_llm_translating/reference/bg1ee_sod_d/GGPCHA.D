// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GGPCHA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GGPCHA~

IF ~~ THEN BEGIN 0 // from:
  SAY #168 /* ~Тс-с-с... тебе надо отдать сокровище Бруну. Ему оно нужнее, чем тебе. А ты всегда сможешь найти еще одно подземелье. Однако, соблюдай тактичность, ведь он гордый человек.~ */
  IF ~~ THEN REPLY #169 /* ~Брун, это было у тех существ. Здесь гораздо больше, чем мне нужно, да и не унести мне столько. Сделай одолжение, забери всё, ладно?~ */ EXTERN ~FARMBR~ 10
  IF ~~ THEN REPLY #170 /* ~Брун, у меня есть всё, что нужно. По правде говоря, ты сделаешь мне одолжение, если заберешь лишнее. Мне столько не утащить.~ */ EXTERN ~FARMBR~ 10
  IF ~~ THEN REPLY #171 /* ~Эй, старик, могу одолжить тебе немного золота, пока ты снова не встанешь на ноги.~ */ EXTERN ~FARMBR~ 11
  IF ~~ THEN REPLY #172 /* ~Похоже, не повезло тебе. До встречи.~ */ EXTERN ~FARMBR~ 12
END
