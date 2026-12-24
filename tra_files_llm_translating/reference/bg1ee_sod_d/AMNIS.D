// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AMNIS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AMNIS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 12 even though they appear after this state */
~  GlobalLT("OublekBounty1","GLOBAL",1)
RandomNum(12,1)
~ THEN BEGIN 0 // from:
  SAY #342 /* ~Капитан Брейг дружил со многими, пока не нашел этот меч. Клянусь Хелмом, он уже совсем не тот человек, каким был раньше.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26830 /* ~История капитана Брейга
Брейг, капитан стражи Нашкеля, похоже, очень сильно изменился после того, как приобрел себе новый меч.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 12 even though they appear after this state */
~  GlobalLT("OublekBounty1","GLOBAL",1)
RandomNum(12,2)
~ THEN BEGIN 1 // from:
  SAY #343 /* ~За голову капитана Брейга назначена большая награда, но я не подниму СВОЙ меч против собрата по оружию.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26831 /* ~История капитана Брейга
За голову Брейга назначена большая награда! Однако его бывшие сослуживцы как-то не стремятся ее заполучить.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 12 even though they appear after this state */
~  GlobalLT("OublekBounty1","GLOBAL",1)
RandomNum(12,3)
~ THEN BEGIN 2 // from:
  SAY #344 /* ~Целый отряд отправился на запад в поисках капитана Брейга, чтобы попытаться вразумить его. Прошла уже неделя, но никто не вернулся.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26832 /* ~История капитана Брейга
За Брейгом был отправлен большой отряд из Нашкеля еще неделю назад. Никто так и не вернулся.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 12 even though they appear after this state */
~  GlobalLT("OublekBounty1","GLOBAL",1)
RandomNum(12,4)
~ THEN BEGIN 3 // from:
  SAY #345 /* ~Извиняюсь за свое настроение. Вся стража до сих пор скорбит о потере капитана Брейга.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26833 /* ~История капитана Брейга
Перемены, произошедшие с капитаном Брейгом, поразили всех. Жители Нашкеля очень любили и уважали его до того момента, как с ним случился этот порыв неистовства.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 12 even though they appear after this state */
~  GlobalLT("OublekBounty1","GLOBAL",1)
RandomNum(12,5)
~ THEN BEGIN 4 // from:
  SAY #346 /* ~Я не поверю, что человек такого ранга, как Брейг, мог убить собственную семью. В этом замешана какая-то злая магия.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26834 /* ~История капитана Брейга
Некоторые считают, что Брейг находится под воздействием какого-то злого зачарования. Такое вполне возможно.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 12 even though they appear after this state */
~  RandomNum(12,6)
~ THEN BEGIN 5 // from:
  SAY #347 /* ~Почему ты не на ярмарке? Она совсем рядом к востоку от Нашкеля.~ */
  IF ~~ THEN JOURNAL #5815 /* ~К востоку от Нашкеля сейчас проходит карнавал. Там собирается много народу.~ */ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 12 even though they appear after this state */
~  RandomNum(12,7)
~ THEN BEGIN 6 // from:
  SAY #348 /* ~Мой меч потускнел и зазубрился, но мы не получим нового оружия, пока цены не снизятся.~ */
  IF ~~ THEN JOURNAL #26835 /* ~Неприятности в регионе
У солдат быстро изнашивается оружие, но они не могут сменить его на новое из-за нехватки железа и высоких цен.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 12 even though they appear after this state */
~  RandomNum(12,8)
~ THEN BEGIN 7 // from:
  SAY #349 /* ~У нас не хватает сил, чтобы патрулировать шахты, а тут еще эти бандиты на севере.~ */
  IF ~~ THEN JOURNAL #26836 /* ~Неприятности в регионе
