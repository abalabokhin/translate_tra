// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDESTEBA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDESTEBA~

IF ~  Global("bd_mari_plot","global",0)
GlobalLT("bd_plot","global",240)
GlobalLT("bdridgefort_plot","global",9)
~ THEN BEGIN 0 // from:
  SAY #37152 /* ~Приветствую. Рад, что ты с нами.~ */
  IF ~  !Dead("bdmari")
~ THEN REPLY #37154 /* ~Надеюсь, что смогу договориться о капитуляции Бриджфорта, чтобы вы покинули это место не в цепях или по частям.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ EXTERN ~BDMARI~ 7
  IF ~  !Dead("bdmari")
~ THEN REPLY #37155 /* ~Ты охраняешь подъемный мост?~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ GOTO 1
  IF ~  Dead("bdmari")
~ THEN REPLY #37153 /* ~Крепитесь, друзья мои. Это всё скоро закончится.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ GOTO 4
  IF ~  !Dead("bdmari")
~ THEN REPLY #37153 /* ~Крепитесь, друзья мои. Это всё скоро закончится.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ EXTERN ~BDMARI~ 14
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #56098 /* ~Хотелось бы мне так думать, хотя, честно говоря, я просто составляю Мари компанию. Именно у неё есть последний ключ, который может заставить эту проклятую штуку работать.~ */
  IF ~~ THEN REPLY #56357 /* ~Это единственный ключ?~ */ EXTERN ~BDMARI~ 3
  IF ~  !Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56358 /* ~Береги ключ, Мари. Я надеюсь, он нам скоро понадобится.~ */ EXTERN ~BDMARI~ 14
  IF ~  !Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56359 /* ~Приятно знать. Оставляю тебя твоим обязанностям.~ */ EXTERN ~BDMARI~ 10
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56358 /* ~Береги ключ, Мари. Я надеюсь, он нам скоро понадобится.~ */ DO ~AddJournalEntry(58036,QUEST)
~ EXTERN ~BDMARI~ 14
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56359 /* ~Приятно знать. Оставляю тебя твоим обязанностям.~ */ DO ~AddJournalEntry(58036,QUEST)
~ EXTERN ~BDMARI~ 10
END

IF ~  GlobalGT("bd_mari_plot","global",0)
GlobalLT("bd_plot","global",240)
GlobalLT("bdridgefort_plot","global",9)
~ THEN BEGIN 2 // from:
  SAY #56264 /* ~Да? Тебе что-то нужно?~ */
  IF ~~ THEN REPLY #56265 /* ~Совсем ничего. Как дела?~ */ GOTO 4
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56266 /* ~Я хочу опустить мост.~ */ GOTO 5
  IF ~~ THEN REPLY #56267 /* ~Расскажи, как работает механизм, который поднимает и опускает мост.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #56268 /* ~Тебе стоит поговорить с Мари об этом. Она единственная, кто сможет заставить проклятую вещь заработать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 2.0
  SAY #56269 /* ~Знаешь, каково это - находиться в осаде неделями. Еда заканчивается, и ещё кто-то украл мою ветчину со склада. А так, мне грех жаловаться. Береги себя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #56270 /* ~Да? Ну, а я хочу отрастить крылья и полететь на Селуне, и если бы мне пришлось держать пари, я бы поспорил, что это произойдёт раньше, чем ты убедишь Мари опустить мост. И зная, что она единственная, кто может заставить механизм работать... ну, удачи тебе.~ */
  IF ~  !IsValidForPartyDialogue("rasaad")
~ THEN EXIT
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN EXTERN ~BDRASAAJ~ 21
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,1)
~ THEN BEGIN 6 // from:
  SAY #42534 /* ~Хуззах!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,2)
~ THEN BEGIN 7 // from:
  SAY #42535 /* ~Да здравствует спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,3)
~ THEN BEGIN 8 // from:
  SAY #42536 /* ~Спасите<PRO_SONDAUGHTER>! Спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,4)
~ THEN BEGIN 9 // from:
  SAY #42537 /* ~Спасибо тебе за всё, что ты сделал<PRO_HIMHER> для нас.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,5)
~ THEN BEGIN 10 // from:
  SAY #42538 /* ~Отныне ты — спасите<PRO_SONDAUGHTER> Бриджфорта!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,6)
~ THEN BEGIN 11 // from:
  SAY #42539 /* ~Бриджфорт всё еще стоит! Крестовый поход будет разбит!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,7)
~ THEN BEGIN 12 // from:
  SAY #42540 /* ~Смерть Каэлар и ее прихвостням!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,8)
~ THEN BEGIN 13 // from:
  SAY #42541 /* ~Это был трудный бой, хорошо сражались.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,9)
~ THEN BEGIN 14 // from:
  SAY #42542 /* ~Отличная работа с крестовым походом. Они не даром зовут тебя «спасите<PRO_SONDAUGHTER>».~ */
  IF ~~ THEN EXIT
END
