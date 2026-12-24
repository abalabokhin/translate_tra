// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBARTLE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBARTLE~

IF ~  Global("bd_delenda_bartleby","BD0108",1)
Global("BD_SDD117_PLAY","BD0108",2)
~ THEN BEGIN 0 // from:
  SAY #67405 /* ~Да, да, Деленда. Я слышал тебя, вся гостиница слышала тебя. Что случилось?~ */
  IF ~~ THEN EXTERN ~BDDELEND~ 13
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67407 /* ~Ты только что ошибся, друг. Плохо.~ */
  IF ~~ THEN DO ~SetGlobal("bd_delenda_bartleby","BD0108",2)
Enemy()
~ EXIT
END

IF ~  Global("bd_delenda_bartleby","BD0108",1)
~ THEN BEGIN 2 // from:
  SAY #44651 /* ~Да, да, Деленда. Я слышу тебя - вся таверна тебя слышит. В чём дело?~ */
  IF ~~ THEN DO ~SetGlobal("bd_delenda_bartleby","BD0108",2)
~ EXTERN ~BDDELEND~ 43
END

IF ~~ THEN BEGIN 3 // from:
  SAY #44659 /* ~Немного поздновато для этого. Что ты имеешь в виду под, «расстроил» такую леди, как она? Я подумываю о том, чтобы разрезать тебя надвое.~ */
  IF ~~ THEN REPLY #44660 /* ~Не надо насилия. Я ухожу.~ */ GOTO 4
  IF ~~ THEN REPLY #44661 /* ~Думать - это всё, что ты умеешь, судя по всему. Я ухожу, хорошо?~ */ GOTO 4
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #44662 /* ~Я и не с такими справлялся. Поднимешь на меня руку и первым окажешься на полу.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #44662 /* ~Я и не с такими справлялся. Поднимешь на меня руку и первым окажешься на полу.~ */ GOTO 7
  IF ~  Kit(Player1,BARBARIAN)
~ THEN REPLY #44663 /* ~Во время драки падают все, кто встаёт у меня на пути. Ищешь смерти?~ */ GOTO 5
  IF ~  Class(Player1,FIGHTER_ALL)
!Kit(Player1,BARBARIAN)
~ THEN REPLY #44664 /* ~Ну напади на меня, рискни. Годы тренировок сделали из меня воина, которому нет равных.~ */ GOTO 5
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #44665 /* ~Я вижу забвение и черпаю в нём силы. Отойди в сторону или окажись во тьме, которой я владею.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #44666 /* ~Тогда убегай быстрее, пока я не обучил тебя хорошим манерам.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([681.588])
FaceObject("bddelend")
ActionOverride("bddelend",FaceObject("bdbartle"))
SetGlobalTimer("bd_bartleby_timer","BD0108",ONE_MINUTE)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2 3.4 3.5 3.6
  SAY #44667 /* ~Но леди ведь наняла меня телохранителем. Именно этим я и занимаюсь - пытаюсь, во всяком случае. Сказать по правде, ты в этом деле куда лучше, чем я.~ */
  IF ~~ THEN EXTERN ~BDDELEND~ 44
END

IF ~~ THEN BEGIN 6 // from:
  SAY #44669 /* ~Моя жизнь стоит больше, чем вы платите, мэм. Сражайтесь САМИ!~ */
  IF ~~ THEN DO ~SetGlobal("BD_bartlely_coward","BD0108",1)
EscapeArea()
~ EXIT
END

IF ~  Global("bd_delenda_bartleby","BD0108",2)
~ THEN BEGIN 7 // from: 3.3
  SAY #44671 /* ~Хи-хи, будет весело. Давненько я никому не надирал задниц!~ */
  IF ~~ THEN DO ~SetGlobal("bd_delenda_bartleby","BD0108",3)
Enemy()
~ EXIT
END
