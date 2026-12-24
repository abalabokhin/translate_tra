// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUS10.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUS10~

IF ~  GlobalGT("bd_plot","global",169)
Global("bd_crusaders_leave","bd1000",0)
OR(2)
Name("bdcrus10",Myself)
Name("bdcrus14",Myself)
~ THEN BEGIN 0 // from:
  SAY #66690 /* ~Ты просто проложил реку между мной и большим количеством золота, чем я могу сосчитать! Я должен зарубить тебя там, где ты стоишь.~ */
  IF ~~ THEN REPLY #66691 /* ~Ты служишь Каэлар из-за золота?~ */ GOTO 1
  IF ~  CheckStatGT(Player1,17,STR)
~ THEN REPLY #66692 /* ~Освободительный поход заплатил тебе ЧЕТЫРЕ золотых монеты за исполнение приказов Сияющей Леди?~ */ GOTO 4
  IF ~  CheckStatLT(Player1,18,STR)
~ THEN REPLY #66692 /* ~Освободительный поход заплатил тебе ЧЕТЫРЕ золотых монеты за исполнение приказов Сияющей Леди?~ */ GOTO 5
  IF ~  Kit(Myself,BARBARIAN)
~ THEN REPLY #66693 /* ~В моих карманах столько золота, сколько тебе может понадобиться, монстр. Попробуй взять его.~ */ GOTO 2
  IF ~  CheckStatGT(Player1,17,STR)
~ THEN REPLY #66694 /* ~Попробуй, или пошёл вон. Мое терпение к освободителям подходит к концу.~ */ GOTO 2
  IF ~  CheckStatLT(Player1,18,STR)
~ THEN REPLY #66694 /* ~Попробуй, или пошёл вон. Мое терпение к освободителям подходит к концу.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #66695 /* ~Я похож на человека, который делает работу богов? Особенно богов, которым ее Сиятельство служит ... Не важно, что говорит этот Хефернаан, благосклонность Каэлар никогда не опускалась на наш уровень.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.3 0.4 1.0 4.0
  SAY #66696 /* ~Я служу Каэлар ради золота, а не славы, для золота не имеет значения, живой ты или мёртвый.~ */
  IF ~~ THEN DO ~SetGlobal("bd_crusaders_leave","bd1000",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.5
  SAY #66697 /* ~О? Мое терпение к тебе тоже подходит к концу!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #66698 /* ~Ты думаешь, что ты смешной? Подумай ещё раз. Хех, какое это имеет значение?~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #66699 /* ~У меня все еще есть мои пять пальце, наглый бедолага. Но к тому времени, как я закончу с тобой, твоя голова будет внизу!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~  GlobalGT("bd_plot","global",169)
Global("bd_crusaders_leave","bd1000",0)
~ THEN BEGIN 6 // from:
  SAY #64778 /* ~Ты слышал Сияющую Леди, <CHARNAME>. Ты знаешь, что наше дело праведное.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #64779 /* ~В наших рядах всегда найдётся ещё одно место, <CHARNAME>. Присоединяйся к нам, нам нужны такие, как ты. С тобой даже Ад нас не остановит.~ */
  IF ~~ THEN REPLY #64780 /* ~Я не могу свернуть со своего пути также, как она со своего.~ */ GOTO 8
  IF ~~ THEN REPLY #64781 /* ~Я мог бы подумать над этим, если бы Каэлар не делала попыток меня убить... или что это было.~ */ GOTO 8
  IF ~~ THEN REPLY #64782 /* ~Нет, но не бойся. Твоя Леди присоединится к тебе В СМЕРТИ очень скоро.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #64783 /* ~Твоё чувство долга дает тебе силу, как нам наша Леди. Это редкое качество в наше время.~ */
  IF ~~ THEN REPLY #64784 /* ~Служить Каэлар - безумие, а не сила. Возвращайтесь к своей прежней жизни, а не умирайте ради неё.~ */ GOTO 10
  IF ~~ THEN REPLY #64785 /* ~Я никому не служу.~ */ GOTO 10
  IF ~~ THEN REPLY #64786 /* ~Одним освободителем меньше - Каэлар слабее. Ты готов умереть? ~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.2 8.2
  SAY #64787 /* ~Во имя Каэлар, СДОХНИ!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0 8.1
  SAY #64788 /* ~Ты слышал слова Леди, но ничего не понял. Раскрой глаза, пока не стало слишком поздно.~ */
  IF ~~ THEN DO ~SetGlobal("bd_crusaders_leave","bd1000",1)
~ EXIT
END
