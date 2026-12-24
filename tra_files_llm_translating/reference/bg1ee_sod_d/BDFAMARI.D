// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFAMARI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFAMARI~

IF ~  GlobalLT("bd_famari_plot","bd4000",5)
IsValidForPartyDialogue("corwin")
See("corwin")
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 0 // from:
  SAY #52112 /* ~Стальной глаз Хелма... Шаэль? Это ты?~ [BD52112] */
  IF ~~ THEN DO ~SetGlobal("bd_famari_plot","bd4000",5)
~ EXTERN ~BDCORWIJ~ 98
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67408 /* ~Мне далеко до того, чтобы стоять на пути того, кто исполняет приказ Сияющей Леди. Если это то, что ты делаешь.~ [BD67408] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #52121 /* ~Я удивлён, Шаэль. Ты всегда была так лояльна к Пламенному Кулаку. Почему ты перешла на сторону Каэлар?~ [BD52121] */
  IF ~  OR(2)
Class(Player1,BARD_ALL)
CheckStatGT(Player1,16,CHR)
~ THEN REPLY #58488 /* ~Она увидела свет Сияющей Леди, как все мы. Сияние Каэлар затрагивает жизнь многих, даже тех, кто служит Кулаку.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #58489 /* ~Корвин и я услышали правду в словах Сияющей Леди. Мы объединились.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #58489 /* ~Корвин и я услышали правду в словах Сияющей Леди. Мы объединились.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,13,WIS)
~ THEN REPLY #58490 /* ~Она со мной. Вот и посмотрим, что сможет нам предложить Каэлар Аргент. Разумнее прежде понять, что говорит чужой голос, чем, не вникая в смысл, осуждать как врага.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,14,WIS)
~ THEN REPLY #58490 /* ~Она со мной. Вот и посмотрим, что сможет нам предложить Каэлар Аргент. Разумнее прежде понять, что говорит чужой голос, чем, не вникая в смысл, осуждать как врага.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #58491 /* ~Каэлар платит больше, чем Пламенный Кулак.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #58491 /* ~Каэлар платит больше, чем Пламенный Кулак.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.2 2.4 2.6
  SAY #52125 /* ~Безусловно, это довольно распространенная история, но мне трудно поверить в это. Шаэль Корвин пошла против Врат Балдура? Я не могу представить себе этого.~ [BD52125] */
  IF ~~ THEN GOTO 8
  IF ~  OR(2)
HasItemEquiped("bdring03",Player1)
HasItemEquiped("bdchan03",Player1)
~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #52126 /* ~Я Бено Фамари. Не ожидал увидеть тебя, Шаэль.~ [BD52126] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 100
END

IF ~~ THEN BEGIN 5 // from: 2.1 2.3 2.5 3.1
  SAY #52134 /* ~Шаэль Корвин, которую я знаю, никогда бы не предала Пламенный Кулак. Вот почему между нами всё закончилось неудачно.~ [BD52134] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 101
END

IF ~~ THEN BEGIN 6 // from:
  SAY #52136 /* ~Просто ответь мне на один вопрос, Шаэль. Только на один вопрос и я позволю вам идти своей дорогой.~ [BD52136] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #52137 /* ~Как... Как её зовут? Рохма, да? Как поживает моя дочь?~ [BD52137] */
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #52138 /* ~Ты не имеешь права спрашивать её об этом. Не после того, как через что ты заставил её пройти.~ */ GOTO 13
  IF ~~ THEN REPLY #52139 /* ~Насколько я понимаю, ты никогда не имел ничего общего с Рохмой. Почему это интересует тебя сейчас?~ */ GOTO 11
  IF ~~ THEN REPLY #52140 /* ~Поаккуратней, Фамари. Ты вступаешь на опасную территорию.~ */ GOTO 11
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #52142 /* ~Этот разговор окончен.~ */ GOTO 17
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #52142 /* ~Этот разговор окончен.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 3.0
  SAY #52143 /* ~Возможно, что ты говоришь правда, друг. Но Шаэль Корвин, которую я знал, никогда бы не предала Пламенный Кулак. Она шпион, и я собираюсь нажить кучу золота, сдав её.~ [BD52143] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 102
END

