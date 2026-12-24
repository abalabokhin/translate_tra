// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ITHMEE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ITHMEE~

IF ~~ THEN BEGIN 0 // from:
  SAY #3008 /* ~Постарайся быть немного любезнее, Хельшара.~ */
  IF ~~ THEN EXTERN ~HELSHA~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3009 /* ~Хельшара! Папа не стал бы просить нас об этом, если бы это не было так важно! Твой «кусок камня» — это фрагмент артефакта, который не менее важен для постройки летучего корабля, чем моя статуэтка или книга заклинаний Делорны.~ */
  IF ~~ THEN EXTERN ~HELSHA~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #3010 /* ~Делорна и так медитирует, будь то с книгой или без, а я точно знаю, что отец не попросил бы меня находиться здесь без особой необходимости.~ */
  IF ~~ THEN EXTERN ~HELSHA~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #3011 /* ~Я не имею никакого отношения к конечному результату, я только охраняю компоненты.~ */
  IF ~~ THEN EXTERN ~HELSHA~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #3012 /* ~У нас вторжение! На помощь!~ */
  IF ~~ THEN DO ~CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
CreateCreature("GUARD",[0.0],S)
ActionOverride("HELSHARA",Enemy())
ActionOverride("DELORNA",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #3013 /* ~Видимо, ты совсем не знаешь дочерей Шандалара, если думаешь, что золото может склонить нас к предательству!~ */
  IF ~~ THEN EXTERN ~HELSHA~ 4
END

IF ~  Dead("Helshara")
~ THEN BEGIN 6 // from:
  SAY #3014 /* ~Нет! Чудовище, забирай эти долбаные побрякушки! Хельшара...~ */
  IF ~~ THEN DO ~GiveItem("MISC69",LastTalkedToBy)
GiveItem("MISC70",LastTalkedToBy)
GiveItem("MISC71",LastTalkedToBy)
SetGlobal("HelpAlatos","GLOBAL",1)
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #7095 /* ~Я Итмира, дочь великого мага Шандалара. Отец поручил мне продать кое-какие компоненты Великим Герцогам Врат Балдура. Они жизненно необходимы для постройки летучего корабля Халруаа. Хотя, ты, скорее всего, сможешь это сделать и за меня. Возьми мой компонент, если желаешь, он находится в столе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #9116 /* ~Ты поступаешь плохо! Ты за это поплатишься!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 9 // from:
  SAY #2820 /* ~Привет.~ */
  IF ~~ THEN DO ~ActionOverride("Helshara",SetNumTimesTalkedTo(1))
~ EXTERN ~HELSHA~ 8
END
