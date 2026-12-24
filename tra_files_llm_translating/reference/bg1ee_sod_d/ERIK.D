// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ERIK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ERIK~

IF ~  Global("JonHit","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #17639 /* ~Ого, да ты отлично дерешься! Джондалар был прав, когда сказал, что тебе не нужна тренировка. Если хочешь приобрести опыт сражения в группе, обратись к Смотрителю Врат. Ты найдешь его к югу отсюда. Перед уходом тебе обязательно нужно освоить тактику боя с союзниками на твоей стороне.~ */
  IF ~~ THEN DO ~SetGlobal("JonHit","GLOBAL",2)
ChangeEnemyAlly(Myself,NEUTRAL)
ChangeEnemyAlly("Jondal",NEUTRAL)
ClearAllActions()
ActionOverride("Jondal",EscapeArea())
EscapeArea()
~ EXIT
END