Проблемы в шахтах Нашкеля остаются нерешенными, поскольку почти вся стража задействована для отражения нападений бандитов на севере.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 12 even though they appear after this state */
~  RandomNum(12,9)
~ THEN BEGIN 8 // from:
  SAY #350 /* ~Если ты охотишься за головами, награды выдает Оублек, рядом с гарнизоном.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26837 /* ~Оублек — ответственный за выдачу наград
Награды для охотников за головами выдает Оублек, рядом с гарнизоном Нашкеля.~ */ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 12 even though they appear after this state */
~  RandomNum(12,10)
~ THEN BEGIN 9 // from:
  SAY #351 /* ~Путешествуй налегке, странн<MANWOMAN>. Леса таят в себе много странного.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 12 even though they appear after this state */
~  RandomNum(12,11)
~ THEN BEGIN 10 // from:
  SAY #352 /* ~Проходи, гражданин.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 /* Triggers after states #: 12 even though they appear after this state */
~  GlobalLT("OublekBounty1","GLOBAL",1)
RandomNum(12,12)
~ THEN BEGIN 11 // from:
  SAY #353 /* ~Даже если мы найдем капитана, суд наверняка потребует его голову за преступления. Это такая потеря для всех нас!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26838 /* ~История капитана Брейга
Даже если капитана Брейга поймают живым, его всё равно казнят за совершенные им преступления.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 12 // from:
  SAY #5750 /* ~Я всего лишь стражник. Мне известны лишь слухи, что ходят по городу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #8907 /* ~Еще один шаг и получишь по ушам!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 ~  GlobalGT("OublekBounty1","GLOBAL",0)
RandomNum(12,1)
~ THEN BEGIN 14 // from:
  SAY #347 /* ~Почему ты не на ярмарке? Она совсем рядом к востоку от Нашкеля.~ */
  IF ~~ THEN JOURNAL #5815 /* ~К востоку от Нашкеля сейчас проходит карнавал. Там собирается много народу.~ */ EXIT
END

IF WEIGHT #14 ~  GlobalGT("OublekBounty1","GLOBAL",0)
RandomNum(12,2)
~ THEN BEGIN 15 // from:
  SAY #348 /* ~Мой меч потускнел и зазубрился, но мы не получим нового оружия, пока цены не снизятся.~ */
  IF ~~ THEN JOURNAL #26835 /* ~Неприятности в регионе
У солдат быстро изнашивается оружие, но они не могут сменить его на новое из-за нехватки железа и высоких цен.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #15 ~  GlobalGT("OublekBounty1","GLOBAL",0)
RandomNum(12,3)
~ THEN BEGIN 16 // from:
  SAY #349 /* ~У нас не хватает сил, чтобы патрулировать шахты, а тут еще эти бандиты на севере.~ */
  IF ~~ THEN JOURNAL #26836 /* ~Неприятности в регионе
Проблемы в шахтах Нашкеля остаются нерешенными, поскольку почти вся стража задействована для отражения нападений бандитов на севере.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #16 ~  GlobalGT("OublekBounty1","GLOBAL",0)
RandomNum(12,4)
~ THEN BEGIN 17 // from:
  SAY #350 /* ~Если ты охотишься за головами, награды выдает Оублек, рядом с гарнизоном.~ */
  IF ~~ THEN JOURNAL #26837 /* ~Оублек — ответственный за выдачу наград
Награды для охотников за головами выдает Оублек, рядом с гарнизоном Нашкеля.~ */ EXIT
END

IF WEIGHT #17 ~  GlobalGT("OublekBounty1","GLOBAL",0)
RandomNum(12,5)
~ THEN BEGIN 18 // from:
  SAY #351 /* ~Путешествуй налегке, странн<MANWOMAN>. Леса таят в себе много странного.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #18 ~  GlobalGT("OublekBounty1","GLOBAL",0)
RandomNum(12,12)
~ THEN BEGIN 19 // from:
  SAY #352 /* ~Проходи, гражданин.~ */
  IF ~~ THEN EXIT
END
