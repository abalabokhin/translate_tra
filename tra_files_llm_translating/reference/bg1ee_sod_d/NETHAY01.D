// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NETHAY01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NETHAY01~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #28264 /* ~Экандор? Куда ты делся? Нельзя дать ей сбежать! Убейте их, а мы всё это уладим, когда найдем его!~ [NEA17] */
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 16
  IF ~  !InParty("EDWIN")
~ THEN DO ~SetGlobal("RedWizards","AR3300",3)
ChangeEnemyAlly("NEERA",ALLY)
ActionOverride("NETHGUA1",Enemy())
ActionOverride("NETHGUA2",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #28265 /* ~Но у нас строгий приказ схватить эту магичку, и... это... в общем, я еще вернусь! Ждите здесь. Нам надо найти Экандора!~ [NEA19] */
  IF ~~ THEN DO ~SetGlobal("RedWizards","AR3300",4)
SetGlobal("SPRITE_IS_DEADNETHGUA1","GLOBAL",1)
SetGlobal("SPRITE_IS_DEADNETHGUA2","GLOBAL",1)
SetGlobal("SPRITE_IS_DEADNETHAY01","GLOBAL",1)
ChangeEnemyAlly("NEERA",NEUTRAL)
ActionOverride("NEERA",DestroyItem("minhp1"))
ActionOverride("NETHGUA1",EscapeArea())
ActionOverride("NETHGUA2",EscapeArea())
EscapeArea()
~ EXIT
END
