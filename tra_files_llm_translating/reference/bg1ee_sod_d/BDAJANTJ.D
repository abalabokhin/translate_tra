// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDAJANTJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDAJANTJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #57712 /* ~Клянусь честью, эта Корлаз не избежит возмездия.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 43
  IF ~  IsValidForPartyDialogue("Kagain")
~ THEN EXTERN ~BDKAGAIJ~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57760 /* ~Успокойся, мой маленький друг. Она больше не представляет для нас угрозы.~ */
  IF ~~ THEN EXTERN ~BDMONTAJ~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57766 /* ~Там, где есть жизнь - есть и надежда, Корлаз. Воспользуйся возможностью, которую тебе дали боги, чтобы подумать и искупить свои преступления.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",25)
GlobalLT("bd_plot","global",30)
GlobalLT("bd_child_plot","bd0120",7)
Global("bd_mdd000ha_ot","bd0120",0)
Dead("bdkorlas")
~ THEN BEGIN 3 // from:
  SAY #46137 /* ~Это было не нужно, <CHARNAME>. Что тебе дало это убийство?~ */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #46138 /* ~Это кровавая работа, Аджантис Ильвастарр. Иногда мы должны делать то, что считаем... неприятным... чтобы обеспечить успех дела.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ EXTERN ~BDJAHEIJ~ 10
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #46138 /* ~Это кровавая работа, Аджантис Ильвастарр. Иногда мы должны делать то, что считаем... неприятным... чтобы обеспечить успех дела.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ GOTO 4
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #46139 /* ~Недостаточно привлечь к ответственности приспешников Саревока. Они должны быть уничтожены, стерты с лица Торила.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ EXTERN ~BDRASAAJ~ 3
  IF ~  !IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #46139 /* ~Недостаточно привлечь к ответственности приспешников Саревока. Они должны быть уничтожены, стерты с лица Торила.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ GOTO 4
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #46140 /* ~Это принесло мне удовлетворение - видеть, как последний слуга моего сводного брата был убит моей рукой.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ EXTERN ~BDRASAAJ~ 3
  IF ~  !IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #46140 /* ~Это принесло мне удовлетворение - видеть, как последний слуга моего сводного брата был убит моей рукой.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.3 3.5
  SAY #46145 /* ~Это было неправильно, <CHARNAME>. Это было просто неправильно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #57786 /* ~Осторожно! Здесь что-то не так!~ */
  IF ~~ THEN EXTERN ~BDIMOEDO~ 7
END
