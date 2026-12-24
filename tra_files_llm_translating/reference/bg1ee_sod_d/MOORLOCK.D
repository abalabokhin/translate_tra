// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MOORLOCK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MOORLOCK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #23154 /* ~Я Мурлок. Обо мне тебе надо знать только то, что мне нет равных в воинском искусстве. Укажи мне на тех монстров, которых нужно одолеть.~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,ALLY)
ApplySpell(Myself,CHARM_HERO)
~ EXIT
END
