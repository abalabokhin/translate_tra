// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWILCH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWILCH~

IF ~~ THEN BEGIN 0 // from:
  SAY #35968 /* ~Ты слышала <PRO_HIMHER>. Иди прочь.~ */
  IF ~~ THEN EXTERN ~BDWILHEL~ 10
END

IF ~~ THEN BEGIN 1 // from:
  SAY #36006 /* ~*вздыхает* Как пожелаете, <PRO_LADYLORD>.~ */
  IF ~~ THEN EXTERN ~BDWILHEL~ 11
END

IF ~  Global("bd_skie_plot","global",1)
AreaCheck("bd3000")
~ THEN BEGIN 2 // from:
  SAY #37633 /* ~Кто идет... Постой, я узнаю тебя. Как вам это, парни? Спасите<PRO_SONDAUGHTER> проклятых Врат Балдура удостоил<PRO_HIMHER> нас своим присутствием.~ */
  IF ~~ THEN REPLY #37634 /* ~Не нужно навешивать регалии. Я ничем не отличаюсь от любого другого в этом лагере.~ */ DO ~SetGlobal("bd_taller","locals",1)
~ GOTO 7
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #37635 /* ~И это присутствие далеко не слабое. Усвойте это, друзья... Я никогда не мешкаю.~ */ DO ~SetGlobal("bd_taller","locals",1)
~ EXTERN ~BDBAELOJ~ 24
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #37635 /* ~И это присутствие далеко не слабое. Усвойте это, друзья... Я никогда не мешкаю.~ */ DO ~SetGlobal("bd_taller","locals",1)
~ GOTO 5
  IF ~  Global("bd_wilch_skie","locals",0)
IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37636 /* ~У меня очень мало времени, чтобы тратить его на таких, как вы. Мне сообщили, что здесь проходила женщина... твоего роста, с длинными темными волосами, пыхтя о незаслуженном праве и с полным отсутствием интеллекта.~ */ DO ~SetGlobal("bd_taller","locals",1)
~ EXTERN ~BDGLINTJ~ 93
  IF ~  Global("bd_wilch_skie","locals",0)
!IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37636 /* ~У меня очень мало времени, чтобы тратить его на таких, как вы. Мне сообщили, что здесь проходила женщина... твоего роста, с длинными темными волосами, пыхтя о незаслуженном праве и с полным отсутствием интеллекта.~ */ DO ~SetGlobal("bd_taller","locals",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.4 5.1 5.2 7.2 7.3 8.0 8.1
  SAY #37638 /* ~Та, которая жаловалась на свои прыщи? Да, она проходила тут. Направилась туда, в сторону Драконьего Копья.~ */
  IF ~~ THEN REPLY #37639 /* ~Благодарю тебя, друг.~ */ DO ~SetGlobal("bd_wilch_skie","locals",1)
~ GOTO 6
  IF ~  !CheckStatGT(Player1,13,STR)
~ THEN REPLY #37640 /* ~Как у тебя.~ */ DO ~SetGlobal("bd_wilch_skie","locals",1)
~ GOTO 4
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #37640 /* ~Как у тебя.~ */ DO ~SetGlobal("bd_wilch_skie","locals",1)
~ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #37641 /* ~«Как у тебя»? А ну прочь. Я не собираюсь тебе отвечать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #37643 /* ~Мешкаешь или нет, это твое дело. Мне всё равно.~ */
  IF ~~ THEN REPLY #37644 /* ~Оставлю вас с вашей важной работой. Всего хорошего.~ */ GOTO 6
  IF ~  Global("bd_wilch_skie","locals",0)
~ THEN REPLY #61087 /* ~Я ищу молодую женщину. Мне сказали, что она недавно покинула лагерь. Она была одета в ливрею Пламенного Кулака, но вела себя как дворянка.~ */ GOTO 3
  IF ~  Global("bd_wilch_skie","locals",0)
~ THEN REPLY #37645 /* ~Мне сообщили, что недавно этой дорогой проходила девушка. Темные волосы, пухлые губки, возможно, и всё остальное пухлое. Может вы видели ее?~ */ GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 3.0 3.2 5.0 7.0
  SAY #37901 /* ~Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.0
  SAY #44146 /* ~Ага, точно. Не больше, не меньше, однако, ты ходишь, там где хочешь, когда хочешь, а я застрял здесь, умирающий от жажды, наблюдая за освободителями.~ */
  IF ~~ THEN REPLY #70446 /* ~Я оставлю Вас Вашим трудам. Прощайте.~ */ GOTO 6
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,PALADIN_ALL)
Class(Player1,RANGER_ALL)
~ THEN REPLY #61088 /* ~Каждый из нас должен служить по-своему. И если у тебя проблемы с твоими обязанностями, обратись к своему командиру.~ */ GOTO 8
  IF ~  Global("bd_wilch_skie","locals",0)
