// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BULLRUSH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BULLRUSH~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #23158 /* ~Я Булраш из клана Черных Грив. Никому не уйти от укусов моих стрел. Покажи своих врагов, чтобы я мог убить их и напиться их крови.~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,ALLY)
ApplySpell(Myself,CHARM_HERO)
~ EXIT
END
