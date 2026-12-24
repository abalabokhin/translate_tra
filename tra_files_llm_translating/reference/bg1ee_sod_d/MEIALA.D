// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MEIALA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MEIALA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #23153 /* ~Приветствую тебя, человекоподобное. Я сирена Мейала, воительница и чародейка. Мне нет равных среди моего народа, и я уничтожу любого врага, который попадется нам на пути.~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,ALLY)
ApplySpell(Myself,CHARM_HERO)
~ EXIT
END