IF ~~ THEN BEGIN 9 // from: 11.1
  SAY #52154 /* ~Хорошо. Приятно слышать. Ну, я больше не буду вас держать. Мы начинаем подготовку к финальной атаке. Так или иначе, всё скоро закончится.~ [BD52154] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 10 // from: 11.2
  SAY #52155 /* ~...хорошо, я тебя понял. Не стану тебя задерживать. До свидания, Шаэль.~ [BD52155] */
  IF ~~ THEN DO ~AddJournalEntry(60240,INFO)
ActionOverride("bdfamar1",EscapeArea())
ActionOverride("bdfamar2",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN DO ~AddJournalEntry(60240,INFO)
SetGlobal("bd_famari_plot","bd4000",7)
ActionOverride("bdfamar1",EscapeArea())
ActionOverride("bdfamar2",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.1 7.2 7.4
  SAY #52157 /* ~Я имею право знать о своём ребёнке.~ [BD52157] */
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #58492 /* ~Ты бросил Шаэль и свою дочь много лет назад. Она тебе ничего не должна.~ */ GOTO 13
  IF ~~ THEN REPLY #52148 /* ~С ней всё хорошо. Здорова и полна жизни. Ухоженна и любима. А теперь пришло время нам уходить.~ */ GOTO 9
  IF ~~ THEN REPLY #52150 /* ~С Рохмой всё в порядке, хотя она на грани потери своего отца.~ */ GOTO 10
END

IF ~~ THEN BEGIN 12 // from:
  SAY #52158 /* ~Галад! Это низко, Шаэль, даже для тебя. Моя дочь прожила всю свою жизнь без отца. Посмотрим, как она проживёт без матери...~ [BD52158] */
  IF ~~ THEN DO ~AddJournalEntry(60242,INFO)
ChangeSpecifics(Myself,HOSTILES4)
ChangeSpecifics("bdfamar1",HOSTILES4)
ChangeSpecifics("bdfamar2",HOSTILES4)
ActionOverride("bdfamar1",Enemy())
ActionOverride("bdfamar2",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 7.0 11.0
  SAY #58493 /* ~У тебя ужасно собственнический тон в голосе, друг. Может быть, Шаэль Корвин впустила ещё одного дурака в свои объятия?~ [BD58493] */
  IF ~~ THEN REPLY #58494 /* ~Она потрясающая женщина. Ты был дураком, что отпустил её.~ */ EXTERN ~BDCORWIJ~ 103
  IF ~~ THEN REPLY #58495 /* ~Это не твоё дело. Сейчас ты здесь чем-то занят, или просто весь день изводишь верных освободителей?~ */ GOTO 17
  IF ~~ THEN REPLY #58496 /* ~Если ты нарываешься на драку, ты очень близок к своей цели.~ */ EXTERN ~BDCORWIJ~ 103
END

IF ~~ THEN BEGIN 14 // from:
  SAY #58498 /* ~Это верно, тебе лучше идти. Пока я не сказал тебе, что действительно представляет из себя твоя новая леди.~ [BD58498] */
  IF ~~ THEN REPLY #58499 /* ~Что ты имеешь в виду?~ */ GOTO 15
  IF ~~ THEN REPLY #58500 /* ~Как будто я стану придавать вес словам человека, который отказался от своей самой важной обязанности в жизни.~ */ GOTO 15
  IF ~~ THEN REPLY #58501 /* ~Мы уходим. Тебе разумно было бы поступить так же.~ */ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1
  SAY #58502 /* ~Она выдвинула отличный фронт. Прямолинейная Шаэль, дочь вечно стойкого Адамара. Спорим, она не рассказывала тебе о днях своей молодости, пока гонялась за кем попало, чтобы создать им проблемы. Берегись. Она разрушит твою жизнь также, как и мою.~ [BD58502] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 104
END

IF ~~ THEN BEGIN 16 // from:
  SAY #67409 /* ~Вряд ли это будет в первый раз, не так ли, Шаэль? Но этот разговор окончен.~ [BD67409] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 7.3 13.1 14.2 16.0
  SAY #58507 /* ~У меня есть более важные дела, чем разговоры прямо сейчас. Сияющая Леди приказала нам подготовиться к атаке, как только она и Хефернаан закончат всё в замке.~ [BD58507] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 9.0 17.0
  SAY #58508 /* ~Уходи.~ [BD58508] */
  IF ~~ THEN DO ~AddJournalEntry(60241,INFO)
AddexperienceParty(6000)
ActionOverride("bdfamar1",EscapeArea())
ActionOverride("bdfamar2",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN DO ~AddJournalEntry(60241,INFO)
AddexperienceParty(6000)
SetGlobal("bd_famari_plot","bd4000",7)
ActionOverride("bdfamar1",EscapeArea())
ActionOverride("bdfamar2",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~  GlobalLT("bd_famari_plot","bd4000",5)
OR(2)
!IsValidForPartyDialogue("corwin")
!See("corwin")
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 19 // from:
  SAY #52213 /* ~Ну, что тебе нужно?~ [BD52213] */
  IF ~~ THEN REPLY #52214 /* ~Твоё имя для начала сойдёт.~ */ GOTO 20
  IF ~~ THEN REPLY #52215 /* ~Я бы хотел знать, сколько Сияющая Леди платит тебе за твою службу, наёмник.~ */ GOTO 22
  IF ~~ THEN REPLY #52216 /* ~Я хочу спасти твою душу от вечного проклятия. Ты слышал слово великого Латандера?~ */ GOTO 23
  IF ~~ THEN REPLY #52217 /* ~Мне ничего от тебя не надо.~ */ GOTO 25
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #52218 /* ~Сойдёт, если на этом и закончится. Меня зовут Бено Фамари. А теперь ступай. Ещё одна проповедь, поющая хвалу Сияющей Леди, и я клянусь, что пойду служить к Вотердипам.~ [BD52218] */
  IF ~~ THEN REPLY #52219 /* ~Я не освободитель.~ */ GOTO 21
  IF ~~ THEN REPLY #52220 /* ~Значит ты не из фанатиков Каэлар. Что ты делаешь у Сияющей Леди?~ */ GOTO 26
  IF ~~ THEN REPLY #52222 /* ~Ты предал бы Каэлар?~ */ GOTO 24
  IF ~~ THEN REPLY #52223 /* ~Тогда мне нужно распрощаться с тобой.~ */ GOTO 27
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #52224 /* ~Наёмник, тогда. Лучше чем освободитель, я думаю. Что ты хочешь?~ [BD52224] */
  IF ~~ THEN REPLY #52217 /* ~Мне ничего от тебя не надо.~ */ GOTO 25
  IF ~~ THEN REPLY #52225 /* ~Расскажи, сколько платит Сияющая Леди за твою службу.~ */ GOTO 22
  IF ~~ THEN REPLY #52226 /* ~Что ты думаешь о Каэлар?~ */ GOTO 26
  IF ~~ THEN REPLY #52227 /* ~То, чего я хочу, ты не можешь предоставить. Мне нужно идти.~ */ GOTO 27
END

IF ~~ THEN BEGIN 22 // from: 19.1 21.1
  SAY #52228 /* ~Больше, чем она платит, если бы я начал обсуждать частные дела с незнакомыми людьми. Прочь. Из-за тебя у меня костяшки пальцев начинают чесаться.~ [BD52228] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from: 19.2
  SAY #52229 /* ~Нет. Однако, я слышал, что кости ломаются у тех, кто пытается читать мне мораль. Иди своей дорогой, проповедник.~ [BD52229] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 20.2
  SAY #52230 /* ~На самом деле, нет. У меня были... проблемы... с некоторыми Пламенными Кулаками. Сомневаюсь, что они среди осаждающих замок, но бережёного бог бережёт. Теперь прошу меня извинить, мы уже перешли на личные темы.~ [BD52230] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 19.3 21.0
  SAY #52231 /* ~Тогда вам повезло. Прощайте, <PRO_SIRMAAM>.~ [BD52231] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 20.1 21.2
  SAY #52232 /* ~Она сумасшедшая, как напыщенный оратор, но она хорошо платит и вовремя. Я служил и худшим. Теперь, если простите, мы уже перешли на личные темы. Прощайте.~ [BD52232] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 20.3 21.3
  SAY #52233 /* ~Так и сделай.~ */
  IF ~~ THEN DO ~DisplayStringHead(Myself,52234)
~ EXIT
END
