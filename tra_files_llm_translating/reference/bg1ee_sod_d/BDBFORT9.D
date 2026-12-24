// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBFORT9.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBFORT9~

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62940 /* ~Мы удержим форт или умрём, пытаясь это сделать.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62941 /* ~Приятно увидеть здесь любое новое лицо. Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62942 /* ~ Будьте честны, каковы, по-вашему, наши шансы? Хорошие? Ужасные? Я бы сказал середние. ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62943 /* ~Вам нечего бояться, пока я на страже. Поход доберется до наших припасов только через мой труп!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62944 /* ~Беженцы напуганы Походом. Но меня больше беспокоят солдаты, с которыми они делятся опасениями. ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62945 /* ~Наши припасы заканчиваются. К тому времени, как Освободительный поход захватит Бриджфорт, мы съедим всё, что они хотели у нас забрать.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62946 /* ~Этот форт не приспособлен для долгой осады, но ров успешно удерживает врага у залива.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62947 /* ~Пока никакого движения в лагере освободителей, <PRO_SIRMAAM>. Хотел бы я посмотреть, как они попробуют пересечь ров!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62948 /* ~Я рад следовать за Кхалидом. Он хороший воин.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62949 /* ~Вчера я убил освободителя, пытавшегося перелезть через стену! Вообще-то, это была белка. Но я ДУМАЛ, что это был освободитель, и они говорят, что эта мысль имеет значение.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62950 /* ~ Хорошая погода для осады. Была бы лучше, если бы торнадо прошёл прямо через лагерь освободителей.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62951 /* ~Я должен сосредоточиться на своем задании. Извините меня.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62952 /* ~Гораздо лучше, когда крепость не в огне. Проклятые маги!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62953 /* ~Многие из нас верят, что ты здесь, чтобы помочь. Я не уверен. Я прибыл из Врат Балдура не так давно, и я слышал тревожные слухи о тебе.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2000")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62954 /* ~Да? Тебе что-нибудь нужно? Ты просто вроде как... пялишься на меня.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,1)
~ THEN BEGIN 15 // from:
  SAY #62970 /* ~Как здесь идут дела? Напряженность, похоже, выше чем обычно.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,2)
~ THEN BEGIN 16 // from:
  SAY #62971 /* ~Почти наступило время моей смены. Извините меня.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,3)
~ THEN BEGIN 17 // from:
  SAY #62972 /* ~Мы последняя линия обороны на случай, если освободители прорвутся через стены. Если мы их не удержим, нас всех просто вырежут.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,4)
~ THEN BEGIN 18 // from:
  SAY #62973 /* ~Освободителям лучше понадеяться не встречаться с лезвием моего клинка.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,5)
~ THEN BEGIN 19 // from:
  SAY #62974 /* ~Мой собственный брат среди осаждающих. Я пытался поговорить говорить с ним издалека, но его глаза... как у одержимого. Как он мог так отвернуться от меня? Наша мать погибла во время последней Войны Драконьего Копья, но... я отказываюсь верить, что он зашёл так далеко.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,6)
~ THEN BEGIN 20 // from:
  SAY #62975 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,7)
~ THEN BEGIN 21 // from:
  SAY #62976 /* ~Если мы не остановим освободителей здесь, неизвестно, как далеко они продвинутся. Наши припасы могут обеспечить их на недели или месяцы. ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,8)
~ THEN BEGIN 22 // from:
  SAY #62977 /* ~Я знаю, некоторые говорят, что тебе нельзя доверять, но я думаю, что ты здесь, чтобы помочь нам. Я отказываюсь верить слухам.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,9)
~ THEN BEGIN 23 // from:
  SAY #62978 /* ~Я бы рад поговорить с вами, но мои обязанности не ждут.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,10)
~ THEN BEGIN 24 // from:
  SAY #62979 /* ~Я знаю, кто ты, и предпочел бы не говорить с тобой. ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,11)
~ THEN BEGIN 25 // from:
  SAY #62980 /* ~Прошлой ночью мне приснилось, как Кхалид разговаривает со мной, но всё, что он сказал, вывернулось наизнанку. Думаешь, это предзнаменование? ~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,12)
~ THEN BEGIN 26 // from:
  SAY #62981 /* ~Снаружи вы можете видеть небо, но смерть может обрушиться сверху в любое время. Здесь же есть только тени. Не уверен, какой вариант хуже.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,13)
~ THEN BEGIN 27 // from:
  SAY #62982 /* ~Я поминаю тех, кто пал от рук освободителей.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,14)
~ THEN BEGIN 28 // from:
  SAY #62983 /* ~Присоединись к каравану, говорили они. Посмотришь Фаэрун, говорили они. Нужно было идти в моряки.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD2100")
GlobalGT("bd_plot","GLOBAL",199)
GlobalLT("bd_plot","GLOBAL",260)
RandomNum(15,15)
~ THEN BEGIN 29 // from:
  SAY #62984 /* ~Здесь начинает вонять потными спальниками.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
GlobalLT("bd_plot","global",295)
RandomNum(9,1)
~ THEN BEGIN 30 // from:
  SAY #42534 /* ~Хуззах!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
GlobalLT("bd_plot","global",295)
RandomNum(9,2)
~ THEN BEGIN 31 // from:
  SAY #42535 /* ~Да здравствует спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
GlobalLT("bd_plot","global",295)
RandomNum(9,3)
~ THEN BEGIN 32 // from:
  SAY #42536 /* ~Спасите<PRO_SONDAUGHTER>! Спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
GlobalLT("bd_plot","global",295)
RandomNum(9,4)
~ THEN BEGIN 33 // from:
  SAY #42537 /* ~Спасибо тебе за всё, что ты сделал<PRO_HIMHER> для нас.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
GlobalLT("bd_plot","global",295)
RandomNum(9,5)
~ THEN BEGIN 34 // from:
  SAY #42538 /* ~Отныне ты — спасите<PRO_SONDAUGHTER> Бриджфорта!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
GlobalLT("bd_plot","global",295)
RandomNum(9,6)
~ THEN BEGIN 35 // from:
  SAY #42539 /* ~Бриджфорт всё еще стоит! Крестовый поход будет разбит!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
GlobalLT("bd_plot","global",295)
RandomNum(9,7)
~ THEN BEGIN 36 // from:
  SAY #42540 /* ~Смерть Каэлар и ее прихвостням!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
GlobalLT("bd_plot","global",295)
RandomNum(9,8)
~ THEN BEGIN 37 // from:
  SAY #42541 /* ~Это был трудный бой, хорошо сражались.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
GlobalLT("bd_plot","global",295)
RandomNum(9,9)
~ THEN BEGIN 38 // from:
  SAY #42542 /* ~Отличная работа с крестовым походом. Они не даром зовут тебя «спасите<PRO_SONDAUGHTER>».~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,1)
~ THEN BEGIN 39 // from:
  SAY #63060 /* ~Жуткая битва. Все кончено, но боюсь, дальше будет хуже.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,2)
~ THEN BEGIN 40 // from:
  SAY #63061 /* ~Мои раны ничто по сравнению с теми, что я нанес.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,3)
~ THEN BEGIN 41 // from:
  SAY #63062 /* ~Спасибо богам за то, что они с нами! ~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,4)
~ THEN BEGIN 42 // from:
  SAY #63063 /* ~Форт в безопасности. Я знал, что мы справимся. Ну, я была почти уверен.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,5)
~ THEN BEGIN 43 // from:
  SAY #63064 /* ~Поход отступает, они оставили разное полезное оборудование.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,6)
~ THEN BEGIN 44 // from:
  SAY #63065 /* ~Ты определенно переломил ход битвы. Благодарю тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,7)
~ THEN BEGIN 45 // from:
  SAY #63066 /* ~Мой меч сломался во время боя! К счастью, у меня был запасной клинок.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,8)
~ THEN BEGIN 46 // from:
  SAY #63067 /* ~Я буду рассказывать внукам, как сражался при Бриджфорте.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,9)
~ THEN BEGIN 47 // from:
  SAY #63068 /* ~Пумаю, полезно иметь опытного искателя приключений на своей стороне.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,10)
~ THEN BEGIN 48 // from:
  SAY #63069 /* ~Я ранен, но выжил.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,11)
~ THEN BEGIN 49 // from:
  SAY #63070 /* ~Победа! Мы отстояли Бриджфорт!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,12)
~ THEN BEGIN 50 // from:
  SAY #63071 /* ~Кхалид привел нас к победе. Хотя, ты тоже помог.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,13)
~ THEN BEGIN 51 // from:
  SAY #63072 /* ~Пламеный Кулак прорвался к нам во время битвы.Это почти искупило их высокомерие.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,14)
~ THEN BEGIN 52 // from:
  SAY #63073 /* ~Все закончилось быстрее, чем я ожидал.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
!GlobalLT("bd_plot","global",295)
RandomNum(15,15)
~ THEN BEGIN 53 // from:
  SAY #63074 /* ~Нет времени на болтовню - я должен помочь раненым~ */
  IF ~~ THEN EXIT
END
