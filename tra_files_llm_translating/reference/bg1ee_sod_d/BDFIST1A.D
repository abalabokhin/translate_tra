// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFIST1A.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFIST1A~

IF ~  Dead("BDKORLAS")
AreaCheck("BD0116")
~ THEN BEGIN 0 // from:
  SAY #45648 /* ~Теперь я понимаю почему вас все зовут «героем». Мы в долгу перед вами, <PRO_SIRMAAM>.~ */
  IF ~~ THEN REPLY #45649 /* ~Ничего особенного. Но скажи мне, кто это был?~ */ DO ~SetGlobal("BD_DOPP_GUARDS","BD0116",1)
~ GOTO 1
  IF ~~ THEN REPLY #45650 /* ~Во имя Девяти Адов, что здесь произошло?~ */ DO ~SetGlobal("BD_DOPP_GUARDS","BD0116",1)
~ GOTO 2
  IF ~~ THEN REPLY #45651 /* ~У неё были помощники? Или она освободилась сама?~ */ DO ~SetGlobal("BD_DOPP_GUARDS","BD0116",1)
SetGlobal("BD_REVEALED_DOPP","BD0116",1)
~ GOTO 8
  IF ~~ THEN REPLY #45653 /* ~Проследи, чтобы ты не забыл.~ */ DO ~SetGlobal("BD_DOPP_GUARDS","BD0116",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #45654 /* ~Корлаз - лейтенант Саревока захвачена после его смерти и Железный Трон пал. Я думаю вы приложили руку к этому - возможно я ошибаюсь?~ */
  IF ~~ THEN GOTO 2
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 29
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.3 1.0 8.0
  SAY #45655 /* ~Мы считали, что она заперта надёжно. Она была в оковах, её камера укреплена, но каким-то образом она нашла магическую силу, необходимую для побега.~ */
  IF ~~ THEN REPLY #45656 /* ~Отчаяние - мощный мотиватор.~ */ GOTO 6
  IF ~~ THEN REPLY #45657 /* ~Лучше иди и передай своему командиру, что здесь произошло.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #45658 /* ~Прими мою благодарность. Я бы не догадался о том, что она сбежала, если бы ты мне не рассказал так много.~ */ EXTERN ~BDMINSCJ~ 24
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #45658 /* ~Прими мою благодарность. Я бы не догадался о том, что она сбежала, если бы ты мне не рассказал так много.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1 4.0
  SAY #45659 /* ~Полагаю, придётся. Дьявол! Капитан Эмеси не будет довольна, узнав об этом...~ */
  IF ~~ THEN DO ~ActionOverride("bdfist1a",EscapeAreaObject("TranBD0102"))
ActionOverride("bdfist1c",EscapeAreaObject("TranBD0102"))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.3
  SAY #45660 /* ~Это не повод для оскорблений.~ */
  IF ~~ THEN REPLY #45661 /* ~Прости меня, друг. Это было трудное время. Иди и расскажи своему командиру, что здесь произошло.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #45662 /* ~Ты уверен? Я только что спас тебя от заключенного, который сбежал под твоим присмотром. Думаю, есть повод для оскорблений.~ */ EXTERN ~BDDYNAHJ~ 30
  IF ~  !IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #45662 /* ~Ты уверен? Я только что спас тебя от заключенного, который сбежал под твоим присмотром. Думаю, есть повод для оскорблений.~ */ GOTO 7
  IF ~~ THEN REPLY #45663 /* ~Твоё мнение по этому вопросу мало для меня значит. Уйди.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.3
  SAY #45664 /* ~Как пожелаете. Давай, Ройо. Иди и скажи капитану Эмеси, что здесь произошло.~ */
  IF ~~ THEN DO ~ActionOverride("bdfist1a",EscapeAreaObject("TranBD0102"))
ActionOverride("bdfist1c",EscapeAreaObject("TranBD0102"))
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0
  SAY #45665 /* ~Вы правы. Думаю, нам лучше рассказать капитану Эмеси, что здесь произошло. Она не будет довольна.~ */
  IF ~~ THEN DO ~ActionOverride("bdfist1a",EscapeAreaObject("TranBD0102"))
ActionOverride("bdfist1c",EscapeAreaObject("TranBD0102"))
~ EXIT
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 23
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #45666 /* ~Думаю, нам стоит рассказать капитану Эмеси, что здесь произошло. Дьявол! Она не будет довольна этим.~ */
  IF ~~ THEN DO ~ActionOverride("bdfist1a",EscapeAreaObject("TranBD0102"))
ActionOverride("bdfist1c",EscapeAreaObject("TranBD0102"))
~ EXIT
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 23
END

IF ~~ THEN BEGIN 8 // from: 0.2
  SAY #45667 /* ~Она была одна, насколько я знаю. Доппельгангер - единственный заключенный здесь. Его камера по-прежнему закрыта, и он не имел возможности общаться с Корлаз.~ */
  IF ~~ THEN GOTO 2
END
