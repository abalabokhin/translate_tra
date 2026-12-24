// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFIST20.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFIST20~

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62733 /* ~Как думаешь, сколько мы будем стоять лагерем? Каэлар продвигается - нам стоит делать то же.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62734 /* ~Следующая задача — достичь моста Прибрежного Пути раньше освободителей.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62735 /* ~Мы разберемся здесь, пока вы разведаете дальше.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62736 /* ~Даже у моих мозолей уже есть мозоли. Хочешь увидеть их? Вот, смотри. Смотри на мои мозоли.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62737 /* ~Надеюсь, освободителям нравится вкус пылающих кулаков. Они на очереди получить их полное лицо.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62738 /* ~Столб черного дыма поднимается на северо-востоке? Интересно, что там происходит.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62739 /* ~Извиняюсь, не могу говорить, долг зовет меня вон за то дерево.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62740 /* ~Я думал выпить в Таверне Прибрежного Пути сегодня, но ее сожгли. Боги! Почему моя жизнь так сложна?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62741 /* ~Они говорят, что армия марширует желудком, но я марширую новыми ботинками, купленными мамочкой.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62742 /* ~У нас здесь много достойных людей. Жителям Вотердипа и Даггерфорда лучше ничем не уступать - я не хочу нести наших «друзей»~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62743 /* ~Я не могу дождаться встречи с этим так называемым Освободительным походом. Мы устроим им страшную порку.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62744 /* ~Приветствую. Рад видеть героя Врат Балдура на нашей стороне.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62745 /* ~Не хочу, чтобы меня видели с тобой. Без обид, но но мы все слышали слухи, а мне еще с этими людьми работать.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62746 /* ~Накройте припасы парусиной на случай дождя. Погода здесь непредсказуема.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("chapter","GLOBAL",8)
RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62747 /* ~Если Освободительный поход думает удержать торговый путь, пусть подумает еще раз.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,1)
~ THEN BEGIN 15 // from:
  SAY #62902 /* ~Освободители окопались лучше, чем мы думали. Они захватили мост Боарескира и осадили Бриджфорт.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,2)
~ THEN BEGIN 16 // from:
  SAY #62903 /* ~Когда мы начнем что-то делать?Мы должны выступить против освободителей, осаждающим Бриджфорт~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,3)
~ THEN BEGIN 17 // from:
  SAY #62904 /* ~Похоже, Бриджфорт сдерживает освободителей, но это не продлится вечно.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,4)
~ THEN BEGIN 18 // from:
  SAY #62905 /* ~Мы должны снять эту осаду. Нам нужно пересечь Мост Боарескира, если мы хотим идти на запад и соединиться с нашими союзниками.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,5)
~ THEN BEGIN 19 // from:
  SAY #62906 /* ~Крысиное рагу на ужин? ОПЯТЬ?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,6)
~ THEN BEGIN 20 // from:
  SAY #62907 /* ~Я порвал свою счастливую тетиву. Для меня все кончено. Мне конец.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,7)
~ THEN BEGIN 21 // from:
  SAY #62908 /* ~Есть ли успехи с осадой Бриджфорта? Мы готовы помочь, чем сможем.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,8)
~ THEN BEGIN 22 // from:
  SAY #62909 /* ~С вами на нашей стороне, я уверен в победе.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,9)
~ THEN BEGIN 23 // from:
  SAY #62910 /* ~Говорят, именно на мосту Боярескира Кирик поразил Повелителя Убийств. С тех пор вода ниже по течению отравлена.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,10)
~ THEN BEGIN 24 // from:
  SAY #62911 /* ~Этот лагерь освободителей заставляет меня нервничать. Что они замышляют?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,11)
~ THEN BEGIN 25 // from:
  SAY #62912 /* ~У нас одни из лучших солдат Побережья Меча. Отдайте приказ и мы снесем оборону освободителей!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,12)
~ THEN BEGIN 26 // from:
  SAY #62913 /* ~После железного кризиса я всегда ношу запасной меч, на случай если первый сломается. ~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,13)
~ THEN BEGIN 27 // from:
  SAY #62914 /* ~Я слышал, командир освободителей под Бриджфортом практически легенда за его свершения в последней войне Драконьего Копья.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,14)
~ THEN BEGIN 28 // from:
  SAY #62915 /* ~Приятного вам дня, и будь проклят Освободительный поход!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",250)
RandomNum(15,15)
~ THEN BEGIN 29 // from:
  SAY #62916 /* ~У меня есть чем заняться и без болтовни с тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,1)
~ THEN BEGIN 30 // from:
  SAY #42543 /* ~Следующая остановка — Драконье Копье.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,2)
~ THEN BEGIN 31 // from:
  SAY #42544 /* ~Мы заставили Каэлар пуститься в бега.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,3)
~ THEN BEGIN 32 // from:
  SAY #42545 /* ~Сияющая Леди теперь светит менее ярко.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,4)
~ THEN BEGIN 33 // from:
  SAY #42546 /* ~Освобождение Бриджфорта — отменная работа. Готов<PRO_HIMHER> ли ты к Драконьему Копью?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,5)
~ THEN BEGIN 34 // from:
  SAY #42547 /* ~Без сна до Драконьего Копья! Да!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,6)
~ THEN BEGIN 35 // from:
  SAY #42548 /* ~Выпьешь чего-нибудь, спасите<PRO_SONDAUGHTER>? Ты это заслужил<PRO_HIMHER>.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,7)
~ THEN BEGIN 36 // from:
  SAY #42549 /* ~Победа за Пламенным Кулаком! Смерть крестовому походу!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,8)
~ THEN BEGIN 37 // from:
  SAY #42550 /* ~Каэлар попробовала кулак Пламенного Кулака. Не в последний раз.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,9)
~ THEN BEGIN 38 // from:
  SAY #42551 /* ~Каэлар будет проклинать тот день, когда пересекла Врата Балдура.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,1)
~ THEN BEGIN 39 // from:
  SAY #62735 /* ~Мы разберемся здесь, пока вы разведаете дальше.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,2)
~ THEN BEGIN 40 // from:
  SAY #62739 /* ~Извиняюсь, не могу говорить, долг зовет меня вон за то дерево.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,3)
~ THEN BEGIN 41 // from:
  SAY #62745 /* ~Не хочу, чтобы меня видели с тобой. Без обид, но но мы все слышали слухи, а мне еще с этими людьми работать.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,4)
~ THEN BEGIN 42 // from:
  SAY #63141 /* ~Не хочу, чтобы меня видели говорящим с тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,5)
~ THEN BEGIN 43 // from:
  SAY #63140 /* ~Не можешь дождаться, чтобы выйти туда и начать убивать людей, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,6)
~ THEN BEGIN 44 // from:
  SAY #63146 /* ~По моему, ты вызываешь больше проблем, чем решаешь.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,7)
~ THEN BEGIN 45 // from:
  SAY #63142 /* ~Я, хм... Я должен идти.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,8)
~ THEN BEGIN 46 // from:
  SAY #68875 /* ~Я видел, что случилось на мосту. Страшное предзнаменование.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,9)
~ THEN BEGIN 47 // from:
  SAY #68876 /* ~Ты действительно дитя убийцы, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
!GlobalLT("bd_plot","GLOBAL",295)
RandomNum(10,10)
~ THEN BEGIN 48 // from:
  SAY #68877 /* ~Держись от меня подальше! Твоей порченной крови здесь не место!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
!Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,1)
~ THEN BEGIN 49 // from:
  SAY #62907 /* ~Я порвал свою счастливую тетиву. Для меня все кончено. Мне конец.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
!Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,2)
~ THEN BEGIN 50 // from:
  SAY #62910 /* ~Говорят, именно на мосту Боярескира Кирик поразил Повелителя Убийств. С тех пор вода ниже по течению отравлена.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
!Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,3)
~ THEN BEGIN 51 // from:
  SAY #62913 /* ~После железного кризиса я всегда ношу запасной меч, на случай если первый сломается. ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
!Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,4)
~ THEN BEGIN 52 // from:
  SAY #62915 /* ~Приятного вам дня, и будь проклят Освободительный поход!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
!Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,5)
~ THEN BEGIN 53 // from:
  SAY #62916 /* ~У меня есть чем заняться и без болтовни с тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
!Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,6)
~ THEN BEGIN 54 // from:
  SAY #68878 /* ~Я не могу поверить, что мы просто позволили им взять форт.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
!Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,7)
~ THEN BEGIN 55 // from:
  SAY #68879 /* ~Надеюсь, что сегодня мы поступили правильно. Я надеюсь, что ТЫ поступил правильно, то есть.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
!Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,8)
~ THEN BEGIN 56 // from:
  SAY #68880 /* ~Я выполняю приказы, но я бы предпочёл большую битву!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
GlobalLT("bd_plot","GLOBAL",295)
!Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,9)
~ THEN BEGIN 57 // from:
  SAY #68881 /* ~По крайней мере, мы все ещё живы.~ */
  IF ~~ THEN EXIT
END
