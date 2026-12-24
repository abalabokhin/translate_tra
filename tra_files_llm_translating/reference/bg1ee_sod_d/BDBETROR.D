// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBETROR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBETROR~

IF ~~ THEN BEGIN 0 // from:
  SAY #44147 /* ~Эйнер! Манеры!~ [BD44147] */
  IF ~~ THEN GOTO 1
END

IF ~  Global("bd_ogres_plot","bd5200",0)
~ THEN BEGIN 1 // from: 0.0
  SAY #38555 /* ~Приветствую, <PRO_SIRMAAM>. Что мы можем сделать для вас этим чудесным днем?~ [BD38555] */
  IF ~  Global("bd_ogres_chat","bd5200",4)
~ THEN REPLY #38556 /* ~Правильно ли я расслышал<PRO_HIMHER>, что кто-то вас бьет? Это ужасно. Непростительно.~ */ DO ~SetGlobal("bd_ogres_plot","bd5200",1)
~ EXTERN ~BDEINER~ 8
  IF ~~ THEN REPLY #38557 /* ~Приятно познакомиться, джентльмены. Как вам <DAYNIGHTALL> сегодня? Сейчас же <DAYNIGHTALL>, верно? Здесь, внизу и не различишь.~ */ DO ~SetGlobal("bd_ogres_plot","bd5200",1)
~ EXTERN ~BDEINER~ 7
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #38558 /* ~Мне нужно воспользоваться лифтом. Я здесь по неотложному делу, касающемуся похода. Взгляни, вот печать Каэлар.~ */ DO ~SetGlobal("bd_ogres_plot","bd5200",1)
~ EXTERN ~BDEINER~ 6
  IF ~  !PartyHasItem("BDMISC04")
~ THEN REPLY #38559 /* ~Я хочу, чтобы вы подняли меня.~ */ DO ~SetGlobal("bd_ogres_plot","bd5200",1)
~ EXTERN ~BDEINER~ 9
  IF ~  Global("bd_ogres_chat","bd5200",4)
OR(2)
CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #38560 /* ~Я слышал<PRO_HIMHER>, что вы счастливы быть небитыми. Это же превосходно. А я как раз буду счастлив<PRO_HIMHER> вас не бить... если вы, конечно, поднимите меня на подъемнике.~ */ DO ~SetGlobal("bd_ogres_plot","bd5200",1)
~ GOTO 4
  IF ~  Global("bd_ogres_chat","bd5200",4)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #38560 /* ~Я слышал<PRO_HIMHER>, что вы счастливы быть небитыми. Это же превосходно. А я как раз буду счастлив<PRO_HIMHER> вас не бить... если вы, конечно, поднимите меня на подъемнике.~ */ DO ~SetGlobal("bd_ogres_plot","bd5200",1)
~ GOTO 9
  IF ~  GlobalLT("bd_ogres_chat","bd5200",4)
~ THEN REPLY #38561 /* ~Вы можете повернуть это колесо и доставить меня туда, куда я пожелаю. И побыстрее.~ */ DO ~SetGlobal("bd_ogres_plot","bd5200",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #38568 /* ~Тупой Эйнер. У н<PRO_HISHER> же печать Сияющей Леди. «Не пахнешь, как освободители»... Что ты несешь?~ [BD38568] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #38569 /* ~Эйнер не очень умён. Запрыгивайте, <PRO_SIRMAAM>. Мы поднимем вас.~ [BD38569] */
  IF ~~ THEN DO ~SetGlobal("bd_ogres_plot","bd5200",5)
