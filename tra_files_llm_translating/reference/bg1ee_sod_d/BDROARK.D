// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDROARK.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDROARK~

IF ~  Global("bd_205_status","global",3)
Global("bd_205_stakeout","global",0)
~ THEN BEGIN 0 // from:
  SAY #43669 /* ~Боги! Я чувствую себя ужасно. Хотя, признаюсь, это значительное лучше по сравнению с тем, что я чувствовал минуту назад. Спасибо.~ */
  IF ~  !Global("bd_205_frair_heals_roark","global",1)
IsValidForPartyDialogue("Khalid")
~ THEN REPLY #43670 /* ~Не думай об этом. Что с тобой случилось?~ */ EXTERN ~BDKHALIJ~ 12
  IF ~  !Global("bd_205_frair_heals_roark","global",1)
!IsValidForPartyDialogue("Khalid")
~ THEN REPLY #43670 /* ~Не думай об этом. Что с тобой случилось?~ */ GOTO 1
  IF ~~ THEN REPLY #43671 /* ~Что случилось? На нас напали освободители?~ */ GOTO 1
  IF ~  !Global("bd_205_frair_heals_roark","global",1)
~ THEN REPLY #43672 /* ~Мне не нужна твоя благодарность. Возвращайся на свой пост. Защищай Бриджфорт от освободителей.~ */ GOTO 2
  IF ~~ THEN REPLY #43673 /* ~Хватит болтать. Возвращайся к работе.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #43675 /* ~Нет, нет. Один из них удачно метнул пращой, не более того.~ */
  IF ~~ THEN EXTERN ~BDBFORT4~ 6
END

IF ~~ THEN BEGIN 2 // from: 0.3 0.4
  SAY #43692 /* ~Ага. Так и сделаю.~ */
  IF ~~ THEN EXTERN ~BDBFORT4~ 10
END

IF ~  Global("bd_205_stakeout","global",5)
~ THEN BEGIN 3 // from:
  SAY #46551 /* ~Все в порядке?~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 24
END

IF ~~ THEN BEGIN 4 // from:
  SAY #46553 /* ~Опасности? Ты уверен, что все в порядке?~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 25
END

IF ~~ THEN BEGIN 5 // from:
  SAY #43787 /* ~Кто здесь? Я слышу твой голос, но не вижу тебя...~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 34
END

IF ~~ THEN BEGIN 6 // from:
  SAY #43790 /* ~Боги, женщина! Ты чуть не испугала меня до смерти! Что это значит?~ */
  IF ~~ THEN REPLY #43791 /* ~Я считаю, что госпожа Хиллкарвер в опасности.~ */ GOTO 8
  IF ~~ THEN REPLY #43792 /* ~Ничего. Ничего не значит.~ */ GOTO 9
  IF ~~ THEN REPLY #43793 /* ~Проклятие! Неужели твоя жизнь для тебя так мало значит, что ты рискуешь ею таким образом?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #43794 /* ~Рисковать ее жизнью? Что? Тебе кто-то угрожал, кузнец?~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 36
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #43795 /* ~Прости меня за то, что так говорю, но вряд ли это делает ее уникальной в этом месте.~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 35
END

IF ~~ THEN BEGIN 9 // from: 6.1
  SAY #43798 /* ~Как я уже говорил, мне нужно починить оружие.~ */
  IF ~~ THEN REPLY #43799 /* ~Возможно, это ошибка и никакого шпиона нет. Прости меня за то, что отнял<PRO_HIMHER> твое время, госпожа Хиллкарвер.~ */ EXTERN ~BDJEGG~ 37
  IF ~~ THEN REPLY #43800 /* ~Ну, это время было потрачено не зря.~ */ EXTERN ~BDJEGG~ 39
  IF ~  !Race(Player1,DWARF)
~ THEN REPLY #43801 /* ~Ты потратила драгоценное время и ресурсы, дворф. Убить бы тебя за это.~ */ EXTERN ~BDJEGG~ 38
  IF ~  Race(Player1,DWARF)
~ THEN REPLY #43802 /* ~Ты потратила драгоценное время и ресурсы. Убить бы тебя за это.~ */ EXTERN ~BDJEGG~ 38
END
