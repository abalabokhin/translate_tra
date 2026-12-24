// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMESSEN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMESSEN~

IF ~  Global("bd_battle","global",10)
Name("bdmesse1",Myself)
~ THEN BEGIN 0 // from:
  SAY #60349 /* ~Освободители прорвали периметр! Тролли заполонили всю западную часть лагеря!~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",11)
~ EXTERN ~BDANDRUS~ 6
END

IF ~  Global("bd_battle","global",20)
Name("bdmesse2",Myself)
~ THEN BEGIN 1 // from:
  SAY #60385 /* ~На помощь! На помощь! Волшебники Сияющей Леди прорвались с севера, откуда я пришёл.~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",21)
~ EXTERN ~BDANDRUS~ 9
END

IF ~  Global("bd_battle","global",30)
Name("bdmesse3",Myself)
~ THEN BEGIN 2 // from:
  SAY #60417 /* ~Пехота освободителей прорывается с востока! Там настоящая бойня!~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",31)
~ EXTERN ~BDANDRUS~ 12
END

IF ~  Global("bd_battle_failed","bd3000",0)
Detect([ENEMY])
OR(3)
Global("bd_battle","global",12)
Global("bd_battle","global",22)
Global("bd_battle","global",32)
~ THEN BEGIN 3 // from:
  SAY #60483 /* ~Освободители оттеснили нас слишком далеко! Мы потеряли эту территорию, отступаем к кострищу!~ */
  IF ~~ THEN REPLY #60484 /* ~Встань и дерись, трус!~ */ DO ~SetGlobal("bd_battle_failed","bd3000",1)
~ GOTO 4
  IF ~~ THEN REPLY #60485 /* ~Никому не отступать. Битва ещё не окончена.~ */ DO ~SetGlobal("bd_battle_failed","bd3000",1)
~ GOTO 4
  IF ~~ THEN REPLY #60486 /* ~Отступаем! Битва окончена!~ */ DO ~SetGlobal("bd_battle_failed","bd3000",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #60487 /* ~Слишком поздно, они захватили эту территорию. Всем отступить!~ */
  IF ~~ THEN DO ~AddJournalEntry(65425,QUEST)
EscapeAreaObject("allybase")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #60488 /* ~Освободители захватили эту территорию! Всем назад, к кострищу!~ */
  IF ~~ THEN DO ~AddJournalEntry(65425,QUEST)
EscapeAreaObject("allybase")
~ EXIT
END

IF ~  AreaCheck("bd3000")
!Global("bd_battle","global",0)
~ THEN BEGIN 6 // from:
  SAY #62617 /* ~Берегись! Освободители в лагере!~ */
  IF ~~ THEN EXIT
END
