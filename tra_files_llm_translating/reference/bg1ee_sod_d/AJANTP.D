// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AJANTP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AJANTP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #15442 /* ~Не сомневаюсь, что разум твой прояснился, и теперь ты хочешь продолжить нашу великую борьбу со злом! Это мудрое и верное решение.~ */
  IF ~~ THEN REPLY #15419 /* ~Ты ошибаешься. Я пока не хочу, чтобы ты возвращался ко мне на службу.~ */ GOTO 2
  IF ~~ THEN REPLY #15420 /* ~Ты прав! Мы должны продолжить наши поиски, чтобы восстановить справедливость в этих краях!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #15443 /* ~Да будет так! Вперед!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #15444 /* ~Но... но... мы же были одной командой... мы были связаны... честью! *вздыхает* Почему всегда всё так сложно?~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 3 // from:
  SAY #15579 /* ~Связаться с тобой было ниже моего достоинства. А теперь, извини, но мне нужно от всего этого очиститься.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 4 // from:
  SAY #15580 /* ~Но... но... мы же были одной командой... мы были связаны... честью! *вздыхает* Почему всегда всё так сложно?~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END
