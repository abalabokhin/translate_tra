// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GAZIB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GAZIB~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #18659 /* ~Привет и добро пожаловать! Тебе посчастливилось попасть на шоу Великого Газиба, и в главной роли я, сам Великий Газиб! Позволь представить тебе Удивительного Упу, единственного взрывающегося огра в мире!~ */
  IF ~~ THEN DO ~CreateCreature("OOPAH",[1282.3222],S)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
See("OGRE")
StateCheck(LastSeenBy,STATE_REALLY_DEAD)
~ THEN BEGIN 1 // from:
  SAY #18669 /* ~Забава для всей семьи! А теперь посмотрим на этого любимца публики еще раз.~ */
  IF ~~ THEN DO ~CreateCreature("OOPAH",[1282.3222],S)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
See("OGRE")
StateCheck(LastSeenBy,STATE_REALLY_DEAD)
~ THEN BEGIN 2 // from:
  SAY #18672 /* ~У тебя, <GIRLBOY>, либо садистские наклонности, либо ты просто поклонн<MANWOMAN> и неумолимо желаешь увидеть моего огра... (Нет, Упа, еще один раз, последний раз, и сможешь вернуться в палатку... Упа, опусти оружие... Упа?) А-а-а!~ */
  IF ~~ THEN DO ~CreateCreature("OOPAH2",[1282.3222],S)
EscapeArea()
~ EXIT
END
