// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDNUBER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDNUBER~

IF ~  Global("bd_nuber","BD7300",0)
~ THEN BEGIN 0 // from:
  SAY #70089 /* ~Хей. Я Нубер. Я ищу освободителей.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",1)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",1)
~ THEN BEGIN 1 // from:
  SAY #70090 /* ~Вы видели освободителей?~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",2)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",2)
~ THEN BEGIN 2 // from:
  SAY #70091 /* ~Женщина по имени Каэлар ведёт его. Освободительный поход. Вот что все говорят.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",3)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",3)
~ THEN BEGIN 3 // from:
  SAY #70092 /* ~Бьюсь об заклад, ты уже убил парочку монстров.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",4)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",4)
~ THEN BEGIN 4 // from:
  SAY #70093 /* ~Фу, что здесь так воняет.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",5)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",5)
~ THEN BEGIN 5 // from:
  SAY #70094 /* ~Получил пайки?~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",6)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",6)
~ THEN BEGIN 6 // from:
  SAY #70095 /* ~Однажды я видел лошадь. С седоком. Но никто мне не верит.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",7)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",7)
~ THEN BEGIN 7 // from:
  SAY #70096 /* ~Уух, я потерял ботинок. Освободители дадут мне новый, как думаешь?~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",8)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",8)
~ THEN BEGIN 8 // from:
  SAY #70097 /* ~Шесть палок и галка. Этот ботинок моего размера.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",9)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",9)
~ THEN BEGIN 9 // from:
  SAY #70098 /* ~Видите где-нибудь ботинок?~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",10)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",10)
~ THEN BEGIN 10 // from:
  SAY #70099 /* ~Что теперь?~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",11)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",11)
~ THEN BEGIN 11 // from:
  SAY #70100 /* ~Забавная штука, ботинки.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",12)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",12)
~ THEN BEGIN 12 // from:
  SAY #70101 /* ~Что теперь?~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",13)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",13)
~ THEN BEGIN 13 // from:
  SAY #70102 /* ~Что теп... О! Я вижу его! Нет, это сандалия.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",14)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",14)
~ THEN BEGIN 14 // from:
  SAY #70103 /* ~Что теперь?~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",15)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",15)
~ THEN BEGIN 15 // from:
  SAY #70104 /* ~Я уже готов разочароваться в том ботинке.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",16)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",16)
~ THEN BEGIN 16 // from:
  SAY #70105 /* ~Спасибо что помог мне искать.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",17)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",17)
~ THEN BEGIN 17 // from:
  SAY #70106 /* ~Занят позже?~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",18)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",18)
~ THEN BEGIN 18 // from:
  SAY #70107 /* ~Ты кажешься занятым человеком.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",19)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",19)
~ THEN BEGIN 19 // from:
  SAY #70108 /* ~У занятых людей всегда есть что бы ещё поделать.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",20)
~ EXIT
END

IF ~  Global("bd_nuber","BD7300",20)
~ THEN BEGIN 20 // from:
  SAY #70109 /* ~О! Я оставил ботинок дома. Но по пути я все равно нашёл получше.~ */
  IF ~~ THEN DO ~SetGlobal("bd_nuber","BD7300",21)
AddexperienceParty(1000)
EscapeArea()
~ EXIT
  IF ~  Name("bdnuber1",Myself)
~ THEN DO ~SetGlobal("bd_nuber","BD7300",21)
AddexperienceParty(500)
EscapeArea()
~ EXIT
END
