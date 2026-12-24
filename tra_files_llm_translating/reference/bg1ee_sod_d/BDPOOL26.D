// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL26.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL26~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62940 /* ~Мы удержим форт или умрём, пытаясь это сделать.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62941 /* ~Приятно увидеть здесь любое новое лицо. Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62942 /* ~ Будьте честны, каковы, по-вашему, наши шансы? Хорошие? Ужасные? Я бы сказал середние. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62943 /* ~Вам нечего бояться, пока я на страже. Поход доберется до наших припасов только через мой труп!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62944 /* ~Беженцы напуганы Походом. Но меня больше беспокоят солдаты, с которыми они делятся опасениями. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62945 /* ~Наши припасы заканчиваются. К тому времени, как Освободительный поход захватит Бриджфорт, мы съедим всё, что они хотели у нас забрать.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62946 /* ~Этот форт не приспособлен для долгой осады, но ров успешно удерживает врага у залива.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62947 /* ~Пока никакого движения в лагере освободителей, <PRO_SIRMAAM>. Хотел бы я посмотреть, как они попробуют пересечь ров!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62948 /* ~Я рад следовать за Кхалидом. Он хороший воин.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62949 /* ~Вчера я убил освободителя, пытавшегося перелезть через стену! Вообще-то, это была белка. Но я ДУМАЛ, что это был освободитель, и они говорят, что эта мысль имеет значение.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62950 /* ~ Хорошая погода для осады. Была бы лучше, если бы торнадо прошёл прямо через лагерь освободителей.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62951 /* ~Я должен сосредоточиться на своем задании. Извините меня.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62952 /* ~Гораздо лучше, когда крепость не в огне. Проклятые маги!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62953 /* ~Многие из нас верят, что ты здесь, чтобы помочь. Я не уверен. Я прибыл из Врат Балдура не так давно, и я слышал тревожные слухи о тебе.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62954 /* ~Да? Тебе что-нибудь нужно? Ты просто вроде как... пялишься на меня.~ */
  IF ~~ THEN EXIT
END
