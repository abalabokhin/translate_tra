// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUS~

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62917 /* ~Каэлар приведет нас к победе! Погибшие восстанут!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62918 /* ~Мы на правильной стороне истории, <PRO_RACE>. Наши враги просто не понимают, к чему мы стремимся.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62919 /* ~У меня болят ноги. Я не привык так много маршировать, но все это будет стоить того, если я смогу спасти свою возлюбленную.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62920 /* ~Я был чистильщиком стоков. Здесь лучше.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62921 /* ~Ты уже видел Каэлар? Говорят она блистает как солнце.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62922 /* ~Божественная защита, дарованная Каэлар и её последователям, приведет нас к триумфу. Никогда не забывайте, боги с нами.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62923 /* ~Некоторые из командиров Похода имеют... проблемное прошлое. Но я доверяю правосудию Сияющей Леди. Она знает, как лучше.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62924 /* ~Мы возьмем этот форт или умрём, пытаясь это сделать! Все, кто бросает вызов нашему праведному Освободительному походу, должны быть наказаны!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62925 /* ~Я скучаю по своей семье, но я здесь делаю нужную работу. Они понимают.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62926 /* ~Выглядишь знакомо. Мы встречались?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62927 /* ~Добрый день, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62928 /* ~Мы делаем всё, что нужно Каэлар. ~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62929 /* ~Простите, я не могу сейчасговорить с вами. У меня много дел.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62930 /* ~Ты выглядишь потерянным.Если тебе нечем заняться, обратись к одному из командиров.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",300)
RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62931 /* ~Наш Освободительный поход будут помнить на сотни лет. Здесь произойдет перелом в великой войне против зла! ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,1)
~ THEN BEGIN 15 // from:
  SAY #63177 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,2)
~ THEN BEGIN 16 // from:
  SAY #63178 /* ~Я не узнаю тебя. Ты, должно быть, новенький.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,3)
~ THEN BEGIN 17 // from:
  SAY #63179 /* ~Мы встречались? Твоё лицо кажется знакомым.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,4)
~ THEN BEGIN 18 // from:
  SAY #63180 /* ~Враги Сияющей Леди будут разбиты у врат Драконьего Копья!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,5)
~ THEN BEGIN 19 // from:
  SAY #63181 /* ~Я первый раз иду в бой, но боги защитят меня. Каэлар обещала это!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,6)
~ THEN BEGIN 20 // from:
  SAY #63182 /* ~Каэлар вдохновляет меня. Я могу слушать её десять дней подряд. Даже дольше.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,7)
~ THEN BEGIN 21 // from:
  SAY #63183 /* ~Наша победа неизбежна. Наше дело правое и Сияющая Леди на нашей стороне.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,8)
~ THEN BEGIN 22 // from:
  SAY #63184 /* ~Мы встанем здесь. Замок Драконьего Копья наш!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,9)
~ THEN BEGIN 23 // from:
  SAY #63185 /* ~Эти тролли пригодятся. Эти идиоты снаружи понять не успеют, что их зашибло.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,10)
~ THEN BEGIN 24 // from:
  SAY #63186 /* ~Доброго дня.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,11)
~ THEN BEGIN 25 // from:
  SAY #63187 /* ~Слава Каэлар! Победу Сияющей Леди!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,12)
~ THEN BEGIN 26 // from:
  SAY #63188 /* ~Нет времени болтать, много дел. Иди за светом Каэлар!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,13)
~ THEN BEGIN 27 // from:
  SAY #63189 /* ~Чем я могу вам помочь?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,14)
~ THEN BEGIN 28 // from:
  SAY #63190 /* ~Атака может начаться в любой момент. Держите оружие под рукой.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(15,15)
~ THEN BEGIN 29 // from:
  SAY #63191 /* ~Офицер по морали Денелд знает, как вдохновить людей. Его речи - лучшая часть моего дня.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
Global("BD_DungeonSlug","GLOBAL",2)
Global("bd_sdd325bb_slug_freed","bd5100",0)
~ THEN BEGIN 30 // from:
  SAY #69512 /* ~Проклятый огр чуть не снёс мою долбаную голову! Я из тех, кому повезло... Пеллина разорвало попалам, а затем на четверти. Просто... всмятку.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd325bb_slug_freed","bd5100",1)
~ EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,1)
~ THEN BEGIN 31 // from:
  SAY #63204 /* ~Мне скучно.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,2)
~ THEN BEGIN 32 // from:
  SAY #63205 /* ~Надеюсь скоро пойти в патруль. По крайней мере, будет чем заняться.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,3)
~ THEN BEGIN 33 // from:
  SAY #63206 /* ~Слушай,ты выглядишь... знакомым. Мы где-то встречались?~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,4)
~ THEN BEGIN 34 // from:
  SAY #63207 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,5)
~ THEN BEGIN 35 // from:
  SAY #63208 /* ~Ненавижу быть под землей. Не знаешь, день сейчас или ночь.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,6)
~ THEN BEGIN 36 // from:
  SAY #63209 /* ~Вот это жизнь, ничего кроме отдыха и ожидания битвы.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,7)
~ THEN BEGIN 37 // from:
  SAY #63210 /* ~Я выиграл последние двенадцать игр в «Камень, пергамент,кинжал» Я непобедим!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,8)
~ THEN BEGIN 38 // from:
  SAY #63211 /* ~Я могу попытаться найти занятие позже, если захочу.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,9)
~ THEN BEGIN 39 // from:
  SAY #63212 /* ~Черпак любит покричать. Не наша вина, что здесь нечего делать.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,10)
~ THEN BEGIN 40 // from:
  SAY #63213 /* ~Благодаря рыболюдам, блокирующим проход, мы застряли здесь. Думаю, мне нужно еще вздремнуть.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(11,11)
~ THEN BEGIN 41 // from:
  SAY #63214 /* ~Раз уж у меня так много свободного времени, я написал поэму.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,1)
~ THEN BEGIN 42 // from:
  SAY #63215 /* ~Столько всего нужно СДЕЛАТЬ.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,2)
~ THEN BEGIN 43 // from:
  SAY #63216 /* ~Работа, работа и еще раз работа, это все, что мы делаем теперь.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,3)
~ THEN BEGIN 44 // from:
  SAY #63217 /* ~Прошу прощения, я сейчас очень занят.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,4)
~ THEN BEGIN 45 // from:
  SAY #63218 /* ~Без рыболюдов мы можем вернуться к работе. Полагаю, это хорошо.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,5)
~ THEN BEGIN 46 // from:
  SAY #63219 /* ~У меня спина болит. Слишком много работы.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,6)
~ THEN BEGIN 47 // from:
  SAY #63220 /* ~Вот зачем тебя понесло избавляться от сахуагинов, а?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,7)
~ THEN BEGIN 48 // from:
  SAY #63221 /* ~Черпак поручает нам работу то ту, то там. Вот повезло.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,8)
~ THEN BEGIN 49 // from:
  SAY #63222 /* ~Я подписывался сражаться, а не таскать ящики с припасами.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,9)
~ THEN BEGIN 50 // from:
  SAY #63223 /* ~Я могу что-то для тебя сделать?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,10)
~ THEN BEGIN 51 // from:
  SAY #63224 /* ~Ненавижу подземелья. Не знаешь, день сейчас или ночь.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,11)
~ THEN BEGIN 52 // from:
  SAY #63225 /* ~Я слышал, ты избавился от этих рыбопарней, даже не вспотев. Ты, наверное, думаешь, что ты особенный. И знаешь что? Так и есть. Ты особенный, друг.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,12)
~ THEN BEGIN 53 // from:
  SAY #63226 /* ~Ты выглядишь знакомым. Могу поклясться, я видел, или по крайней мере слышал, о ком-то, выглядящем точь в точь как ты...~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,13)
~ THEN BEGIN 54 // from:
  SAY #63227 /* ~С дороги, пожалуйста. Припасы идут.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd700_gf","GLOBAL",3)
AreaCheck("BD5100")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(14,14)
~ THEN BEGIN 55 // from:
  SAY #63228 /* ~По крайней мере скука пропала.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,1)
~ THEN BEGIN 56 // from:
  SAY #63335 /* ~Не уверен, что ты должен здесь быть.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,2)
~ THEN BEGIN 57 // from:
  SAY #63336 /* ~Только уполномоченный персонал может пройти дальше.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,3)
~ THEN BEGIN 58 // from:
  SAY #63337 /* ~В этих пещерах много опасных существ. Будь осторожен.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,4)
~ THEN BEGIN 59 // from:
  SAY #63338 /* ~Мы работаем во славу Каэлар Аргент!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,5)
~ THEN BEGIN 60 // from:
  SAY #63339 /* ~Дальше проход закрыт.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,6)
~ THEN BEGIN 61 // from:
  SAY #63340 /* ~Приветствую, освободитель.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,7)
~ THEN BEGIN 62 // from:
  SAY #63341 /* ~ Огры ужасно воняют. Полагаюони нужны нам только для опускания и поднятия лифта.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,8)
~ THEN BEGIN 63 // from:
  SAY #63342 /* ~Это важнейшее место. Убедитесь, что держите посторонних подальше.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,9)
~ THEN BEGIN 64 // from:
  SAY #63343 /* ~Не думаю, что могу тебе чем-то помочь.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,10)
~ THEN BEGIN 65 // from:
  SAY #63344 /* ~Пусть свет Леди осветит тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,1)
~ THEN BEGIN 66 // from:
  SAY #63345 /* ~Что это было?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,2)
~ THEN BEGIN 67 // from:
  SAY #63346 /* ~Я слышал шум наверху. Все в порядке?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,3)
~ THEN BEGIN 68 // from:
  SAY #63347 /* ~Приготовьтесь к бою - думаю нас атакуют!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,4)
~ THEN BEGIN 69 // from:
  SAY #63348 /* ~Здесь посторонние? Нам нужно защитить туннели.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,5)
~ THEN BEGIN 70 // from:
  SAY #63349 /* ~Вам разрешено здесь находиться?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,6)
~ THEN BEGIN 71 // from:
  SAY #63350 /* ~Только уполномоченный персонал может пройти дальше.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,7)
~ THEN BEGIN 72 // from:
  SAY #63351 /* ~В этих пещерах много опасных существ. Будь осторожнее.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,8)
~ THEN BEGIN 73 // from:
  SAY #63352 /* ~Слава Освободительной армии! Победа Каэлар!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,9)
~ THEN BEGIN 74 // from:
  SAY #63353 /* ~Что-то происходит сверху, но я не знаю что.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,10)
~ THEN BEGIN 75 // from:
  SAY #63354 /* ~Я буду сидеть тихо и помалкивать, пока не получу приказы.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5200")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,11)
~ THEN BEGIN 76 // from:
  SAY #63355 /* ~Я жду, пока кто-нибудь расскажет мне, что произошло наверху. Это был ужасный переполох.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,1)
~ THEN BEGIN 77 // from:
  SAY #63356 /* ~Кто-то проник в лагерь? Невероятно!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,2)
~ THEN BEGIN 78 // from:
  SAY #63357 /* ~Не видели никокого подозрительного? Я слышал, что нарушитель нарушил цепь поставок.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,3)
~ THEN BEGIN 79 // from:
  SAY #63358 /* ~Я слышал кто-то просочился на склад и саботировал наше снабжение.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,4)
~ THEN BEGIN 80 // from:
  SAY #63359 /* ~Немедленно докладывать о подозрительных людях!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,5)
~ THEN BEGIN 81 // from:
  SAY #63360 /* ~Это работа Вотердипцев, их и их лакеев. Не богу дождаться, когда мы сокрушим их.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,6)
~ THEN BEGIN 82 // from:
  SAY #63361 /* ~Мы должны ответить - уничтожить припасы Вотердипцев!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,7)
~ THEN BEGIN 83 // from:
  SAY #63362 /* ~Здесь так темно, что я собственных рук не вижу.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,8)
~ THEN BEGIN 84 // from:
  SAY #63363 /* ~Кто-нибудь слышал, сколько ущерба нанесено? Я слышал, что кто-то вломился на склад и устроил хаос.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,9)
~ THEN BEGIN 85 // from:
  SAY #63364 /* ~У меня ОТЛИЧНАЯ интуиция. Я узнаю диверсантов, как только увижу их. Ты в порядке?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,10)
~ THEN BEGIN 86 // from:
  SAY #63365 /* ~Праведники не дрогнут, независимо от провокаций.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,11)
~ THEN BEGIN 87 // from:
  SAY #63366 /* ~Каэлар приказывает, я подчиняюсь!~ */
  IF ~~ THEN EXIT
END
