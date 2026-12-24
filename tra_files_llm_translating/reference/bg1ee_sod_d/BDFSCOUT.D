// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFSCOUT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFSCOUT~

IF ~  GlobalGT("bd_plot","global",154)
Global("bd_ff_scouts","bd1000",0)
~ THEN BEGIN 0 // from:
  SAY #56800 /* ~<CHARNAME>, ты цел? Мы слышали взрыв.~ */
  IF ~~ THEN REPLY #56801 /* ~Я в порядке, но нам нужно найти другой путь, чтобы пересечь Извилистую Реку.~ */ DO ~SetGlobal("bd_ff_scouts","bd1000",1)
~ GOTO 1
  IF ~~ THEN REPLY #56802 /* ~Такое лучше услышать, чем ощутить на своей шкуре... но теперь нам нужен другой путь, чтобы перейти Извилистую Реку.~ */ DO ~SetGlobal("bd_ff_scouts","bd1000",1)
~ GOTO 1
  IF ~~ THEN REPLY #56803 /* ~Ты идиот, этот взрыв слышали все в радиусе сорока километров. Они взорвали мост!~ */ DO ~SetGlobal("bd_ff_scouts","bd1000",1)
~ GOTO 1
  IF ~~ THEN REPLY #56804 /* ~Теперь мы не сможем встретиться с Каэлар. Единственный путь к Драконьему Копью уничтожен.~ */ DO ~SetGlobal("bd_ff_scouts","bd1000",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #56805 /* ~Мост взорван? Боги! По этому мосту ведь половина торгашей из Врат Балдура ходят.~ */
  IF ~~ THEN REPLY #56806 /* ~Герцогов ждут большие неприятности с беженцами из-за Каэлар. Если Прибрежный Путь останется закрытым, город потонет в хаосе.~ */ GOTO 3
  IF ~~ THEN REPLY #56807 /* ~Получается, богачи станут чуть менее богаты за это время. Моё сердце сжимается от этих мыслей.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("safana")
~ THEN REPLY #56808 /* ~Торговля вторична по отношению к выживанию.~ */ EXTERN ~BDSAFANJ~ 38
  IF ~  !IsValidForPartyDialogue("safana")
~ THEN REPLY #56808 /* ~Торговля вторична по отношению к выживанию.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1 1.3 3.1 3.3 3.5
  SAY #56809 /* ~Теперь лучший вариант для перехода через Извилистую Реку - это Мост Боарескира. Возвращайся в лагерь и поговори с капралом Дунканом. Он должен знать, куда нам лучше всего двигаться.~ */
  IF ~~ THEN DO ~AddJournalEntry(59647,QUEST)
AddJournalEntry(59873,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 22
  IF ~  IsValidForPartyDialogue("glint")
~ THEN EXTERN ~BDGLINTJ~ 0
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #60738 /* ~Ты прав, но я боюсь, здесь мы практически бессильны.~ */
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN REPLY #60739 /* ~Каэлар - источник всех бед в городе. Позволь нам отправиться в Драконье Копьё.~ */ EXTERN ~BDMINSCJ~ 46
  IF ~  !IsValidForPartyDialogue("minsc")
~ THEN REPLY #60739 /* ~Каэлар - источник всех бед в городе. Позволь нам отправиться в Драконье Копьё.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #60740 /* ~Лучшее и единственное, что мы действительно можем сделать, - это положить конец Освободительному походу Каэлар.~ */ EXTERN ~BDDYNAHJ~ 50
  IF ~  !IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #60740 /* ~Лучшее и единственное, что мы действительно можем сделать, - это положить конец Освободительному походу Каэлар.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN REPLY #60741 /* ~Это ТЫ бессилен. Для меня город не значит ничего.~ */ EXTERN ~BDRASAAJ~ 9
  IF ~  !IsValidForPartyDialogue("rasaad")
~ THEN REPLY #60741 /* ~Это ТЫ бессилен. Для меня город не значит ничего.~ */ GOTO 2
END