~ THEN REPLY #61089 /* ~Я ищу молодую женщину. Мне сказали, что она недавно покинула лагерь. Она была одета в ливрею Пламенного Кулака, но вела себя как дворянка.~ */ GOTO 3
  IF ~  Global("bd_wilch_skie","locals",0)
~ THEN REPLY #37645 /* ~Мне сообщили, что недавно этой дорогой проходила девушка. Темные волосы, пухлые губки, возможно, и всё остальное пухлое. Может вы видели ее?~ */ GOTO 3
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #61090 /* ~Что тебе нужно, «герой»?~ */
  IF ~  Global("bd_wilch_skie","locals",0)
~ THEN REPLY #61091 /* ~Я ищу молодую женщину. Мне сказали, что она недавно покинула лагерь. Она была одета в ливрею Пламенного Кулака, но вела себя как дворянка.~ */ GOTO 3
  IF ~  Global("bd_wilch_skie","locals",0)
~ THEN REPLY #37645 /* ~Мне сообщили, что недавно этой дорогой проходила девушка. Темные волосы, пухлые губки, возможно, и всё остальное пухлое. Может вы видели ее?~ */ GOTO 3
  IF ~  !IsValidForPartyDialogue("Corwin")
~ THEN REPLY #61092 /* ~Мне ничего от тебя не нужно. Ещё одна дерзость - и ты можешь лишиться пары зубов.~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN REPLY #61092 /* ~Мне ничего от тебя не нужно. Ещё одна дерзость - и ты можешь лишиться пары зубов.~ */ EXTERN ~BDCORWIJ~ 144
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #61093 /* ~Я не стану месяц ходить в кандалах из-за тебя. Найди меня в Даггерфорде, когда всё закончится, и мы поболтаем: ты и я. А теперь ступай.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,1)
AreaCheck("bd3000")
~ THEN BEGIN 10 // from:
  SAY #44021 /* ~Это герой Врат Балдура! Пропустить друга.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,2)
AreaCheck("bd3000")
~ THEN BEGIN 11 // from:
  SAY #44022 /* ~Рад встрече, герой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,3)
AreaCheck("bd3000")
Global("bd_taller","locals",0)
~ THEN BEGIN 12 // from:
  SAY #44023 /* ~Будь осторожен, если решишь покинуть лагерь. В лесу опасно.~ */
  IF ~~ THEN DO ~SetGlobal("bd_taller","locals",1)
~ EXIT
END

IF ~  RandomNum(9,4)
AreaCheck("bd3000")
~ THEN BEGIN 13 // from:
  SAY #44024 /* ~Будьте осторожны, <PRO_SIRMAAM>. Вы же не хотите, чтобы Освободительный поход напал на вас.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,5)
AreaCheck("bd3000")
~ THEN BEGIN 14 // from:
  SAY #44025 /* ~Лучше остаться в лагере. Тут безопаснее.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,6)
AreaCheck("bd3000")
~ THEN BEGIN 15 // from:
  SAY #44026 /* ~Освободительный поход что-то задумал. Я уверен в этом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,7)
AreaCheck("bd3000")
~ THEN BEGIN 16 // from:
  SAY #44027 /* ~Рад тебя видеть.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,8)
AreaCheck("bd3000")
~ THEN BEGIN 17 // from:
  SAY #44028 /* ~Будь проклята эта Каэлар. Я то я тут себе отморожу нижние части.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,9)
AreaCheck("bd3000")
~ THEN BEGIN 18 // from:
  SAY #44029 /* ~Остерегайся Освободительного похода. Они подлые маленькие негодяи. И энтузиасты.~ */
  IF ~~ THEN EXIT
END
