// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NESTOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NESTOR~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18337 /* ~Ни с места! Ты ведь <CHARNAME>, не так ли?~ */
  IF ~~ THEN REPLY #18339 /* ~Да, это так, сэр. Чем могу помочь?~ */ GOTO 1
  IF ~~ THEN REPLY #18341 /* ~Никогда не доводилось слышать этого имени. Зачем ты разыскиваешь эту личность?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18343 /* ~Сдавайся и не затягивай это на дольше, чем необходимо. Твои злодеяния привели к тому, что за твою голову назначено щедрое вознаграждение, и я здесь, чтобы получить его для блага этих лесов.~ */
  IF ~~ THEN DO ~CreateCreature("CAVENE",[4361.1455],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18349 /* ~Это убийца без жалости, каких свет не видывал. За голову убийцы назначена награда, и по слухам, это подходящее место для поисков. Я посоветовал бы тебе остерегаться всех, кто подходит под схожее описание...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #18352 /* ~Стой! Мои медведи учуяли в тебе зло, которое не смог заметить я... Твой извилистый путь окончится здесь, <CHARNAME>!~ */
  IF ~~ THEN DO ~CreateCreature("CAVENE",[4361.1455],S)
Enemy()
~ EXIT
END