SetGlobal("bd_activate_pulley","bd5200",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.4 5.4
  SAY #38570 /* ~Запрыгивайте, <PRO_SIRMAAM>. Мы поднимем вас.~ [BD38570] */
  IF ~~ THEN DO ~SetGlobal("bd_ogres_plot","bd5200",5)
SetGlobal("bd_activate_pulley","bd5200",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.6 9.0
  SAY #38573 /* ~Мы никого не поднимем, пока не получим подтверждение от Белбена.~ [BD38573] */
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #38574 /* ~Я несу печать Сияющей Леди. Этого вам достаточно?~ */ DO ~SetGlobal("bd_pc_heard_of_belben","global",1)
~ GOTO 6
  IF ~~ THEN REPLY #38575 /* ~А вы всего лишь исполняете то, что прикажет Белбен?~ */ DO ~SetGlobal("bd_pc_heard_of_belben","global",1)
~ EXTERN ~BDEINER~ 15
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #38576 /* ~Белбен сказал, что я могу подняться. Он сказал, что это не проблема.~ */ DO ~SetGlobal("bd_pc_heard_of_belben","global",1)
~ GOTO 12
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #38576 /* ~Белбен сказал, что я могу подняться. Он сказал, что это не проблема.~ */ DO ~SetGlobal("bd_pc_heard_of_belben","global",1)
~ GOTO 13
  IF ~  OR(2)
CheckStatGT(Player1,16,CON)
CheckStatGT(Player1,16,STR)
~ THEN REPLY #38577 /* ~Я даю тебе разрешение.~ */ DO ~SetGlobal("bd_pc_heard_of_belben","global",1)
~ GOTO 4
  IF ~  CheckStatLT(Player1,17,CON)
CheckStatLT(Player1,17,STR)
~ THEN REPLY #38577 /* ~Я даю тебе разрешение.~ */ DO ~SetGlobal("bd_pc_heard_of_belben","global",1)
~ GOTO 17
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #38578 /* ~Ага. Запрыгивай, <PRO_SIRMAAM>. Мы доставим тебя куда пожелаешь.~ [BD38578] */
  IF ~~ THEN DO ~SetGlobal("bd_ogres_plot","bd5200",5)
SetGlobal("bd_activate_pulley","bd5200",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #38581 /* ~Белбен сказал не пить на работе.~ [BD38581] */
  IF ~~ THEN EXTERN ~BDEINER~ 11
END

IF ~~ THEN BEGIN 8 // from:
  SAY #38588 /* ~Ты втягиваешь нас в неприятности, Эйнер.~ [BD38588] */
  IF ~~ THEN EXTERN ~BDEINER~ 14
END

IF ~~ THEN BEGIN 9 // from: 1.5
  SAY #38590 /* ~Гляди в оба, <PRO_RACE>. Здесь внизу я главный.~ [BD38590] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 10 // from: 13.0
  SAY #38599 /* ~Он наверху в замке.~ [BD38599] */
  IF ~~ THEN REPLY #38600 /* ~Как же мне убедить Белбена разрешить мне подняться, если я внизу, а он наверху?~ */ GOTO 11
  IF ~~ THEN REPLY #38601 /* ~Так, похоже у нас тут дилемма, не так ли?~ */ GOTO 14
  IF ~~ THEN REPLY #38602 /* ~Ты же понимаешь, что я сейчас убью тебя, да?~ */ EXTERN ~BDEINER~ 16
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #38603 /* ~Хм. Вот это загадка. Удачи тебе с ней.~ [BD38603] */
  IF ~~ THEN DO ~PlaySound("ogrem01")
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 5.2
  SAY #38606 /* ~Да? А почему ты сразу не сказал<PRO_HIMHER>? Запрыгивай, <PRO_SIRMAAM>. Мы доставим тебя наверх.~ [BD38606] */
  IF ~~ THEN DO ~SetGlobal("bd_ogres_plot","bd5200",5)
SetGlobal("bd_activate_pulley","bd5200",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 5.3
  SAY #38607 /* ~Да? Ну, мне он ничего не говорил.~ [BD38607] */
  IF ~~ THEN REPLY #38608 /* ~Где этот ваш Белбен?~ */ GOTO 10
  IF ~~ THEN REPLY #38609 /* ~Я не хочу поранить тебя, огр. Я хочу убить тебя.~ */ EXTERN ~BDEINER~ 16
  IF ~~ THEN REPLY #61096 /* ~Крути колесо, ты, примитивная тварь. Подними меня в Драконье Копьё.~ */ EXTERN ~BDEINER~ 16
END

IF ~~ THEN BEGIN 14 // from: 10.1
  SAY #38610 /* ~Дил... — что?~ [BD38610] */
  IF ~~ THEN EXTERN ~BDEINER~ 17
END

IF ~~ THEN BEGIN 15 // from:
  SAY #38612 /* ~Хм. Вот тебе и загадка. Удачи тебе с ней.~ [BD38603] */
  IF ~~ THEN DO ~PlaySound("ogrem01")
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #38633 /* ~Хочешь попасть наверх, <PRO_RACE>? Посмотрим, как ты это сделаешь с оторванными руками и ногами!~ [BD38633] */
  IF ~~ THEN DO ~ActionOverride("bdeiner",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 5.5
  SAY #38634 /* ~Если тебя зовут Белбен, то твое разрешение к месту. Но если нет — сгинь отсюда.~ [BD38634] */
  IF ~~ THEN EXTERN ~BDEINER~ 18
END

IF ~~ THEN BEGIN 18 // from:
  SAY #37742 /* ~Белбен сказал, что не поднимать людей без его разрешения.~ [BD37742] */
  IF ~~ THEN DO ~SetGlobal("bd_pc_heard_of_belben","global",1)
~ EXTERN ~BDEINER~ 3
END

IF ~~ THEN BEGIN 19 // from:
  SAY #37748 /* ~Делай, что хочешь. Я не против.~ [BD37748] */
  IF ~~ THEN EXTERN ~BDRHONDA~ 22
END

IF ~  Global("bd_ogres_commotion","bd5200",1)
~ THEN BEGIN 20 // from:
  SAY #65477 /* ~Эй, что там за шум наверху?~ [BD65477] */
  IF ~~ THEN DO ~SetGlobal("bd_ogres_commotion","bd5200",2)
~ EXTERN ~BDEINER~ 34
END

IF ~~ THEN BEGIN 21 // from:
  SAY #65482 /* ~О, это имеет смысл. Пройти мимо.~ [BD65482] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #65483 /* ~У тебя проблемы. Ты не освободитель!~ [BD65483] */
  IF ~~ THEN EXTERN ~BDEINER~ 35
END

IF ~  Global("bd_ogres_plot","bd5200",4)
~ THEN BEGIN 23 // from:
  SAY #37751 /* ~Хм. Смотрите-ка, кто вернулся.~ [BD37751] */
  IF ~~ THEN EXTERN ~BDEINER~ 25
END

IF ~~ THEN BEGIN 24 // from:
  SAY #37756 /* ~Тогда запрыгивай побыстрее. Я не хочу объяснять Белбену, что ты делаешь.~ [BD37756] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #37757 /* ~Давай поскорее, <PRO_RACE>. Белбен скоро вернется, и я не хочу объясняться перед ним.~ [BD37757] */
  IF ~~ THEN EXTERN ~BDEINER~ 26
END

IF ~  Global("bd_ogres_plot","bd5200",1)
~ THEN BEGIN 26 // from:
  SAY #37760 /* ~Опять ты. Уходи. Из-за тебя лезут мысли Эйнера.~ [BD37760] */
  IF ~~ THEN EXTERN ~BDEINER~ 28
END

IF ~~ THEN BEGIN 27 // from:
  SAY #37765 /* ~Ага. Запрыгивай на платформу. Мы поднимем тебя туда, куда собираешься.~ [BD37765] */
  IF ~~ THEN DO ~SetGlobal("bd_ogres_plot","bd5200",5)
SetGlobal("bd_activate_pulley","bd5200",1)
SetGlobalTimer("bd_ogres_timer","bd5200",TWO_ROUNDS)
~ EXIT
END

IF ~  Global("bd_ogres_plot","bd5200",5)
GlobalTimerNotExpired("bd_ogres_timer","bd5200")
~ THEN BEGIN 28 // from:
  SAY #37766 /* ~Что, теперь ты не хочешь подниматься? Отлично.~ [BD37766] */
  IF ~~ THEN DO ~SetGlobal("bd_ogres_timer","bd5200",1)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #37767 /* ~Хочешь подняться, <PRO_RACE>? Посмотрим, как ты это сделаешь с оторванными руками и ногами!~ [BD37767] */
  IF ~~ THEN DO ~ActionOverride("bdeiner",Enemy())
Enemy()
~ EXIT
END

IF ~  Global("bd_ogres_plot","bd5200",2)
~ THEN BEGIN 30 // from:
  SAY #37760 /* ~Опять ты. Уходи. Из-за тебя лезут мысли Эйнера.~ [BD37760] */
  IF ~~ THEN EXTERN ~BDEINER~ 29
END

IF ~~ THEN BEGIN 31 // from:
  SAY #37775 /* ~Заткнись, Эйнер.~ [BD37775] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_ogres_plot","bd5200",5)
!GlobalTimerNotExpired("bd_ogres_timer","bd5200")
~ THEN BEGIN 32 // from:
  SAY #37778 /* ~Теперь готова<PRO_HIMHER>?~ [BD37778] */
  IF ~~ THEN REPLY #37779 /* ~Да.~ */ GOTO 33
  IF ~~ THEN REPLY #37780 /* ~Нет еще.~ */ EXTERN ~BDEINER~ 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #37781 /* ~Ну наконец-то. Запрыгивай.~ [BD37781] */
  IF ~~ THEN DO ~SetGlobalTimer("bd_ogres_timer","bd5200",TWO_ROUNDS)
~ EXIT
END
