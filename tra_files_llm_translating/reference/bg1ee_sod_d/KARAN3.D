// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KARAN3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KARAN3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #9719 /* ~Тупица! Чванливое животное! Я пытался учить тебя, пытался сделать тебя мудрее, но это всё равно что молить зентийца о сострадании! Ты ничтожество, дитя, и скоро от тебя ничего не останется! Тс-с-с!~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)
~ EXIT
END
