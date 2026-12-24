// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGLINTJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGLINTJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #56810 /* ~Это удобно. Для меня, я имею в виду. Просто мой дядя Хоуч живёт около Боарескира, и это даёт мне замечательную возможность навестить его.~ [BD56810] */
  IF ~~ THEN DO ~AddJournalEntry(59647,QUEST)
AddJournalEntry(59873,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 22
END

IF ~~ THEN BEGIN 1 // from:
  SAY #35747 /* ~Держу пари.~ [BD35747] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 38
END

IF ~~ THEN BEGIN 2 // from:
  SAY #35922 /* ~В любом случае, мосту уже ничем не поможешь.~ [BD35922] */
  IF ~~ THEN EXTERN ~BDCORWIN~ 18
END

IF ~~ THEN BEGIN 3 // from:
  SAY #42527 /* ~Я уверен, что эта из плохих. Но плохие идеи — мои любимые...~ [BD42527] */
  IF ~~ THEN EXTERN ~BDDORN~ 22
END

IF ~~ THEN BEGIN 4 // from:
  SAY #43460 /* ~Пока я попробую заполучить этот свиток и остаться в живых. Необязательно в таком порядке.~ [BD43460] */
  IF ~~ THEN EXTERN ~BDBF2~ 4
END

IF ~~ THEN BEGIN 5 // from: 6.0
  SAY #49504 /* ~Моё сердце сжимается, когда что-то живое страдает, но я всего лишь гном, и этот форт находится в осаде. Ты, на самом деле, хочешь, чтобы я исцелил пару кляч и рискнуть людьми, если Освободительный поход двинется на форт?~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #49506 /* ~По крайней мере, я так думаю. Но ты же не думаешь в самом деле, что я собираюсь помогать этим животным в таких условиях.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 7 // from:
  SAY #50547 /* ~Нет ничего плохого в том, что мечешься. Некоторые мои лучшие друзья мечутся. Проклятие, я известен тем, что тоже иногда мечусь.~ [BD50547] */
  IF ~~ THEN EXTERN ~BDKAVA~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #49659 /* ~Дядя Хоач? Это ты?~ [BD49659] */
  IF ~~ THEN EXTERN ~BDHOACH~ 1
END

IF ~~ THEN BEGIN 9 // from:
  SAY #49664 /* ~Ах, где была моя голова? <CHARNAME>, это мой дядя - Хоач Рендимонк. Дядя, это - <CHARNAME>, герой Врат Балдура.~ [BD49664] */
  IF ~~ THEN EXTERN ~BDHOACH~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #49665 /* ~Дьявол побери, где была моя голова? <CHARNAME>, это мой дядя, Хоач Рендимонк.~ [BD49665] */
  IF ~~ THEN GOTO 11
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 27
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #49670 /* ~Дядя, это герой Врат Балдура - <CHARNAME>.~ [BD49670] */
  IF ~~ THEN EXTERN ~BDHOACH~ 2
END

IF ~~ THEN BEGIN 12 // from:
  SAY #49679 /* ~Он один из величайших сапожников этой части Вотердипа. Как поживаешь, дядя? Мама беспокоится о тебе.~ [BD49679] */
  IF ~~ THEN EXTERN ~BDHOACH~ 4
END

IF ~~ THEN BEGIN 13 // from:
  SAY #49681 /* ~Как поживаешь, дядя? Мама очень сильно беспокоилась за тебя.~ [BD49681] */
  IF ~~ THEN EXTERN ~BDHOACH~ 4
END

IF ~~ THEN BEGIN 14 // from:
  SAY #49682 /* ~Так и сделаю, дядя Хоач. И я скоро вернусь и снова поговорю с тобой при первой возможности.~ [BD49682] */
  IF ~~ THEN DO ~AddJournalEntry(52030,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #49683 /* ~Я быстро. Как поживаешь, дядя? Мама давно о тебе ничего не слышала. Она беспокоится.~ [BD49683] */
  IF ~~ THEN EXTERN ~BDHOACH~ 4
END

IF ~~ THEN BEGIN 16 // from: 17.2
  SAY #49684 /* ~Я скоро вернусь и снова поговорю с тобой, хорошо?~ [BD49684] */
  IF ~~ THEN EXTERN ~BDHOACH~ 5
END

IF ~~ THEN BEGIN 17 // from:
  SAY #49686 /* ~Он один из величайших сапожников этой части Вотердипа.~ [BD49686] */
  IF ~~ THEN REPLY #49687 /* ~И чем один из величайших сапожников этой части Вотердипа занимается в осаждёном Бриджфорте?~ */ EXTERN ~BDHOACH~ 6
  IF ~  PartyHasItem("BDBOOT04")
~ THEN REPLY #49688 /* ~Серьёзно? Скажи мне, Хоач, ты что-нибудь можешь сделать с этими ботинками?~ */ EXTERN ~BDHOACH~ 7
  IF ~~ THEN REPLY #49689 /* ~Захватывюаще. Действительно. Но нам нужно идти.~ */ GOTO 16
END

IF ~~ THEN BEGIN 18 // from:
  SAY #49755 /* ~Мама очень сильно беспокоиться о тебе, Хоач. Когда с этим будет покончено, тебе стоит отправить весть во Врата Балдура, что с тобой всё в порядке.~ [BD49755] */
  IF ~~ THEN EXTERN ~BDHOACH~ 45
END

IF ~~ THEN BEGIN 19 // from:
  SAY #49765 /* ~Ты тоже береги себя, дядя Хоач. Не вынуждай меня сообщать плохие новости маме. Ты же знаешь, как она принимает подобные вещи.~ [BD49765] */
  IF ~~ THEN EXTERN ~BDHOACH~ 51
END

IF ~~ THEN BEGIN 20 // from:
  SAY #49767 /* ~Знаешь, я хорошо справлялся со всем этим. Я вообще-то внёс приличную сумму в строительство святилища Баравар.~ [BD49767] */
  IF ~~ THEN EXTERN ~BDHOACH~ 52
END

IF ~~ THEN BEGIN 21 // from:
  SAY #49783 /* ~Нет необходимости в оскорблениях, <CHARNAME>.~ [BD49783] */
  IF ~~ THEN EXTERN ~BDHOACH~ 34
END

IF ~~ THEN BEGIN 22 // from:
  SAY #49789 /* ~Ты тоже береги себя, дядя Хоач. Я не хочу сообщать маме, что с тобой что-то случилось.~ [BD49789] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215","GLOBAL",10)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #49798 /* ~У вас проблемы с гномом в ополчении Даггерфорда? Его зовут Притчард, не так ли? ~ [BD49798] */
  IF ~~ THEN EXTERN ~BDDAGF21~ 3
END

IF ~~ THEN BEGIN 24 // from:
  SAY #49804 /* ~ГарднерсонСОН. Длинная история.~ [BD49804] */
  IF ~~ THEN EXTERN ~BDDAGF21~ 4
END

IF ~~ THEN BEGIN 25 // from:
  SAY #49809 /* ~Возможно, ты прав по этому поводу, но прежде чем мы уйдём, я хотел бы спросить у добрых господ: где мы можем найти этого Гарднерсонсон?~ [BD49809] */
  IF ~~ THEN EXTERN ~BDDAGF22~ 4
END

IF ~~ THEN BEGIN 26 // from:
  SAY #60196 /* ~О чём ты, <CHARNAME>? Мы не можем хладнокровно убить Гарднерсонсона. Нам нужно хоть НЕМНОГО разогнать кровь. Мы поговорим с этим гномом и выясним, как обстоят дела. Великодушные каратели, скажите, где нам найти этого Гарднерсонсона?~ [BD60196] */
  IF ~~ THEN EXTERN ~BDDAGF22~ 4
END

IF ~~ THEN BEGIN 27 // from:
  SAY #60197 /* ~Кузен Причард! Я ЗНАЛ, что он где-то здесь. Судя по всему, он снова пытается завести друзей. Где я могу найти его?~ [BD60197] */
  IF ~~ THEN EXTERN ~BDDAGF22~ 4
END

IF ~~ THEN BEGIN 28 // from:
  SAY #49843 /* ~Притчард! Кузен, это я - Глинт.~ [BD49843] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 2
END

IF ~~ THEN BEGIN 29 // from:
  SAY #49868 /* ~Я очень сожалею обо всём этом, Притчард. Произошло, ну, недоразумение, вот и всё. Ситуация вышла из-под контроля. Прискорбно, но такое случается. Ты всё ещё можешь возродить этих мужчин, если будешь действовать быстро.~ [BD49868] */
  IF ~~ THEN DO ~ActionOverride("BDPRITCH",SaveLocation("LOCALS","bd_default_loc",[1470.770]))
ActionOverride("BDPRITCH",SetGlobal("bd_retreat","locals",1))
ActionOverride("BDPRITCH",DisplayStringHead(Myself,49869))
~ EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #49883 /* ~Притчард! Кузен, это я - Глинт!~ [BD49883] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 20
END

IF ~~ THEN BEGIN 31 // from:
  SAY #49914 /* ~Мама беспокоилась о семье. Она послала меня, чтобы узнать всё ли в порядке. Это так? Ты в порядке?~ [BD49914] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 21
END

IF ~~ THEN BEGIN 32 // from:
  SAY #49920 /* ~Давай не будем говорить об этом, кузен. Как тётя Уэлси? И дядя Морск?~ [BD49920] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 23
END

IF ~~ THEN BEGIN 33 // from:
  SAY #49923 /* ~Я, гм, уверен, что бы смог. Извини нас, кузен. Мне нужно поговорить с <CHARNAME> наедине.~ [BD49923] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #49924 /* ~Я должен идти, Притчард. Поговорим позже, хорошо?~ [BD49924] */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_SDD215_PRITCHARD","GLOBAL",2)
~ THEN BEGIN 35 // from:
  SAY #49925 /* ~Мне нужно поговорить с тобой о моём кузене. <CHARNAME>.~ [BD49925] */
  IF ~~ THEN REPLY #49926 /* ~Конечно, Глинт.~ */ GOTO 38
  IF ~~ THEN REPLY #49927 /* ~Я не вижу другого варианта, чтобы уйти от этого, так что спрашивай.~ */ GOTO 37
  IF ~~ THEN REPLY #49928 /* ~Твой кузен - последнее, что я хочу обсуждать прямо сейчас.~ */ GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.2 38.0 41.0
  SAY #49929 /* ~Мы оба. Хорошо, я оставлю это на данный момент.~ [BD49929] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.1 38.1
  SAY #49930 /* ~Возможно, ты не заметил это, но Притчард... ну, он бывает немного не в себе. С ним достаточно сложно даже при нормальных обстоятельствах. Дай ему любую власть и, ну, она ударит ему прямо в голову.~ [BD49930] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 38 // from: 35.0
  SAY #49931 /* ~Я тут подумал, если бы ты, может быть, смог избить его до полусмерти.~ [BD49931] */
  IF ~~ THEN REPLY #49932 /* ~Мне не очень нравится направление, которое принимает этот разговор.~ */ GOTO 36
  IF ~~ THEN REPLY #49933 /* ~Почему во имя Торила ты хочешь, чтобы я это сделал?~ */ GOTO 37
  IF ~~ THEN REPLY #49934 /* ~Разумеется.~ */ DO ~AddJournalEntry(52042,QUEST)
~ GOTO 43
  IF ~~ THEN REPLY #49935 /* ~Пусть только попробуют остановить меня.~ */ DO ~AddJournalEntry(52043,QUEST)
~ GOTO 43
  IF ~~ THEN REPLY #49936 /* ~Глинт, я могу честно сказать, что я с удовольствием сделаю это для тебя.~ */ DO ~AddJournalEntry(52043,QUEST)
~ GOTO 43
END

IF ~~ THEN BEGIN 39 // from: 37.0
  SAY #49937 /* ~Если он останется в этом лагере, я гарантирую, что он выведет из себя кого-нибудь... может быть, несколько. Они убьют его. Убьют неоднократно, если судить по истории.~ [BD49937] */
  IF ~~ THEN REPLY #49938 /* ~Поэтому ты хочешь, чтобы я чуть не убил его, чтобы убедить его покинуть лагерь.~ */ GOTO 40
  IF ~~ THEN REPLY #49939 /* ~Похоже, что тут таится какая-то история, но мы оставим её на другой день. Ты хочешь, чтобы я избил твоего кузена в кровавое месиво? Будет сделано.~ */ DO ~AddJournalEntry(52042,QUEST)
~ GOTO 43
  IF ~~ THEN REPLY #49940 /* ~И ты лишил бы их этого удовольствия? Ну, он ведь как семья. Хорошо. Я сделаю, как ты просишь.~ */ DO ~AddJournalEntry(52043,QUEST)
~ GOTO 43
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #49941 /* ~Именно.~ [BD49941] */
  IF ~~ THEN REPLY #49942 /* ~Это немного экстремально, ты не находишь?~ */ GOTO 41
  IF ~~ THEN REPLY #49943 /* ~Хорошо. Я сделаю это, но только потому, что ты попросил вежливо, и мне не очень нравится твой кузен.~ */ DO ~AddJournalEntry(52042,QUEST)
~ GOTO 42
  IF ~~ THEN REPLY #49944 /* ~Не так часто меня просят сделать больно члену семьи. Я буду наслаждаться этим.~ */ DO ~AddJournalEntry(52043,QUEST)
~ GOTO 43
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #49945 /* ~Ты не знаешь Притчарда, как знаю его я. Есть только один способ доставить любое сообщение через его толстый череп. Одних слов просто не будет достаточно.~ [BD49945] */
  IF ~~ THEN REPLY #49946 /* ~Извини, Глинт. Я просто не могу этого сделать. От самой идеи мне как-то не по себе.~ */ DO ~AddJournalEntry(52044,QUEST)
~ GOTO 36
  IF ~~ THEN REPLY #49947 /* ~Хорошо. Я это сделаю для тебя.~ */ DO ~AddJournalEntry(52042,QUEST)
~ GOTO 42
  IF ~~ THEN REPLY #49948 /* ~К счастью, в моём распоряжении есть не только слова.~ */ DO ~AddJournalEntry(52043,QUEST)
~ GOTO 43
END

IF ~~ THEN BEGIN 42 // from: 40.1 41.1 43.0
  SAY #49949 /* ~Спасибо, <CHARNAME>. Ты не представляешь, как я это ценю.~ [BD49949] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_PRITCHARD","GLOBAL",4)
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 38.2 38.3 38.4 39.1 39.2 40.2 41.2
  SAY #49950 /* ~Понимаешь, я не желаю ему смерти. Мне просто нужно его... усмирить. Избить до такой степени, чтобы он согласился покинуть это место. Находясь здесь он не поможет никому, ни себе, ни своим товарищам-ополченцам. Он мог бы помочь Каэлар, но это, очевидно, не лучший вариант.~ [BD49950] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 44 // from:
  SAY #60777 /* ~Тень плаща теней, <CHARNAME>! Оскорблениями ничего не добиться. Прости моего друга, брат. Он вырос в Кендлкипе. Монахи...Понимаешь?~ [BD60777] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 27
END

IF ~~ THEN BEGIN 45 // from:
  SAY #56040 /* ~Тень плаща есть тень плаща, <CHARNAME>! Ничего нельзя добиться оскорблением человека. Прости, мой друг, двоюродную сестру. Она была воспитана в Кендлкипе. Монахи, ты понимаешь?~ [BD56040] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 27
END

IF ~~ THEN BEGIN 46 // from:
  SAY #49989 /* ~Ронда? Это правда ты? Что ты здесь делаешь?~ [BD49989] */
  IF ~~ THEN DO ~AddJournalEntry(70627,QUEST)
~ EXTERN ~BDRHONDA~ 10
END

IF ~~ THEN BEGIN 47 // from:
  SAY #50006 /* ~Нет, я тут с другом... <CHARNAME>, это моя кузина Ронда Свифтфутсдоттир. Ронда, <CHARNAME> - мы сражаемся против Освободительного похода. Ну, <PRO_HESHE> борется. А я просто рядом, за компанию.~ [BD50006] */
  IF ~~ THEN EXTERN ~BDRHONDA~ 12
  IF ~  GlobalGT("bd_plot","global",350)
~ THEN EXTERN ~BDRHONDA~ 11
END

IF ~~ THEN BEGIN 48 // from:
  SAY #38086 /* ~Нет, со мной <PRO_GIRLBOY>... <CHARNAME>, это моя кузина Ронда Свифтфутсдоттир. Ронда, <CHARNAME>... Мы боремся с крестоносцами. Ну ладно, она борется. Просто дорога слишком вымотала меня.~ [BD38086] */
  IF ~~ THEN EXTERN ~BDRHONDA~ 12
  IF ~  GlobalGT("bd_plot","global",350)
~ THEN EXTERN ~BDRHONDA~ 11
END

IF ~~ THEN BEGIN 49 // from:
  SAY #50012 /* ~Это зависит от того, сможем ли мы пройти мимо этих огров и попасть в Драконье Копьё.~ [BD50012] */
  IF ~~ THEN EXTERN ~BDRHONDA~ 14
END

IF ~~ THEN BEGIN 50 // from:
  SAY #60198 /* ~Нам нужно найти продовольственные склады освободителей.~ [BD60198] */
  IF ~~ THEN EXTERN ~BDRHONDA~ 17
END

IF ~~ THEN BEGIN 51 // from:
  SAY #49957 /* ~Достаточно, <CHARNAME>.~ [BD49957] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 39
END

IF ~~ THEN BEGIN 52 // from:
  SAY #49965 /* ~Извини, Притчард. Ты должен покинуть лагерь. Возвращайся в Даггерфорд.~ [BD49965] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 40
END

IF ~~ THEN BEGIN 53 // from:
  SAY #49970 /* ~Мама никогда бы не простила меня, если я позволил тебе умереть, Притчард. Тебе нужно выбираться отсюда.~ [BD49970] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 41
END

IF ~~ THEN BEGIN 54 // from:
  SAY #49972 /* ~Ты хороший гном, Притчард. Не становись хорошим мёртвым гномом.~ [BD49972] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 42
END

IF ~~ THEN BEGIN 55 // from:
  SAY #60754 /* ~Ах, это прекрасное чувство, Причард. То есть, конечно, я священник и, строго говоря, не могу ощутить этого, но я буду носить его с собой. Буду носить гордо, как Гарднерсонсон.~ [BD60754] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 43
END

IF ~~ THEN BEGIN 56 // from:
  SAY #60756 /* ~Нет, нет, нет, нет, мне нравится. Даже очень! Я буду хранить его как зеницу ока.~ [BD60756] */
  IF ~~ THEN EXTERN ~BDPRITCH~ 44
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT6","BD0114",1)
~ THEN BEGIN 57 // from:
  SAY #47208 /* ~Ты мне нравишься, <CHARNAME>. Ты всегда посещаешь такие интересные места.~ [BD47208] */
  IF ~~ THEN DO ~SetGlobal("BD_POINT6","BD0114",2)
~ EXIT
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 17
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 63
END

IF ~~ THEN BEGIN 58 // from:
  SAY #50033 /* ~Постой. Хоть я и поклоняюсь Баравару Плащу Теней, но мне кажется, что Латандера называют «Владыка Утра»?..~ [BD50033] */
  IF ~~ THEN EXTERN ~BDJUNIA~ 18
END

IF ~~ THEN BEGIN 59 // from:
  SAY #50820 /* ~Однажды, моя кузина Ронда застряла в колодце почти на целый год. Ну, она СКАЗАЛА, что застряла. Я думаю, ей просто хотелось внимания.~ [BD50820] */
  IF ~~ THEN EXTERN ~BDDOGW01~ 6
END

IF ~~ THEN BEGIN 60 // from:
  SAY #47475 /* ~Оо. Боюсь, что это уже чересчур...~ [BD47475] */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 6
END

IF ~~ THEN BEGIN 61 // from:
  SAY #47530 /* ~Хорошо выкрутился. Очень ловко.~ [BD47530] */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 16
END

IF ~~ THEN BEGIN 62 // from:
  SAY #47538 /* ~Ты принёс баллисту в игру дартс, друг мой. Так мы не узнаем правды - он скажет только то, что ты хочешь услышать.~ [BD47538] */
  IF ~~ THEN EXTERN ~BDCORINT~ 5
END

IF ~~ THEN BEGIN 63 // from:
  SAY #47621 /* ~Ах. Один из ТОГО народа. Восхитительно.~ [BD47621] */
  IF ~~ THEN EXTERN ~BDVALIS~ 13
END

IF ~~ THEN BEGIN 64 // from:
  SAY #47781 /* ~Это правда. Ты точно не имеешь.~ [BD47781] */
  IF ~~ THEN EXTERN ~BDDAMARR~ 12
END

IF ~~ THEN BEGIN 65 // from:
  SAY #52099 /* ~Говорит полуорк, который служит демону. Ты не в той ситуации здесь, чтобы умничать, здоровяк.~ [BD52099] */
  IF ~~ THEN EXTERN ~BDDORNJ~ 23
END

IF ~~ THEN BEGIN 66 // from:
  SAY #52109 /* ~Довольно плохо, я полагаю. По шкале от одного до апокалиптического, я бы поставила на что-то около «ужасно».~ [BD52109] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 95
END

IF ~~ THEN BEGIN 67 // from:
  SAY #52184 /* ~Ох, свяжите меня, начинается...~ [BD52184] */
  IF ~~ THEN EXTERN ~BDFAMCRU~ 6
  IF ~  HasItemEquiped("bdring03",Player1)
~ THEN EXTERN ~BDFAMCRU~ 4
END

IF ~~ THEN BEGIN 68 // from:
  SAY #65115 /* ~Я был бы рад тебе с большинства сторон. Только вид слева не самый лучший... Хотя, мне нравится думать, что он помогает людям ценить остальное.~ [BD65115] */
  IF ~~ THEN EXTERN ~BDFFMERC~ 1
END

IF ~~ THEN BEGIN 69 // from:
  SAY #62128 /* ~Я наслаждаюсь новыми ощущениями так же, как и все... возможно больше... но всему есть пределы. Давай не будем задерживаться в этой вони. Время покинуть это место давно пришло. Если мы поторопимся, мы ещё можем наверстать упущенное.~ [BD62128] */
  IF ~~ THEN EXTERN ~BDDYINGM~ 3
END

IF ~~ THEN BEGIN 70 // from:
  SAY #62135 /* ~Я думаю, что грибники расстроятся...~ [BD62135] */
  IF ~~ THEN EXTERN ~BDMYCELD~ 12
END

IF ~~ THEN BEGIN 71 // from:
  SAY #62137 /* ~Да, да, я уверяю в этом - это один из сердитых грибов. ОСТОРОЖНО!~ [BD62137] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from:
  SAY #51776 /* ~Глубинный гном. Они живут под землёй и стараются держаться в своём кругу. Великие каменщики.~ [BD51776] */
  IF ~~ THEN EXTERN ~BDBELLOW~ 3
END

IF ~~ THEN BEGIN 73 // from:
  SAY #41516 /* ~Ну, ЭТО не слишком зловеще звучит...~ [BD41516] */
  IF ~~ THEN EXTERN ~BDFERRUS~ 25
END

IF ~~ THEN BEGIN 74 // from:
  SAY #40394 /* ~Обещаю, я буду аккуратен. Давай посмотрим, что у нас тут...~ [BD40394] */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #62271 /* ~Ох. Тьфу ты! Ты тычешь в меня сломанной палкой. Боюсь, новости не очень хорошие, сэр. То, что тебя беспокоит, выше моих сил.~ [BD62271] */
  IF ~~ THEN EXTERN ~BDPCRUS~ 6
END

IF ~~ THEN BEGIN 76 // from:
  SAY #45847 /* ~Голос этого призрака так знаком... Госпожа дух, если позволите, могу я спросить ваше имя?~ [BD45847] */
  IF ~~ THEN EXTERN ~BDLITILA~ 3
END

IF ~~ THEN BEGIN 77 // from:
  SAY #45853 /* ~Баркерсдоттир! Фамилия моей матери. Ты, должно быть, моя родственница, древняя. Ронда будет так ревновать, когда узнает, что я разговариваю с призраком наших предков!~ */
  IF ~~ THEN REPLY #45854 /* ~Мы сделаем все возможное, чтобы твой предок отдохнул, Глинт.~ */ EXTERN ~BDSOTUK~ 6
  IF ~~ THEN REPLY #45855 /* ~Я люблю семейные встречи. В любом случае, семьи других людей. Мои наилучшие пожелания.~ */ EXTERN ~BDSOTUK~ 6
  IF ~~ THEN REPLY #45856 /* ~Попрощайтесь и побыстрее. Нам надо заняться нашими делами рано или поздно.~ */ EXTERN ~BDSOTUK~ 6
END

IF ~~ THEN BEGIN 78 // from:
  SAY #66095 /* ~Будь осторожнее, <CHARNAME> - ты угрожаешь члену моей семьи. Не позволяй моему другу расстроить тебя, Литла. Я сделаю всё возможное, чтобы доставить тебя на План Фуги.~ [BD66095] */
  IF ~~ THEN EXTERN ~BDWORIS~ 6
END

IF ~~ THEN BEGIN 79 // from:
  SAY #65905 /* ~Вау. Это... это что-то.~ [BD65905] */
  IF ~~ THEN EXTERN ~BDETTIN~ 9
END

IF ~~ THEN BEGIN 80 // from:
  SAY #41952 /* ~Прощай, Литла.~ */
  IF ~~ THEN EXTERN ~BDLITILA~ 4
END

IF ~~ THEN BEGIN 81 // from:
  SAY #69213 /* ~Это мило с твоей стороны, Литла, хотя формально я появился после тебя, так что я скорее потомок, чем предок и... Ах, давай просто это пропустим. Когда ошибаются, это не так уж и плохо, и ты отправляеешься на план Фуги, так что просто, ну, знаешь, наслаждайся путешествием.~ */
  IF ~~ THEN EXTERN ~BDWORIS~ 8
END

IF ~~ THEN BEGIN 82 // from:
  SAY #41090 /* ~Они не самые мудрые существа, не так ли?~ [BD41090] */
  IF ~~ THEN EXTERN ~BDCHESKI~ 4
END

IF ~~ THEN BEGIN 83 // from:
  SAY #60119 /* ~Под «убийством» <PRO_HESHE>, конечно, подразумевает вежливое обсуждение в приятной и цивилизованной манере.~ [BD60119] */
  IF ~~ THEN EXTERN ~BDMURS~ 7
END

IF ~~ THEN BEGIN 84 // from:
  SAY #60121 /* ~Ну, я попыталась.~ [BD60121] */
  IF ~~ THEN DO ~SetGlobal("BD_AllOgresHostile","MYAREA",1)
~ EXIT
END

IF ~~ THEN BEGIN 85 // from:
  SAY #60130 /* ~Мне всегда хотелось увидеть Андердарк. Ты думаешь, эти пещеры уходят так далеко? Это была бы фантастика.~ [BD60130] */
  IF ~~ THEN EXTERN ~BDMURS~ 32
END

IF ~~ THEN BEGIN 86 // from:
  SAY #51815 /* ~Кто нибудь ещё удивился, почему бочка на самом деле не взорвалась по дороге сюда? Нет? Только я?~ [BD51815] */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_sdd420_barrel","myarea",0)
~ THEN EXTERN ~BDBWOOSH~ 0
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 86
END

IF ~~ THEN BEGIN 87 // from:
  SAY #40511 /* ~Я вижу, чего он добивается. Просто подыграй чуть.~ [BD40511] */
  IF ~~ THEN EXTERN ~BDGURGLE~ 4
END

IF ~~ THEN BEGIN 88 // from:
  SAY #70590 /* ~Я вижу, что она собирается. Просто играй, пока длится мгновение.~ [BD70590] */
  IF ~~ THEN EXTERN ~BDGURGLE~ 4
END

IF ~~ THEN BEGIN 89 // from:
  SAY #40605 /* ~В следующий раз позволь мне рассказать историю, <CHARNAME>. У меня есть такие, от которых их плавники завянут.~ [BD40605] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 90 // from:
  SAY #37595 /* ~Девочки такие девочки.~ [BD37595] */
  IF ~~ THEN EXTERN ~BDBENCE~ 35
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 40
END

IF ~~ THEN BEGIN 91 // from:
  SAY #37626 /* ~Девочки такие девочки.~ [BD37595] */
  IF ~~ THEN EXTERN ~BDBENCE~ 41
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 30
END

IF ~~ THEN BEGIN 92 // from:
  SAY #37632 /* ~Я так полагаю, что они не просто так стоят...~ [BD37632] */
  IF ~~ THEN EXTERN ~BDBENCE~ 41
END

IF ~~ THEN BEGIN 93 // from:
  SAY #37637 /* ~О боги, <CHARNAME>. Мне еще не попадались такие ядовитые змеи, как ты.~ [BD37637] */
  IF ~~ THEN EXTERN ~BDWILCH~ 3
END

IF ~~ THEN BEGIN 94 // from:
  SAY #58599 /* ~Ты не обязан отвечать на это, если не хочешь.~ [BD58599] */
  IF ~~ THEN EXTERN ~BDDSSEN~ 5
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN EXTERN ~BDDSSEN~ 11
END

IF ~~ THEN BEGIN 95 // from:
  SAY #44104 /* ~И именно поэтому ты никогда не станешь солдатом. Лучше выполняй то, что говорит наш друг, госпожа Сильвершилд.~ [BD44104] */
  IF ~~ THEN EXTERN ~BDSKIE~ 42
END

IF ~~ THEN BEGIN 96 // from:
  SAY #58821 /* ~Понятно, злющей стеной, к тому же.~ [BD58821] */
  IF ~~ THEN EXTERN ~BDULORI~ 2
END

IF ~~ THEN BEGIN 97 // from:
  SAY #37746 /* ~Благодарю вас, огры. И тебя, Ронда. Береги себя.~ */
  IF ~~ THEN EXTERN ~BDRHONDA~ 21
END

IF ~~ THEN BEGIN 98 // from:
  SAY #50422 /* ~Я не вижу причины, чтобы не дать, по крайне мере, испорченную. Бедняжка не сделал нам ничего плохого.~ [BD50422] */
  IF ~~ THEN EXTERN ~BDBJARN~ 6
END

IF ~~ THEN BEGIN 99 // from:
  SAY #37892 /* ~Даже если бы они убили, наверняка освободители смогли бы воскресить <PRO_HISHER>.~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 53
END

IF ~~ THEN BEGIN 100 // from:
  SAY #37889 /* ~Ты уверен<PRO_HIMHER>, что она хотела убить тебя, <CHARNAME>? ~ [BD37889] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 48
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 167
END

IF ~~ THEN BEGIN 101 // from:
  SAY #60405 /* ~Знаешь, какая-та часть меня хочет счесть это оскорбительным, но я не могу понять почему...~ [BD60405] */
  IF ~~ THEN EXTERN ~BDCUVIER~ 1
END

IF ~~ THEN BEGIN 102 // from:
  SAY #38168 /* ~Боги, эта дворфиха поразительна. Эх, если бы она была мужчиной...~ [BD38168] */
  IF ~~ THEN DO ~SetGlobal("bd_phossey_plot","global",9)
CreateCreature("bdwtr32",[2305.3810],NE)
CreateCreature("bdwtr30",[2360.3810],NE)
CreateCreature("bdwtr31",[2415.3810],NE)
ActionOverride("bdwtr32",SaveLocation("LOCALS","bd_default_loc",[3180.3445]))
ActionOverride("bdwtr30",SaveLocation("LOCALS","bd_default_loc",[3125.3545]))
ActionOverride("bdwtr31",SaveLocation("LOCALS","bd_default_loc",[3225.3545]))
ActionOverride("bdwtr32",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdwtr30",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdwtr31",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdwtr32",SetGlobal("bd_no_search","locals",1))
ActionOverride("bdwtr30",SetGlobal("bd_no_search","locals",1))
ActionOverride("bdwtr31",SetGlobal("bd_no_search","locals",1))
ActionOverride("bdalmur",SaveLocation("LOCALS","bd_default_loc",[3225.3485]))
ActionOverride("bdalmur",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdlugg",SaveLocation("LOCALS","bd_default_loc",[3125.3490]))
ActionOverride("bdlugg",SetGlobal("bd_retreat","locals",1))
AddJournalEntry(59803,QUEST)
ActionOverride("bdphosse",MoveToObject("bdstoneh"))
~ EXIT
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 96
END

IF ~~ THEN BEGIN 103 // from:
  SAY #38170 /* ~Не со всеми. Моя жизнь была полна женщин. Моя мать женщина.~ [BD38170] */
  IF ~~ THEN DO ~SetGlobal("bd_phossey_plot","global",9)
CreateCreature("bdwtr32",[2305.3810],NE)
CreateCreature("bdwtr30",[2360.3810],NE)
CreateCreature("bdwtr31",[2415.3810],NE)
ActionOverride("bdwtr32",SaveLocation("LOCALS","bd_default_loc",[3180.3445]))
ActionOverride("bdwtr30",SaveLocation("LOCALS","bd_default_loc",[3125.3545]))
ActionOverride("bdwtr31",SaveLocation("LOCALS","bd_default_loc",[3225.3545]))
ActionOverride("bdwtr32",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdwtr30",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdwtr31",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdwtr32",SetGlobal("bd_no_search","locals",1))
ActionOverride("bdwtr30",SetGlobal("bd_no_search","locals",1))
ActionOverride("bdwtr31",SetGlobal("bd_no_search","locals",1))
ActionOverride("bdalmur",SaveLocation("LOCALS","bd_default_loc",[3225.3485]))
ActionOverride("bdalmur",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdlugg",SaveLocation("LOCALS","bd_default_loc",[3125.3490]))
ActionOverride("bdlugg",SetGlobal("bd_retreat","locals",1))
AddJournalEntry(59803,QUEST)
ActionOverride("bdphosse",MoveToObject("bdstoneh"))
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 171
END

IF ~~ THEN BEGIN 104 // from:
  SAY #38239 /* ~Оу, мы должны поджечь эту штуку...~ [BD38239] */
  IF ~~ THEN EXTERN ~BDHELDMO~ 2
END

IF ~~ THEN BEGIN 105 // from:
  SAY #38287 /* ~Это было здорово.~ [BD38287] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN EXTERN ~BDBAELOJ~ 36
END

IF ~~ THEN BEGIN 106 // from:
  SAY #62266 /* ~Ну, можно всегда вернуться назад. Я не говорю, что мы ДОЛЖНЫ вернуться. Но мы можем, если захотим. Эй, ты сам спросил.~ [BD62266] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 178
END

IF ~~ THEN BEGIN 107 // from:
  SAY #38745 /* ~Всё в порядке. Уверена, могло быть и хуже. Конечно, не уверена, как именно могло бы быть хуже, но ведь могло бы, верно?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 108 // from:
  SAY #38776 /* ~Знаешь, до этого я еще не убивал демонов. Это должно быть забавно.~ [BD38776] */
  IF ~~ THEN EXTERN ~BDILLARU~ 4
END

IF ~~ THEN BEGIN 109 // from:
  SAY #59814 /* ~Ну, это должно быть весело для КОГО-ТО, по крайней мере. Осторожно!~ [BD59814] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 110 // from:
  SAY #39821 /* ~Похоже, я еще долго буду улыбаться, демон.~ [BD39821] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 46
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 47
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 48
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 49
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 111 // from:
  SAY #39007 /* ~Всё в порядке. Я наслаждался нашими приключениями. Я с нетерпением буду ждать следующего. Просто... если ты когда-нибудь пересечешься с моей матерью... ее зовут Хелена. Хелена Гарднерсонсон... скажи ей, что я люблю ее, хорошо? Возможно, ей казалось иначе. Но я хочу, чтобы она знала правду.~ [BD39007] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~~ THEN BEGIN 112 // from:
  SAY #39008 /* ~Не думаю, что он преклонится перед Триксом.~ [BD39008] */
  IF ~~ THEN EXTERN ~BDDORNJ~ 62
END

IF ~  Global("BD_Sacrifice_Glint","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 113 // from:
  SAY #39066 /* ~Я знаю, что ты никогда не позволил<PRO_HIMHER> бы этому дьяволу забрать меня, <CHARNAME>. Правда ведь? Конечно, нет. Да? Да, да. Я прав, не так ли?~ [BD39066] */
  IF ~  !Global("bd_thrix_mark_glint","global",1)
~ THEN REPLY #39067 /* ~Если ты обеспокоен моим пари с Триксом, то мне очень жаль, Глинт.~ */ DO ~SetGlobal("BD_Sacrifice_Glint","bd4500",3)
~ GOTO 114
  IF ~  Global("bd_thrix_mark_glint","global",1)
~ THEN REPLY #39067 /* ~Если ты обеспокоен моим пари с Триксом, то мне очень жаль, Глинт.~ */ DO ~SetGlobal("BD_Sacrifice_Glint","bd4500",3)
~ GOTO 117
  IF ~  !Global("bd_thrix_mark_glint","global",1)
~ THEN REPLY #39068 /* ~Я никогда бы не позволил<PRO_HIMHER> дьяволу забрать тебя, Глинт. Не сомневайся.~ */ DO ~SetGlobal("BD_Sacrifice_Glint","bd4500",3)
~ GOTO 115
  IF ~  Global("bd_thrix_mark_glint","global",1)
~ THEN REPLY #39068 /* ~Я никогда бы не позволил<PRO_HIMHER> дьяволу забрать тебя, Глинт. Не сомневайся.~ */ DO ~SetGlobal("BD_Sacrifice_Glint","bd4500",3)
~ GOTO 117
  IF ~  !Global("bd_thrix_mark_glint","global",1)
~ THEN REPLY #39069 /* ~Если ты это и так уже знаешь, то и не за чем об этом говорить.~ */ DO ~SetGlobal("BD_Sacrifice_Glint","bd4500",3)
~ GOTO 116
  IF ~  Global("bd_thrix_mark_glint","global",1)
~ THEN REPLY #39069 /* ~Если ты это и так уже знаешь, то и не за чем об этом говорить.~ */ DO ~SetGlobal("BD_Sacrifice_Glint","bd4500",3)
~ GOTO 117
END

IF ~~ THEN BEGIN 114 // from: 113.0
  SAY #39070 /* ~Ну хоть какое-то извинение. Я не могу помочь, но заметь, что ты тем не менее не сказал<PRO_HIMHER>, что ты не был<PRO_HIMHER> готов<PRO_HIMHER> пожертвовать мною. Если бы мы были в другом месте, я бы возмутился этому упущению, но здесь я скован обстоятельствами.~ [BD39070] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 115 // from: 113.2
  SAY #39071 /* ~Признаюсь, что немного забеспокоился, но поверю тебе на слово. Спасибо, что успокоил<PRO_HIMHER>.~ [BD39071] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 116 // from: 113.4
  SAY #39072 /* ~Ага... Если бы мы были в другом месте, я бы возмутился этому упущению, но эти адские копи совершенно вывели меня из равновесия.~ [BD39072] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 117 // from: 113.1 113.3 113.5
  SAY #69994 /* ~Когда-нибудь этот дьявол придёт и потребует мою душу. Но хотя бы она всё ещё со мной, так что я буду ждать его! Когда это случится, я надеюсь на твою поддержу, так как не хочу лишиться своей души .~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 118 // from:
  SAY #39226 /* ~А у меня есть семья, и я бы снес все врата Ада, чтобы избавить их от страданий.~ [BD39226] */
  IF ~~ THEN EXTERN ~BDAUN~ 11
END

IF ~~ THEN BEGIN 119 // from:
  SAY #39239 /* ~У меня несколько таких дядей. На самом деле это просто потрясающе.~ [BD39239] */
  IF ~~ THEN EXTERN ~BDAUN~ 15
END

IF ~~ THEN BEGIN 120 // from:
  SAY #39285 /* ~Значит не порти удовольствие остальным. Продолжай, Господин Аргент, пожалуйста.~ [BD39285] */
  IF ~~ THEN EXTERN ~BDAUN~ 25
END

IF ~~ THEN BEGIN 121 // from:
  SAY #39337 /* ~Я побывал в Авернусе и вернулся. На самом деле. Никто мне не поверит, кроме присутствующих...~ [BD39337] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 122 // from:
  SAY #39394 /* ~Туман Баравара! Мы выиграли... мы выиграли! Что сподвигло тебя сделать это, <CHARNAME>? Скажи мне.~ [BD39394] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 123 // from:
  SAY #40128 /* ~Об этом я и говорю.~ [BD40128] */
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 207
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCHORST~ 0
END

IF ~~ THEN BEGIN 124 // from:
  SAY #40690 /* ~Где-то в другом месте.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 209
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 113
END

IF ~~ THEN BEGIN 125 // from:
  SAY #40695 /* ~Не думаю, что он шутит.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
END

IF ~~ THEN BEGIN 126 // from:
  SAY #40704 /* ~Похоже, мы пропустили самое интересное, и меня это полностью устраивает.~ [BD40704] */
  IF ~~ THEN GOTO 127
END

IF ~~ THEN BEGIN 127 // from: 126.0
  SAY #40705 /* ~Мне это тоже подходит.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("voghiln")
~ THEN EXTERN ~BDVOGHIJ~ 50
END

IF ~~ THEN BEGIN 128 // from:
  SAY #40748 /* ~Очаровательно, <CHARNAME>. Если бы всё всегда было так просто.~ [BD40748] */
  IF ~~ THEN EXTERN ~BDTURIN~ 12
END

IF ~~ THEN BEGIN 129 // from:
  SAY #40791 /* ~Зелье взрыва. Какое смешное название, не так ли? Зелье взрыва. Зелье взрыва. Зелье взрыва.~ [BD40791] */
  IF ~~ THEN UNSOLVED_JOURNAL #40756 /* ~Проход в подземелье

Мне нужно найти что-то взрывоопасное, чтобы кинуть это в костер освободителей.

Возможно, я смогу отвлечь охранника у входа к Уорренам. Я собираюсь подбросить кое-что в костер освободителей. Любое взрывчатое вещество должно разжечь пламя и отогнать освободителей, а я тем временем проскользну через дверь.~ */ EXIT
END

IF ~~ THEN BEGIN 130 // from:
  SAY #40836 /* ~Чувствую, сейчас расскажут хорошую историю...~ [BD40836] */
  IF ~~ THEN EXTERN ~BDANJI~ 3
END

IF ~  Global("bd_GlintRomance1","GLOBAL",1)
~ THEN BEGIN 131 // from:
  SAY #54659 /* ~Вот она жизнь, не так ли? Дышать свежим воздухом, встречаться с новыми личностями, некоторые из которых не пытаются нас убить, просто... приключение. Я люблю это. Люблю это.~ [BD54659] */
  IF ~~ THEN REPLY #54660 /* ~Я восхищаюсь твоим энтузиазмом.~ */ DO ~SetGlobal("bd_GlintRomance1","GLOBAL",2)
~ GOTO 132
  IF ~~ THEN REPLY #54661 /* ~Ты очаровательный, безумный гномик.~ */ DO ~SetGlobal("bd_GlintRomance1","GLOBAL",2)
~ GOTO 133
  IF ~~ THEN REPLY #54662 /* ~Хотел бы я разделить твою страсть.~ */ DO ~SetGlobal("bd_GlintRomance1","GLOBAL",2)
~ GOTO 136
  IF ~~ THEN REPLY #54663 /* ~Замолчи или будешь заставлен замолчать, Гарднерсонсон. Если не выберешь первое, я обещаю, что будет второе.~ */ DO ~SetGlobal("bd_GlintRomance1","GLOBAL",2)
~ GOTO 139
END

IF ~~ THEN BEGIN 132 // from: 131.0
  SAY #54664 /* ~Мой энтузиазм довольно внушителен, но не позволяй ему ослепить тебя перед другими моими чудесными качествами.~ [BD54664] */
  IF ~~ THEN REPLY #54665 /* ~Я с нетерпением жду, чтобы узнать их из первых рук. Мы будем хорошими друзьями, Глинт Гарднерсонсон. Или ты предпочёл бы, чтобы я называл тебя Трёхглазым?~ */ GOTO 140
  IF ~~ THEN REPLY #54666 /* ~Перед скромностью, например.~ */ GOTO 133
  IF ~~ THEN REPLY #54667 /* ~У тебя есть чудесные качества? Я пока ни разу не видел их.~ */ GOTO 138
END

IF ~~ THEN BEGIN 133 // from: 131.1 132.1
  SAY #54668 /* ~Я стараюсь.~ [BD54668] */
  IF ~~ THEN REPLY #54669 /* ~Тебе не нужно стараться в мой адрес.~ */ GOTO 134
  IF ~~ THEN REPLY #54670 /* ~Тебе стоит стараться чуть больше.~ */ GOTO 143
  IF ~~ THEN REPLY #54671 /* ~Ты слишком стараешься. Твои танцы и приколы не забавляют меня.~ */ GOTO 141
END

IF ~~ THEN BEGIN 134 // from: 133.0
  SAY #54672 /* ~Ой, я не стараюсь. Я тот, кто есть. Я не смог бы это скрыть, даже если бы захотел. Чего я не хочу.~ [BD54672] */
  IF ~~ THEN REPLY #54673 /* ~Хорошо. Мы будем хорошими друзьями, ты и я. Сразу видно.~ */ GOTO 135
  IF ~~ THEN REPLY #54674 /* ~Мне приятно слышать это. Последнее, что я хочу, так это, чтобы ты изменился. Я тебе завидую, правда. Если бы у меня была хоть часть страсти, которой ты обладаешь, я бы совершил великие дела.~ */ GOTO 136
  IF ~  !Race(Player1,GNOME)
~ THEN REPLY #54675 /* ~Я не хочу, чтобы ты скрывал, гном. Я хочу, чтобы ты закрыл свой проклятый рот, прежде чем его закрою я навсегда.~ */ GOTO 139
  IF ~  Race(Player1,GNOME)
~ THEN REPLY #54676 /* ~Я не хочу, чтобы ты скрывал. Однако, тебе бы лучше закрыть свой проклятый рот, прежде чем его закрою я навсегда.~ */ GOTO 139
END

IF ~~ THEN BEGIN 135 // from: 134.0 140.0
  SAY #54677 /* ~Глинт Гарднерсонсон дружит с героем Врат Балдура. Кто бы мог подумать?~ [BD54677] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 136 // from: 131.2 134.1
  SAY #54678 /* ~Страсть? Ха. Всему своё время, <CHARNAME>. Мы едва знакомы.~ [BD54678] */
  IF ~~ THEN REPLY #54679 /* ~Ты меня неправильно понял.~ */ GOTO 137
  IF ~~ THEN REPLY #54680 /* ~Я с нетерпением жду, чтобы изменить это, Трёхглазый.~ */ GOTO 142
  IF ~~ THEN REPLY #54681 /* ~Возможно, будет лучше... и безопаснее для тебя, что так останется и в дальнейшем.~ */ GOTO 139
END

IF ~~ THEN BEGIN 137 // from: 136.0
  SAY #54682 /* ~Ох, я тебя прекрасно понял. И я надеюсь, что ты меня тоже хорошо понимаешь. Крошка.~ [BD54682] */
  IF ~~ THEN REPLY #54683 /* ~Я не уверен, что понимаю.~ */ GOTO 144
  IF ~~ THEN REPLY #54684 /* ~Крошка?~ */ GOTO 145
  IF ~~ THEN REPLY #54685 /* ~Прекрати разговаривать со мной. Сейчас же.~ */ GOTO 139
END

IF ~~ THEN BEGIN 138 // from: 132.2
  SAY #54686 /* ~Значит ты смотришь не достаточно тщательно.~ [BD54686] */
  IF ~~ THEN REPLY #54687 /* ~Это то, что я надеюсь изменить. Мы будем хорошими друзьями, Трёхглазый.~ */ GOTO 142
  IF ~~ THEN REPLY #54688 /* ~Не у всех нас есть три глаза, Трёхглазый.~ */ GOTO 142
  IF ~~ THEN REPLY #54689 /* ~И не собираюсь начинать.~ */ GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 131.3 134.2 134.3 136.2 137.2 138.2 141.2
  SAY #54690 /* ~Серьёзно? Ну, это, безусловно, твоё решение. Но ты не понимаешь, что тярешь.~ [BD54690] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 140 // from: 132.0
  SAY #54691 /* ~Пожалуйста, называй меня Глинт. Трёхглазый звучит приятнее на твоих губах, чем на губах моей матери, но большинство моих друзей зовут меня Глинт. Очень близкие зовут меня... ну, я не хочу хвастаться.~ [BD54691] */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 141 // from: 133.2
  SAY #54692 /* ~Я здесь не для того, чтобы забавлять тебя. Я не могу быть ничем, кроме того, что я есть и я всего лишь... довольно потрясающий, если можно так сказать о себе.~ [BD54692] */
  IF ~~ THEN REPLY #54693 /* ~Что-то подсказывает мне, что ты часто говоришь это себе, Трёхглазый.~ */ GOTO 142
  IF ~~ THEN REPLY #54694 /* ~Некоторые вещи легче сказать, чем сделать.~ */ GOTO 146
  IF ~~ THEN REPLY #54695 /* ~Вижу, что ты говоришь это только себе. Очевидно, тебе больше нравится звук собственного голоса, чем мне.~ */ GOTO 139
END

IF ~~ THEN BEGIN 142 // from: 136.1 138.0 138.1 141.0
  SAY #54696 /* ~Э-э. Трёхглазый звучит приятнее на твоих губах, чем на губах моей матери, но большинство моих друзей зовут меня Глинт. Мои очень близкие друзья зовут меня... ну, я не хочу хвастаться. И мне не нужно, если ты понимаешь, о чём я.~ [BD54696] */
  IF ~~ THEN GOTO 144
END

IF ~~ THEN BEGIN 143 // from: 133.1
  SAY #54697 /* ~Можеть быть, но я предпочитаю сосредоточивать свою энергию в другом месте, если ты понимаешь, о чём я.~ [BD54697] */
  IF ~~ THEN GOTO 144
END

IF ~~ THEN BEGIN 144 // from: 137.0 142.0 143.0 145.0
  SAY #54698 /* ~Если ты не понимаешь, о чём я, во-первых, я считаю это невыразимо грустным, а во-вторых, я был бы рад тебе это когда-нибудь продемонстрировать. Только скажи...~ [BD54698] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 145 // from: 137.1
  SAY #54699 /* ~Я сказал это вслух? Потому что я именно это и имел в виду.~ [BD54699] */
  IF ~~ THEN GOTO 144
END

IF ~~ THEN BEGIN 146 // from: 141.1
  SAY #54700 /* ~Справедливо. Есть несколько вещей, которые мне нравятся больше, чем бросать вызов. Я вижу, победа над тобой будет одной из них, но я готов к этому.~ [BD54700] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_GlintRomance2","GLOBAL",1)
~ THEN BEGIN 147 // from:
  SAY #54701 /* ~Ха, <CHARNAME>. Тебе так же весело, как и мне? Потому что я должен сказать, что мне очень весело. Даже когда чуть ужасно не убит - это относительно приятно. До тех пор, пока такие вещи не происходят, я имею в виду.~ [BD54701] */
  IF ~~ THEN REPLY #54702 /* ~Хотелось бы мне чувствовать, как ты чувствуешь, Глинт. Наш конфликт с Освободительным походом уже слишком дорого обошёлся для Побережья Меча. Кто бы ни победил, мы все останемся в проигрыше.~ */ DO ~SetGlobal("bd_GlintRomance2","GLOBAL",2)
~ GOTO 151
  IF ~~ THEN REPLY #54703 /* ~Я понимаю тебя, друг. Я прошёл через шесть из Девяти Адов, сражаяся с Саревоком, но теперь я герой Врат Балдура. Как такое не любить?~ */ DO ~SetGlobal("bd_GlintRomance2","GLOBAL",2)
~ GOTO 148
  IF ~~ THEN REPLY #54704 /* ~Мне больше нравится убийственная часть.~ */ DO ~SetGlobal("bd_GlintRomance2","GLOBAL",2)
~ GOTO 152
END

IF ~~ THEN BEGIN 148 // from: 147.1 151.0 152.0
  SAY #54706 /* ~Из нас выйдет отличная пара, не так ли, ты и я? Герой Врат Балдура и гном - его правая рука.~ [BD54706] */
  IF ~~ THEN REPLY #54707 /* ~Не знаю, слышал ли я о более лучшей паре мужчин ходящих по Побережью Меча.~ */ GOTO 153
  IF ~~ THEN REPLY #54708 /* ~Это самое точное описание, которое я когда-либо слышал. И я, конечно, левая рука...~ */ GOTO 154
  IF ~~ THEN REPLY #54709 /* ~Не льсти себе. От тебя толку не больше, чем от кого-то другого. Во всяком случае, ты для меня обуза.~ */ GOTO 149
END

IF ~~ THEN BEGIN 149 // from: 148.2
  SAY #54710 /* ~Мне жаль это слышать. Более того, жаль ещё больше, чем я думал, но если бы ты ничего не сказал, я бы никогда не узнал, что ты так думаешь.~ [BD54710] */
  IF ~~ THEN GOTO 150
END

IF ~~ THEN BEGIN 150 // from: 149.0
  SAY #54711 /* ~Видимо, я неправильно понял природу наших отношений. Я больше не повторю этой ошибки.~ [BD54711] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 151 // from: 147.0
  SAY #54712 /* ~Боги! Если бы я думал так же, как ты, я бы бросился со скалы давным-давно. В этом мире достаточно страданий. Я не буду добавлять к этому, не по своей воле, и тебе не стоит.~ [BD54712] */
  IF ~~ THEN GOTO 148
END

IF ~~ THEN BEGIN 152 // from: 147.2
  SAY #54714 /* ~Да, я заметил. Я, я пацифист, а не боец. Но тебе стоит хвататься за счастье там, где его можно найти, как говорила моя бабушка.~ [BD54714] */
  IF ~~ THEN GOTO 148
END

IF ~~ THEN BEGIN 153 // from: 148.0
  SAY #54715 /* ~Не может быть ничего прекраснее, чем мы. Я, с моим остроумием, обаянием и внешностью, и ты со... всем, что у тебя есть.~ [BD54715] */
  IF ~~ THEN REPLY #54716 /* ~Ты не знаешь, что я могу предложить? Я думал, что ты более проницательнее.~ */ GOTO 154
  IF ~~ THEN REPLY #54717 /* ~Тронут, тронут, я признаюсь в этом. Я пронзён твоим остроумием. Пощады, пожалуйста, я прошу тебя.~ */ GOTO 154
  IF ~~ THEN REPLY #54719 /* ~У меня ничего нет для тебя, коротышка. А теперь прекрати говорить чушь или я отрежу твой язык.~ */ GOTO 155
END

IF ~~ THEN BEGIN 154 // from: 148.1 153.0 153.1
  SAY #54720 /* ~Ха! Вот эту улыбку я и ждал. И как всегда, оно того стоило.~ [BD54720] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 155 // from: 153.2
  SAY #54721 /* ~Прошу прощения, <CHARNAME>. Если я тебя обидел, пожалуйста, поверь, это было ненамеренно. Видимо, я неправильно понял природу наших отношений. Я больше не повторю этой ошибки.~ [BD54721] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~  Global("bd_GlintRomance3","GLOBAL",1)
~ THEN BEGIN 156 // from:
  SAY #54722 /* ~О боги. Я... я себя неважно чувствую.~ [BD54722] */
  IF ~~ THEN REPLY #54723 /* ~Глинт? Что случилось?~ */ DO ~SetGlobal("bd_GlintRomance3","GLOBAL",2)
~ GOTO 157
  IF ~~ THEN REPLY #54724 /* ~Насколько неважно?~ */ DO ~SetGlobal("bd_GlintRomance3","GLOBAL",2)
~ GOTO 158
  IF ~~ THEN REPLY #54726 /* ~Ты говоришь так, как будто это кого-то волнует.~ */ DO ~SetGlobal("bd_GlintRomance3","GLOBAL",2)
~ GOTO 163
END

IF ~~ THEN BEGIN 157 // from: 156.0
  SAY #54727 /* ~Разве я не упомянул, что неважно себя чувствую? Я мог бы поклясться, что говорил...~ [BD54727] */
  IF ~~ THEN REPLY #54728 /* ~Мог бы ты быть немного поконкретнее?~ */ GOTO 158
  IF ~~ THEN REPLY #54730 /* ~Я пытаюсь быть вежливым, и что я получаю в ответ?~ */ GOTO 164
  IF ~~ THEN REPLY #54731 /* ~Страдай молча, Гарднерсонсон. Я не хочу это слушать.~ */ GOTO 165
END

IF ~~ THEN BEGIN 158 // from: 156.1 157.0 164.0
  SAY #54732 /* ~Я устал, <CHARNAME>. Я так, ТАК устал. Не думаю, что я выспался в прошлый раз, когда мы отдыхали. Или вообще спал, теперь, когда я вспомнил об этом.~ [BD54732] */
  IF ~~ THEN REPLY #54733 /* ~Что? Почему нет?~ */ GOTO 159
  IF ~~ THEN REPLY #54734 /* ~Ты хочешь отдохнуть?~ */ GOTO 162
  IF ~~ THEN REPLY #54735 /* ~Если ты думаешь, что мы остановимся на отдых из-за тебя, тебе стоит ещё раз подумать.~ */ GOTO 162
END

IF ~~ THEN BEGIN 159 // from: 158.0
  SAY #54736 /* ~Ты лежал совсем рядом. Я был... очарован. Я не хотел закрывать глаза. Я боялся, что когда открою их, тебя уже не будет.~ [BD54736] */
  IF ~~ THEN REPLY #54737 /* ~Я никогда не брошу тебя, Глинт. Ты мой гном - правая рука.~ */ GOTO 167
  IF ~~ THEN REPLY #54738 /* ~Серьёзно?~ */ GOTO 160
  IF ~~ THEN REPLY #54740 /* ~За все свои годы я не думаю, что слышал что-то столь жалкое, как это.~ */ GOTO 170
END

IF ~~ THEN BEGIN 160 // from: 159.1
  SAY #54741 /* ~Нет, нет, не... не совсем. Но я наблюдал за тобой. А потом ты... мне кажется, ты начал видеть сны. Чтобы там в них не происходило, это не было хорошо. Поэтому я не стал спать, чтобы убедиться, что с тобой всё будет в порядке.~ [BD54741] */
  IF ~~ THEN REPLY #54742 /* ~Как и любой хороший правый гном. Ты настоящий друг, Глинт.~ */ GOTO 167
  IF ~~ THEN REPLY #54743 /* ~Это в какой-то степени тревожит. Конечно, очаровательным образом, но всё же.~ */ GOTO 161
  IF ~~ THEN REPLY #54744 /* ~Позаботься о себе, коротышка, и дай мне заниматься тем же.~ */ GOTO 165
END

IF ~~ THEN BEGIN 161 // from: 160.1
  SAY #54745 /* ~Безусловно, герой Врат Балдура привык ловить взгляды других на себе? Не то, чтобы я смотрел на тебя из-за этого. Слава мимолётна. То, что привлекает меня в тебе, имеет больше смысла, чем это.~ [BD54745] */
  IF ~~ THEN GOTO 162
END

IF ~~ THEN BEGIN 162 // from: 158.1 158.2 161.0 167.0
  SAY #54746 /* ~Дай мне минутку, пожалуйста. Мне просто нужно несколько секунд, чтобы очистить свой разум и немного сконцентрироваться.~ [BD54746] */
  IF ~~ THEN REPLY #54747 /* ~Отдыхай, сколько потребуется, мой друг. Я бы хотел, чтобы ты был не хуже своей наилучшей формы, когда мы предстанем перед испытаниями, которые нас ждут впереди.~ */ GOTO 171
  IF ~~ THEN REPLY #54748 /* ~Надеюсь, что не больше. Твой помутнённый рассудок является частью твоего очарования.~ */ GOTO 168
  IF ~~ THEN REPLY #54749 /* ~Отдыхай столько сколько нужно. Вообще-то, отдыхай дольше. Оставайся здесь. Я заберу тебя, когда сделаю то, для чего пришёл. Может быть.~ */ GOTO 166
END

IF ~~ THEN BEGIN 163 // from: 156.2
  SAY #54750 /* ~Только потому, что я думал, что кое-кто мог. Спасибо за то, что ты меня просветил.~ [BD54750] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 164 // from: 157.1
  SAY #54751 /* ~Если ты не можешь смеяться, то ничего и не потерял.~ [BD54751] */
  IF ~~ THEN GOTO 158
END

IF ~~ THEN BEGIN 165 // from: 157.2 160.2
  SAY #54752 /* ~Страдание любит компанию, <CHARNAME>. И, как я себя чувствую прямо сейчас, ты действительно в хорошей компании.~ [BD54752] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 166 // from: 162.2
  SAY #54753 /* ~Точно. Тогда я останусь здесь, немного отдохну. Будет легче отдыхать, когда тебя нет рядом, чтобы отвлекать меня.~ [BD54753] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
SetGlobal("bd_joined","locals",0)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 167 // from: 159.0 160.0
  SAY #54754 /* ~Я такой, разве нет? Но твой правый гном подводит тебя прямо сейчас.~ [BD54754] */
  IF ~~ THEN GOTO 162
END

IF ~~ THEN BEGIN 168 // from: 162.1
  SAY #54755 /* ~Конечно, конечно. Мне просто нужно немного собрать себя по кусочкам, перейти от полностью разбитых к моим более типичным, слегка фрагментированным.~ [BD54755] */
  IF ~~ THEN GOTO 169
END

IF ~~ THEN BEGIN 169 // from: 168.0
  SAY #54756 /* ~А теперь я собран. Спасибо за твоё терпение, <CHARNAME>. Я очень признателен. Но на это ушло и так достаточно времени... давай займёмся нашим делом, да?~ [BD54756] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 170 // from: 159.2
  SAY #54757 /* ~Нашлись бы те, кто оценил бы эти сантименты. Я думал, что мог быть одним из них. Благодарю, что просветил меня.~ [BD54757] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 171 // from: 162.0
  SAY #54758 /* ~Я чувствую себя лучше с каждой секундой. Дай мне минуту, и я буду готов сразиться с Освободительным походом в одиночку. Что, вероятно, убило бы меня. Так что дай мне полминуты... тогда мы сможем сразиться с Освободительным походом вместе. Я с большей вероятностью выживу таким образом, а если нет, я мог бы придумать и худшие варианты, чтобы умереть, чем рядом с тобой.~ [BD54758] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_GlintRomance4","GLOBAL",1)
~ THEN BEGIN 172 // from:
  SAY #54759 /* ~Итак, <CHARNAME>, есть кое-что, что я не мог не заметить в тебе в последнее время...~ [BD54759] */
  IF ~~ THEN REPLY #54760 /* ~Да?~ */ DO ~SetGlobal("bd_GlintRomance4","GLOBAL",2)
~ GOTO 173
  IF ~~ THEN REPLY #54761 /* ~Только кое-что? А я то надеялся, что ты заметил нечто большее.~ */ DO ~SetGlobal("bd_GlintRomance4","GLOBAL",2)
~ GOTO 174
  IF ~~ THEN REPLY #54762 /* ~Если ты не мог не заметить этого, ты присматривался слишком внимательно. Посмотри в другое место... желательно туда, где от этого будет польза.~ */ DO ~SetGlobal("bd_GlintRomance4","GLOBAL",2)
~ GOTO 177
END

IF ~~ THEN BEGIN 173 // from: 172.0 174.0
  SAY #54763 /* ~Твои глаза, похоже... блуждают. Некоторые взгляды, которыми ты одарил других, вызывают у меня беспокойство.~ [BD54763] */
  IF ~  Class(Player1,THIEF_ALL)
~ THEN REPLY #54764 /* ~Мои глаза не просто блуждают... они скользят, они изучают, ищут возможности в каждой ситуации, в которой я нахожусь. Я был бы мёртв более дюжины раз, если было бы иначе.~ */ GOTO 179
  IF ~~ THEN REPLY #54765 /* ~Мой правый гном чувствует себя недооценённым? Это очаровательно.~ */ GOTO 175
  IF ~~ THEN REPLY #54766 /* ~Ты хочешь, чтобы я закрыл глаза, когда мы охотимся на самую опасную женщину на Побережье Меча?~ */ GOTO 178
  IF ~~ THEN REPLY #54767 /* ~Вот, как раз это тебе и предстоит решить. Когда решишь, дай знать.~ */ GOTO 185
END

IF ~~ THEN BEGIN 174 // from: 172.1
  SAY #54768 /* ~Конечно, я замечаю... знаешь, обычные вещи. Их трудно не заметить, особенно когда ты ищешь их так же сильно, как и я. Но...~ [BD54768] */
  IF ~~ THEN GOTO 173
END

IF ~~ THEN BEGIN 175 // from: 173.1
  SAY #54769 /* ~Не дразни. Ну, дразни, но не дразни таким образом.~ [BD54769] */
  IF ~~ THEN REPLY #54770 /* ~Как бы ты хотел, чтобы тебя дразнили?~ */ GOTO 180
  IF ~~ THEN REPLY #54771 /* ~Подойди поближе, и я ещё раз подразню тебя. Тебе понравится, я обещаю.~ */ GOTO 176
  IF ~~ THEN REPLY #54772 /* ~Если серьёзно, то: эта нужда ниже твоего достоинства, и, что ещё хуже, она утомляет меня. Мои глаза ведут туда, куда хотят, как и я. Если ты не согласен с этим, наша дружба долго не продлится.~ */ GOTO 185
END

IF ~~ THEN BEGIN 176 // from: 175.1 178.0 179.0 180.0
  SAY #54773 /* ~Ой, мне это нравится. Хорошо. Что ж. Мне.. мне становится лучше. Давай, ух... давай снова сделаем то, для чего мы здесь. Да?~ [BD54773] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 177 // from: 172.2
  SAY #54774 /* ~Я не думал, что мой взгляд может быть таким нежелательным. Прошу прощения. Впредь я постараюсь держать свои мысли при себе.~ [BD54774] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXTERN ~BDDORNJ~ 143
END

IF ~~ THEN BEGIN 178 // from: 173.2
  SAY #54776 /* ~Я не хочу, чтобы ты закрывал глаза. Однако я бы ПРЕДПОЧЁЛ, чтобы твой взгляд задерживался на мне дольше, а на наших друзьях меньше.~ [BD54776] */
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #54777 /* ~Тогда знай это, и пусть боги поразят меня, если я лгу: если бы у меня был выбор, я бы не смотрел ни на что и ни на кого, кроме тебя. Ты тот, кого я хочу, Глинт, ты и никто другой. Теперь иди сюда и поцелуй меня.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
SetGlobal("bd_viconia_romanceactive","global",3)
SetGlobal("bd_safana_romanceactive","global",3)
~ GOTO 176
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #54777 /* ~Тогда знай это, и пусть боги поразят меня, если я лгу: если бы у меня был выбор, я бы не смотрел ни на что и ни на кого, кроме тебя. Ты тот, кого я хочу, Глинт, ты и никто другой. Теперь иди сюда и поцелуй меня.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
SetGlobal("bd_viconia_romanceactive","global",3)
SetGlobal("bd_safana_romanceactive","global",3)
~ EXTERN ~BDMKHIIJ~ 126
  IF ~~ THEN REPLY #54778 /* ~Ты привлекательный мужчина, Глинт, но глаза видят опасность, так же как и красоту.~ */ GOTO 179
  IF ~~ THEN REPLY #54779 /* ~Мои глаза будут блуждать там, где они захотят, как и мои руки, как и любая другая часть меня.~ */ GOTO 185
END

IF ~~ THEN BEGIN 179 // from: 173.0 178.2
  SAY #54781 /* ~Я не об таком взгляде имею в виду, и ты знаешь, что это не так.~ [BD54781] */
  IF ~~ THEN REPLY #54782 /* ~Я просто пытался, чтобы ты понял. Да, иногда мой взгляд останавливается на другом. Но никогда не сомневайся, что я был бы счастливее, если бы у меня не было выбора, кроме как смотреть на тебя и только на тебя. Если тебе нужны доказательства, они здесь, на моих губах. Вот, позволь мне продемонстрировать тебе.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
SetGlobal("bd_viconia_romanceactive","global",3)
SetGlobal("bd_safana_romanceactive","global",3)
~ GOTO 176
  IF ~~ THEN REPLY #54783 /* ~Ты действительно обиделся, да? Прости меня, Глинт. Скажи мне, как я могу развеять эти опасения.~ */ GOTO 181
  IF ~~ THEN REPLY #54784 /* ~Мои глаза ведут туда, куда хотят, как и я. Если у тебя с этим проблемы, наша дружба не будет длиться долго.~ */ GOTO 185
END

IF ~~ THEN BEGIN 180 // from: 175.0
  SAY #54785 /* ~Ты не знаешь? Иди сюда, тогда. Позволь привести пример.~ [BD54785] */
  IF ~~ THEN GOTO 176
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 126
END

IF ~~ THEN BEGIN 181 // from: 179.1
  SAY #62519 /* ~Есть кое-что, что ты должен мне сказать, кое-что, что я просто должен знать. С кем бы ты хотел быть? Со мной (о, я очень надеюсь, что со мной)? Или с кем-то ещё?~ */
  IF ~~ THEN REPLY #62520 /* ~Это правда, мои глаза время от времени смотрят по сторонам. Но моё сердце нет, Глинт. С тобой, и только с тобой, я тебе обещаю.~ */ GOTO 182
  IF ~  Global("bd_viconia_romanceactive","global",1)
~ THEN REPLY #62521 /* ~Ты хочешь, чтобы я выбирал между тобой и Виконией?~ */ GOTO 183
  IF ~  Global("bd_viconia_romanceactive","global",1)
~ THEN REPLY #62522 /* ~Признаюсь, у меня есть чувства к Виконии, но они ничто по сравнению с тем, что я чувствую к тебе.~ */ GOTO 182
  IF ~  Global("bd_corwin_romanceactive","global",1)
~ THEN REPLY #62523 /* ~Мы все здесь взрослые, мы должны быть в состоянии это сделать. Ты действительно заставляешь меня выбирать между тобой и Корвин?~ */ GOTO 183
  IF ~  Global("bd_corwin_romanceactive","global",1)
~ THEN REPLY #62524 /* ~Раньше я думал, что может быть что-то между мной и Корвин, но теперь я вижу, что ты - тот, кого я хочу.~ */ GOTO 182
  IF ~  Global("bd_safana_romanceactive","global",1)
~ THEN REPLY #62525 /* ~Ты хочешь, чтобы я выбирал между тобой и Сафаной? Как я могу это сделать?~ */ GOTO 183
  IF ~  Global("bd_safana_romanceactive","global",1)
~ THEN REPLY #62526 /* ~Я думал, что у Сафаны со мной могло бы быть что-то, но если это означает потерять тебя - это не то, чего я хочу.~ */ GOTO 182
  IF ~  Global("bd_dorn_romanceactive","global",1)
~ THEN REPLY #62527 /* ~Ты ставишь мне ультиматум? Ну ладно. Если выбирать между тобой и Дорном, то принять решение будет легко. Полуорку и мне суждено быть вместе. Наше будущее сплетено, как две змеи, каждая из которых пожирает хвост другой.~ */ GOTO 184
  IF ~  Global("bd_dorn_romanceactive","global",1)
~ THEN REPLY #62528 /* ~Я думал, что Дорн мог бы стать чем-то большим, чем средством для достижения целей, но я не потеряю тебя из-за него.~ */ GOTO 182
  IF ~  OR(2)
Global("bd_neera_romanceactive","global",1)
Global("bd_neera_romanceactive","global",2)
~ THEN REPLY #62529 /* ~Я дорожил нашим временем вместе, Глинт. Это правда. Но я бы солгал, если бы стал утверждать, что мои чувства к Нире не выше всего остального.~ */ GOTO 184
  IF ~  OR(2)
Global("bd_neera_romanceactive","global",1)
Global("bd_neera_romanceactive","global",2)
~ THEN REPLY #62530 /* ~У меня есть чувства к Нире, не буду этого отрицать, но они ничто по сравнению с теми, что я чувствую к тебе, Глинт.~ */ GOTO 182
  IF ~~ THEN REPLY #62531 /* ~Я делаю то, что хочу, и с кем хочу. Это не изменится. И это не повод для одержимости. Если у тебя с этим проблемы, они меня не беспокоят.~ */ GOTO 185
END

IF ~~ THEN BEGIN 182 // from: 181.0 181.2 181.4 181.6 181.8 181.10 183.0 183.1
  SAY #62532 /* ~Ну тогда ладно. Это всё, что я хотел услышать. Я не скажу ничего больше об этом, кроме одного: у тебя безупречный вкус.~ */
  IF ~~ THEN DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
SetGlobal("bd_viconia_romanceactive","global",3)
SetGlobal("bd_safana_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 183 // from: 181.1 181.3 181.5
  SAY #62533 /* ~Я спрашиваю об этом не из легкомыслия... я вообще не хотел спрашивать тебя об этом... но я должен знать ответ, если мы будем продолжать в том же духе.~ */
  IF ~~ THEN REPLY #62534 /* ~Тогда вот тебе мой ответ: в мои самые мрачные минуты, когда я слышу твой голос, я улыбаюсь, несмотря ни на что. Жизнь без радости не стоит того, чтобы жить, а ты самый жизнерадостный человек, которого я когда-либо встречал. Ты тот, с кем я хочу быть, Глинт, с тобой, и ни с кем другим.~ */ GOTO 182
  IF ~~ THEN REPLY #62535 /* ~Ты мой единственный, Глинт. Позор тебе сомневаться в этом.~ */ GOTO 182
  IF ~~ THEN REPLY #62536 /* ~Ты не должен задавать мне таких вопросов и требовать ответов, которые тебе не нужны.~ */ GOTO 184
END

IF ~~ THEN BEGIN 184 // from: 181.7 181.9 183.2
  SAY #62537 /* ~На это у меня есть свой ответ. Пусть будет так. Мне понравилось то, что у нас было вместе, но жизнь продолжается. В корыте больше одной рыбы, как говорила моя двоюродная бабушка. Нет, подожди. Это говорила тётя Мегге. Она была моей родной тётей, а не двоюродной. Выбрось меня из головы. Мне просто... мне нужно немного времени, да? Спасибо.~ */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 185 // from: 173.3 175.2 178.3 179.2 181.11
  SAY #54787 /* ~Ты бы отказался от всего этого, так просто? Я думал... я надеялся, что мы разделяли то, что я думал мы разделяли, будет значить для тебя больше. Ты прав. Лучше, если мы покончим с этим сейчас, чем будем сожалеть об этом позже.~ [BD54787] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~  Global("bd_GlintRomance5","GLOBAL",1)
~ THEN BEGIN 186 // from:
  SAY #54788 /* ~Знаешь, я действительно думаю, что я люблю тебя, <CHARNAME>. Не так много мужчин, за которыми я бы последовал в один из Девяти Адов.~ [BD54788] */
  IF ~~ THEN REPLY #54789 /* ~Многие бы оказались, если последовали бы за тобой. У тебя есть привычка торопиться туда, куда солнце и здравый народ боиться проникнуть.~ */ DO ~SetGlobal("bd_GlintRomance5","GLOBAL",2)
~ GOTO 187
  IF ~~ THEN REPLY #54790 /* ~Лесть тебя далеко заведёт. В частности, она доставить тебя в один из Девяти Адов. Возможно, лесть оказалась не такой уж хорошей идеей в данном случае.~ */ DO ~SetGlobal("bd_GlintRomance5","GLOBAL",2)
~ GOTO 188
  IF ~~ THEN REPLY #54791 /* ~Любовь ничего не значит там, куда мы направляемся,~ */ DO ~SetGlobal("bd_GlintRomance5","GLOBAL",2)
~ GOTO 199
END

IF ~~ THEN BEGIN 187 // from: 186.0
  SAY #54792 /* ~Какой смысл двигаться, если ты знаешь, где ты окажешься?~ */
  IF ~~ THEN REPLY #54793 /* ~За тысячу лет я бы никогда не догадался, что окажусь в Авернусе.~ */ GOTO 189
  IF ~~ THEN REPLY #54794 /* ~Избежать посещать такие места, как Авернус.~ */ GOTO 192
  IF ~~ THEN REPLY #54795 /* ~Именно из-за такого нечёткого мышления народ погибает.~ */ GOTO 200
END

IF ~~ THEN BEGIN 188 // from: 186.1
  SAY #54796 /* ~Я ни о чём не сожалею! Конечно, я сталкиваюсь с легионами Авернуса, но по крайней мере я делаю это в приличной компании. Я сталкивался с тем, что похуже этого в своё время.~ [BD54792] */
  IF ~~ THEN REPLY #54797 /* ~Я не могу представить никого, с кем бы я предпочёл вторгнуться в Девять Адов, кроме тебя.~ */ GOTO 191
  IF ~~ THEN REPLY #54798 /* ~Да?~ */ GOTO 193
  IF ~~ THEN REPLY #54799 /* ~Я немного сожалею, но бросать вызов судьбе с безумным гномом мне подходит.~ */ GOTO 198
END

IF ~~ THEN BEGIN 189 // from: 187.0
  SAY #54800 /* ~Я всегда думал, что есть шанс. Однако, могло быть и хуже. По крайней мере, у меня приличная компания. Это всегда лучше, чем путешествовать в одиночку, тебе не кажется?~ [BD54800] */
  IF ~~ THEN REPLY #54801 /* ~Я не могу представить никого, с кем бы я предпочёл вторгнуться в Девять Адов, кроме тебя.~ */ GOTO 191
  IF ~~ THEN REPLY #54802 /* ~Может быть нам стоит подождать, пока мы не выберемся из ямы, прежде чем обсуждать относительные достоинства путешествующих компаньонов.~ */ GOTO 190
  IF ~~ THEN REPLY #54804 /* ~Нет.~ */ GOTO 201
END

IF ~~ THEN BEGIN 190 // from: 189.1
  SAY #54805 /* ~Тебе нужно расслабиться, <CHARNAME>. Объять неизвестное. Вдохни поглубже... хотя, не делай этого, последнее, что тебе нужно, это лёгкие, полные серы. Эй, я когда-нибудь рассказывал тебе о времени, когда я обнаружил туннели под Вотердипом?~ [BD54805] */
  IF ~~ THEN GOTO 193
END

IF ~~ THEN BEGIN 191 // from: 188.0 189.0
  SAY #54806 /* ~Ты всегда говоришь наиприятнейшие вещи. Подойди сюда на секунду. Я не в восторге от мысли об огненной смерти, но, я был бы ещё менее взволнован, если бы не смог поцеловать тебя до этого.~ [BD54806] */
  IF ~~ THEN GOTO 192
END

IF ~~ THEN BEGIN 192 // from: 187.1 191.0
  SAY #54807 /* ~Ах, это всего лишь Ад. Я видал и похуже.~ [BD54807] */
  IF ~~ THEN REPLY #54808 /* ~Правда?~ */ GOTO 193
  IF ~~ THEN REPLY #54809 /* ~Ты лжец. Ты лгущий лживый лжец...~ */ GOTO 193
  IF ~~ THEN REPLY #54810 /* ~Ты столкнёшься со мной, если не закроешь свой рот и не сосредоточишься на задаче.~ */ GOTO 202
END

IF ~~ THEN BEGIN 193 // from: 188.1 190.0 192.0 192.1
  SAY #54811 /* ~Да! Когда я был всего лишь мальчишкой, я исследовал пещеру под Вотердипом по указанию милого пожилого мужчины, который научил меня... пожалуй, я приберегу это на другой раз.~ [BD54811] */
  IF ~~ THEN GOTO 194
END

IF ~~ THEN BEGIN 194 // from: 193.0
  SAY #54812 /* ~В кратце, эпическая история о приключениях и любви, в которой я наткнулся на портал в Бездну. Ты думаешь Авернус плохой? У Девяти Адов есть правила. Бездна - это головоломка, окутанная тайной, внутри загадка, которую поглотил полный проклятый хаос.~ [BD54812] */
  IF ~~ THEN GOTO 195
END

IF ~~ THEN BEGIN 195 // from: 194.0
  SAY #54813 /* ~Я выбрался из неё, используя только своё остроумие. Авернус мы тоже преодолеем.~ [BD54813] */
  IF ~~ THEN REPLY #54814 /* ~Я тебе верю.~ */ GOTO 196
  IF ~  OR(3)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,MONK)
~ THEN REPLY #54815 /* ~Если ты веришь в это, тогда у меня есть мост через Кровавую реку, чтобы продать тебе.~ */ GOTO 203
  IF ~~ THEN REPLY #54816 /* ~Авернус будет меньшей из твоих проблем, если ты не закроешь свой проклятый рот!~ */ GOTO 202
END

IF ~~ THEN BEGIN 196 // from: 195.0
  SAY #54817 /* ~Вот, что мне в тебе нравится, <CHARNAME>. Ты такой очаровательно доверчивый. Иди сюда. Ещё один поцелуй и мы пойдём покончим с этим.~ [BD54817] */
  IF ~~ THEN GOTO 197
END

IF ~~ THEN BEGIN 197 // from: 196.0
  SAY #54818 /* ~Ииии давай покончим с этим!~ [BD54818] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 198 // from: 188.2
  SAY #54819 /* ~Давай выясним, хорошо?~ [BD54819] */
  IF ~~ THEN EXIT
  IF ~  !CheckStatGT(Player1,9,CHR)
~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 199 // from: 186.2
  SAY #54820 /* ~Любовь значит всё, независимо от того, где ты находишься. Если ты этого не понимаешь... я даже не знаю, кто ты. Ну, что ж, сейчас узнаю, не так ли?~ [BD54820] */
  IF ~~ THEN EXIT
  IF ~  !CheckStatGT(Player1,9,CHR)
~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 200 // from: 187.2
  SAY #54821 /* ~Справедливо. Но если оно не убьёт тебя, оно может привести тебя в весёлые и интересные места. А также в Авернус. Ну, не все могут быть победителями.~ [BD54821] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 201 // from: 189.2
  SAY #54822 /* ~Что ж, это... разочаровывает. Тогда давай покончим с этим, и быстро. Я не хотел бы отвлекать тебя от твоего драгоценного одиночества.~ [BD54822] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 202 // from: 192.2 195.2
  SAY #54823 /* ~Послушай, <CHARNAME>, я не хочу тебя учить, но, возможно, это не лучшая идея оскорблять близкого друга и союзника за несколько секунд до того, как ты столкнёшься с легионами Авернуса. Я просто напоминаю. Делай с этим, что хочешь. А пока, давай покончим с этим.~ [BD54823] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 203 // from: 195.1
  SAY #54824 /* ~О, ты думаешь, мы увидим Кровавую реку? Это было бы чудесно. Чего мы ждём? Давай сделаем это!~ [BD54824] */
  IF ~~ THEN DO ~SetGlobal("bd_glint_romanceactive","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 204 // from:
  SAY #43497 /* ~Осторожно, <CHARNAME>. Если это тот маг, которого мы ищем, и мы не раскроем свои намерения, то я мог бы украсть этот свиток прямо из его алого кармана.~ [BD43497] */
  IF ~~ THEN EXTERN ~BDVICHAN~ 8
END

IF ~~ THEN BEGIN 205 // from:
  SAY #50325 /* ~Ой, как страшно. У меня прямо мурашки по коже. У кого-нибудь ещё мурашки пошли?~ [BD50325] */
  IF ~~ THEN EXTERN ~BDHALAT~ 4
END

IF ~~ THEN BEGIN 206 // from:
  SAY #49102 /* ~Это чудесно, когда испытываешь силу истинной веры. Я почувствовал её, когда посвятил себя Коварному. Возможно, ты захочешь услышать о его учениях?~ [BD49102] */
  IF ~~ THEN EXTERN ~BDSINDRE~ 32
END

IF ~~ THEN BEGIN 207 // from:
  SAY #36052 /* ~Ты справишься. Ты почти там...~ [BD36052] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 139
END

IF ~~ THEN BEGIN 208 // from:
  SAY #36145 /* ~Пожалуйста, не стесняйтесь.~ [BD36145] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 311
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 87
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 120
END

IF ~~ THEN BEGIN 209 // from:
  SAY #47431 /* ~Она собирается взорваться! БЕЖИМ!~ [BD47431] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 210 // from:
  SAY #48091 /* ~Тебе хочется нанести удар по торсу врага. Обычное дело, я это понимаю, но это не так эффективно, как могло бы быть, и я предполагаю, что руки от этого устают, не так ли?~ [BD48091] */
  IF ~~ THEN EXTERN ~BDCLOVIS~ 8
END

IF ~~ THEN BEGIN 211 // from:
  SAY #48094 /* ~Нет. Бей умнее, а не сильнее. Советую целиться в коленные чашечки.~ [BD48094] */
  IF ~~ THEN EXTERN ~BDCLOVIS~ 5
END

IF ~~ THEN BEGIN 212 // from:
  SAY #48173 /* ~Ого-го! Мужчина горячее, чем либидо огненного мефита! Нам нужно снизить жар. Я знаю пару трав, которые смогут помочь. Я сразу же начну ставить припарку.~ [BD48173] */
  IF ~~ THEN EXTERN ~BDXERRA~ 2
END

IF ~~ THEN BEGIN 213 // from:
  SAY #48200 /* ~Посмотрим, хорошо? Боль и чувствительность, да, да. Успокойся, мой дорогой друг, успокойся! Тебе необходимо беречь силы. Тебе... ааа! Назад, у него оружие!~ [BD48200] */
  IF ~~ THEN DO ~IncrementGlobal("bd_sdd302_patients_talked","bd3000",1)
ActionOverride("bdyestim",Polymorph(FIGHTER_MALE_HUMAN))
ChangeSpecifics("bdyestim",THIEF)
ActionOverride("bdyestim",Enemy())
ActionOverride("bdyestim",Attack([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 214 // from:
  SAY #48228 /* ~Во имя капюшона Плаща Теней, ты в ПЛОХОЙ форме, не так ли? С чего бы это вдруг...? Ах, да. Да, теперь понимаю. Я думаю, что из-за её расположения ей становится хуже. Она находится в центре группы - больше подвержена страданиям, чем остальные.~ [BD48228] */
  IF ~~ THEN EXTERN ~BDZIDRAN~ 2
END

IF ~~ THEN BEGIN 215 // from:
  SAY #48280 /* ~Я однажды помог городу, страдающему аналогичным бедствием, помощи отвара из коры терновника. Если мы сможем найти его в лесу, я смогу сделать это вновь.~ [BD48280] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd302_uncommon_cold","global",2)
SetGlobal("bd_sdd302_blackthorn","global",1)
AddJournalEntry(61438,QUEST)
~ EXTERN ~BDDOSIA~ 16
END

IF ~~ THEN BEGIN 216 // from:
  SAY #48491 /* ~Позволь мне взглянуть на неё... ах, да, я её признаю. Эти свечи используются во время молитвы священниками Темпуса.~ [BD48491] */
  IF ~~ THEN DO ~SetGlobal("SDD303_GLINT_COL","GLOBAL",1)
~ GOTO 217
END

IF ~~ THEN BEGIN 217 // from: 216.0
  SAY #48492 /* ~На самом деле, я видел эту самую свечу раньше! Солдат по имени Кол пытался продать её мне. Представь себе, он предположил, что я вор!~ [BD48492] */
  IF ~~ THEN EXTERN ~BDSAFANA~ 90
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 229
END

IF ~~ THEN BEGIN 218 // from:
  SAY #48692 /* ~Благодать Коварного позволяет мне исцелять раненого.~ */
  IF ~~ THEN EXTERN ~BDHYRETH~ 2
END

IF ~~ THEN BEGIN 219 // from:
  SAY #48703 /* ~Ильматер. Божество выносливости, страдания... Не самый оптимистичный бог, которому стоило бы ему поклоняться. Его последователи склонны к фанатизму, как ты можешь заметить.~ */
  IF ~~ THEN EXTERN ~BDHYRETH~ 3
END

IF ~~ THEN BEGIN 220 // from:
  SAY #48737 /* ~Что-то вроде о...? Я думаю? Поклонение Ильматеру для меня совершенно странно. Я слышал, что Ильматер позволяет другим брать на себя бремя страданий. Это немного странно, но поверь мне на слово - возможно, причинив вред себе в обмен ты сможешь исцелить этого мужчину?~ */
  IF ~~ THEN EXTERN ~BDHYRETH~ 8
END

IF ~~ THEN BEGIN 221 // from:
  SAY #59500 /* ~Пожалуйста, помолись камню. Это... это будет просто чудесно.~ [BD59500] */
  IF ~~ THEN EXTERN ~BDQING~ 1
END

IF ~~ THEN BEGIN 222 // from:
  SAY #51527 /* ~О, я ненавижу, когда они это делают. Это щекотно.~ [BD51527] */
  IF ~~ THEN EXTERN ~BDKJARVA~ 5
END

IF ~~ THEN BEGIN 223 // from:
  SAY #59503 /* ~Пожалуйста, не говори «испытание боем», пожалуйста, не говори «испытание боем»...~ [BD59503] */
  IF ~~ THEN EXTERN ~BDVOICE1~ 3
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN EXTERN ~BDMKHIIJ~ 151
END

IF ~~ THEN BEGIN 224 // from:
  SAY #59505 /* ~Я знаю. Но разок попробовать было бы не плохо, правда?~ [BD59505] */
  IF ~~ THEN EXTERN ~BDVOICE1~ 3
END

IF ~~ THEN BEGIN 225 // from:
  SAY #62083 /* ~Не спеши судить, капитан. М'Кхиин явно не обычный гоблин. Я, например, был бы рад возможности узнать её поближе.~ [BD62083] */
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN EXTERN ~BDMKHIIN~ 24
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN EXTERN ~BDMKHIIN~ 23
END

IF ~~ THEN BEGIN 226 // from:
  SAY #57555 /* ~Что ж. Это было... впечатляюще, по-своему.~ [BD57555] */
  IF ~~ THEN DO ~AddJournalEntry(61591,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 227 // from:
  SAY #63638 /* ~Не забуду эти вздувшиеся окровавленные трупы. Это. Было. ВЕЛИКОЛЕПНО.~ [BD63638] */
  IF ~~ THEN EXTERN ~BDDARAN~ 41
END

IF ~~ THEN BEGIN 228 // from:
  SAY #64410 /* ~Интересная формулировка. Я бы просто сказал: «Мы считаем, что ты не причинишь вреда» и оставил бы так, но каждому своё.~ [BD64410] */
  IF ~~ THEN EXTERN ~BDDEEP~ 11
END

IF ~~ THEN BEGIN 229 // from:
  SAY #63912 /* ~Я верю, что мы совершили доброе дело этой ночью. Нам нужно найти ещё гигантов!~ [BD63912] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 330
END
