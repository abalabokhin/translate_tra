// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTBE9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTBE9~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8147 /* ~Добро пожаловать, дорогуша, а ты раньше, чем я... Прошу прощения. На самом деле, я ожидаю гостей, но уж точно не тебя. Уходи, пока они еще не пришли. Я не позволю какой-то гниде испортить мне настроение.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8148 /* ~Опять ты?! Похоже, ты испытываешь какой-то нездоровый интерес к моим личным делам. Прошу тебя побыстрее уйти и больше не возвращаться сюда, иначе мне придется принять радикальные меры.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #8149 /* ~Я больше не собираюсь терпеть твои вторжения! Вредите<SONDAUGHTER>, сейчас мы от тебя избавимся!~ */
  IF ~~ THEN DO ~CreateCreature("MERC",[339.330],S)
CreateCreature("MERC",[431.310],S)
CreateCreature("MERC",[372.348],S)
CreateCreature("MERC",[391.365],S)
CreateCreature("MERC",[427.348],S)
CreateCreature("MERC",[457.334],S)
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8150 /* ~Я ненавижу это ощущение страха, которое вселили в нас эти бандиты. Говорю тебе, однажды, я что-нибудь с ними сделаю! Мы же с тобой друзья, так почему бы тебе не предпринять что-нибудь по этому поводу?!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9048 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
