// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDSSEN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDSSEN~

IF ~  Global("bd_sentry_pass","bd4000",0)
~ THEN BEGIN 0 // from:
  SAY #44044 /* ~Стоять! Друг или враг?~ */
  IF ~~ THEN REPLY #44046 /* ~Откуда мне знать? Мы даже не встречались.~ */ DO ~SetGlobal("bd_sentry_pass","bd4000",1)
~ GOTO 2
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #44047 /* ~Я держу в своих руках печать Каэлар Аргент. Как ты думаешь?~ */ DO ~SetGlobal("bd_sentry_pass","bd4000",1)
~ GOTO 4
  IF ~  HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #58827 /* ~Вы не узнаёшь униформу освободителей прямо у тебя перед глазами?~ */ DO ~SetGlobal("bd_sentry_pass","bd4000",1)
~ GOTO 8
  IF ~  OR(2)
Class(Player1,FIGHTER_ALL)
CheckStatGT(Player1,14,CHR)
~ THEN REPLY #44048 /* ~Хорошо иметь такого друга, как я, а не врага, которого ты точно не пожелаешь.~ */ DO ~SetGlobal("bd_sentry_pass","bd4000",1)
~ GOTO 1
  IF ~  !Class(Player1,FIGHTER_ALL)
CheckStatLT(Player1,15,CHR)
~ THEN REPLY #44048 /* ~Хорошо иметь такого друга, как я, а не врага, которого ты точно не пожелаешь.~ */ DO ~SetGlobal("bd_sentry_pass","bd4000",1)
~ GOTO 2
  IF ~~ THEN REPLY #60183 /* ~Просто прохожий, не более того. За сим я удаляюсь.~ */ DO ~SetGlobal("bd_sentry_pass","bd4000",1)
~ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #44049 /* ~Угрозы не страшны тем, кто стоит в свете Каэлар. Что тебе здесь нужно?~ */
  IF ~~ THEN REPLY #44050 /* ~Я хочу попасть в Драконье Копьё.~ */ GOTO 2
  IF ~~ THEN REPLY #58561 /* ~Я должен поговорить с Каэлар Аргент по очень серьёзному вопросу.~ */ GOTO 2
  IF ~~ THEN REPLY #44052 /* ~Я просто проходил мимо, и буду так делать впредь, если ты не против. Всего хорошего.~ */ GOTO 6
END

IF ~  Global("bd_sentry_pass","bd4000",1)
~ THEN BEGIN 2 // from: 0.0 0.4 1.0 1.1
  SAY #44054 /* ~Никто, кроме тех, кто ходит в свете Сияющей Леди, не может пройти тут. У тебя есть печать Каэлар?~ */
  IF ~~ THEN REPLY #44055 /* ~Нет, пока нет. Я хочу сражаться под её знаменем - я так понимаю, что её Освободительный поход приветствует новобранцев?~ */ GOTO 3
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #44056 /* ~Не бойся, друг мой. Я тоже хожу в свете. Когда она нашла меня, я был потерянной душой, лишённый надежды. Она вырастила меня. Я изменился. Теперь я хочу ничего, кроме как служить ей, независимо от того, как она посчитает нужным.~ */ GOTO 4
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #44057 /* ~Есть. Я всегда ношу её с собой. Вот, видишь?~ */ GOTO 4
  IF ~  HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #58828 /* ~Нет, но, как ты можешь видеть, я ношу цвета Каэлар. Я один из вас.~ */ GOTO 8
  IF ~~ THEN REPLY #58562 /* ~Посторонись. Я должен поговорить с Каэлар Аргент по очень серьёзному вопросу.~ */ GOTO 9
  IF ~~ THEN REPLY #44058 /* ~Отойди в сторону или затушу твой свет точно так же, как и твоей еретички госпожи!~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #65491 /* ~Сияющая Леди принимает всех, кто считает её дело своим собственным, но я не могу позволить вам войти. Вы не первые наши враги, которые пытаются войти в замок под видом верующих.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.1 2.1 2.2 7.0
  SAY #44060 /* ~Прости меня, милорд. Я не знал, что ты один из наших. Пожалуйста, проходи. Пусть свет Каэлар всегда сияет над тобой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sentry_pass","bd4000",4)
AddJournalEntry(59787,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.5 3.0 9.3 10.0 10.2 10.4 11.1 11.4 11.6
  SAY #44067 /* ~Без печати Каэлар, ты не пройдёшь. Уходи!~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_sentry_journal","locals",0)
~ THEN DO ~SetGlobal("bd_sentry_journal","locals",1)
AddJournalEntry(59786,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5 1.2
  SAY #58829 /* ~Тогда иди своей дорогой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 8.0
  SAY #58564 /* ~Значит, ты слуга Леди?~ */
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #58565 /* ~Конечно. Посмотри, у меня печать Каэлар.~ */ GOTO 4
  IF ~  !IsValidForPartyDialogue("safana")
~ THEN REPLY #58566 /* ~Вряд ли бы я стоял здесь и говорил с тобой, будь это не так, правда?~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("safana")
~ THEN REPLY #58566 /* ~Вряд ли бы я стоял здесь и говорил с тобой, будь это не так, правда?~ */ EXTERN ~BDSAFANJ~ 92
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #58567 /* ~Нет, я из коалиции. Я просто решил побродить здесь и совершить экскурсию в Замок Драконьего Копья. КОНЕЧНО я за Освободительный поход! И я должен немедленно поговорить с Каэлар. Дай мне пройти сейчас же.~ */ GOTO 10
  IF ~  !IsValidForPartyDialogue("rasaad")
~ THEN REPLY #58568 /* ~Не задавай глупых вопросов.~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN REPLY #58568 /* ~Не задавай глупых вопросов.~ */ EXTERN ~BDRASAAJ~ 39
END

IF ~~ THEN BEGIN 8 // from: 0.2 2.3
  SAY #58831 /* ~Я узнаю твою униформу, но не узнаю твоего лица. Ты будешь не первым. Многие из наших врагов уже пытались пройти в замок под видом верующих.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 2.4 7.1 7.4
  SAY #58570 /* ~Ты не пройдешь без печати Каэлар. Скажи мне, какое у тебя здесь дело.~ */
  IF ~~ THEN REPLY #58571 /* ~У меня очень важное сообщение для Сияющей Леди.~ */ GOTO 10
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #58572 /* ~Враг планирует напасть на нас в ближайшее время. У меня есть жизненно важная информация об их стратегии, которую я должен сообщить Каэлар.~ */ GOTO 11
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #58572 /* ~Враг планирует напасть на нас в ближайшее время. У меня есть жизненно важная информация об их стратегии, которую я должен сообщить Каэлар.~ */ GOTO 10
  IF ~~ THEN REPLY #58573 /* ~Моё дело - не твоё дело. Дай мне пройти или тебе будет хуже.~ */ GOTO 5
END

IF ~~ THEN BEGIN 10 // from: 7.3 9.0 9.2
  SAY #58574 /* ~Скажи мне, что ты хотел сообщить Каэлар. Я прослежу, чтобы ей передали.~ */
  IF ~~ THEN REPLY #58575 /* ~При всём уважении, это конфиденциальная информация, только для Сияющей Леди.~ */ GOTO 5
  IF ~  !IsValidForPartyDialogue("glint")
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #58576 /* ~Рассказать простому охраннику подробности плана атаки на Драконье Копьё? Ты думаешь, я сошел с ума?~ */ GOTO 11
  IF ~  !IsValidForPartyDialogue("glint")
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #58576 /* ~Рассказать простому охраннику подробности плана атаки на Драконье Копьё? Ты думаешь, я сошел с ума?~ */ GOTO 5
  IF ~  IsValidForPartyDialogue("glint")
~ THEN REPLY #58576 /* ~Рассказать простому охраннику подробности плана атаки на Драконье Копьё? Ты думаешь, я сошел с ума?~ */ EXTERN ~BDGLINTJ~ 94
  IF ~~ THEN REPLY #58577 /* ~Ты предлагаешь доверить охраннику жизненно важные сведения? Это неприемлемо.~ */ GOTO 5
END

IF ~~ THEN BEGIN 11 // from: 9.1 10.1
  SAY #58578 /* ~Если бы у наших врагов хватило смелости атаковать, они бы сделали это, пока Каэлар бродила по Когтям Тролля.~ */
  IF ~  !IsValidForPartyDialogue("rasaad")
OR(2)
CheckStatGT(Player1,17,STR)
CheckStatGT(Player1,17,CON)
~ THEN REPLY #58579 /* ~Ты видишь, как я устал от битвы? Ты видишь мои шрамы и старые раны? Я солдат. Освободитель. Я знаю больше об этих вопросах, чем ты думаешь, и я должен поговорить об этом с Каэлар.~ */ GOTO 12
  IF ~  !IsValidForPartyDialogue("rasaad")
CheckStatLT(Player1,18,STR)
CheckStatLT(Player1,18,CON)
~ THEN REPLY #58579 /* ~Ты видишь, как я устал от битвы? Ты видишь мои шрамы и старые раны? Я солдат. Освободитель. Я знаю больше об этих вопросах, чем ты думаешь, и я должен поговорить об этом с Каэлар.~ */ GOTO 5
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN REPLY #58579 /* ~Ты видишь, как я устал от битвы? Ты видишь мои шрамы и старые раны? Я солдат. Освободитель. Я знаю больше об этих вопросах, чем ты думаешь, и я должен поговорить об этом с Каэлар.~ */ EXTERN ~BDRASAAJ~ 39
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #58580 /* ~Времена меняются. Они считают, что приобрели стратегическое преимущество. К счастью, боги улыбнулись мне - я узнал их план. Я должен сообщить об этом Каэлар, и немедленно.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,18,CHR)
~ THEN REPLY #58580 /* ~Времена меняются. Они считают, что приобрели стратегическое преимущество. К счастью, боги улыбнулись мне - я узнал их план. Я должен сообщить об этом Каэлар, и немедленно.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #58581 /* ~Теперь среди наших врагов герой Врат Балдура - он ближе, чем ты можешь себе представить. Дай мне пройти, чтобы я мог рассказать Сияющей Леди об угрозе.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #58581 /* ~Теперь среди наших врагов герой Врат Балдура - он ближе, чем ты можешь себе представить. Дай мне пройти, чтобы я мог рассказать Сияющей Леди об угрозе.~ */ GOTO 5
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.3 11.5
  SAY #58583 /* ~Хмм. Вот, возьми эту печать. Она позволит тебе пройти свободно. Апартаменты Леди находятся в западной башне замка. Иди к ней быстрее, пока неверующие не собрали свои силы.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sentry_pass","bd4000",3)
AddJournalEntry(59787,QUEST_DONE)
GiveItemCreate("BDMISC04",LastTalkedToBy(Myself),1,0,0)
~ EXIT
END

IF ~  GlobalGT("bd_sentry_pass","bd4000",2)
~ THEN BEGIN 13 // from:
  SAY #70438 /* ~Пусть свет Каэлар сияет в тебе всегда~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sentry_pass","bd4000",3)
~ THEN BEGIN 14 // from:
  SAY #58610 /* ~Ты поговорил с Сияющей Леди?~ */
  IF ~~ THEN REPLY #58611 /* ~Нет, но я говорил кое с кем из наших людей внутри. Она получит моё сообщение, я в этом уверен.~ */ DO ~SetGlobal("bd_sentry_pass","bd4000",4)
~ GOTO 15
  IF ~~ THEN REPLY #58612 /* ~Да. Она хорошо осведомлена о предстоящем.~ */ DO ~SetGlobal("bd_sentry_pass","bd4000",4)
~ GOTO 15
  IF ~~ THEN REPLY #58613 /* ~К сожалению, нет. Но я обещаю, что в конце концов это сделаю.~ */ DO ~SetGlobal("bd_sentry_pass","bd4000",4)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1 14.2
  SAY #58614 /* ~Пусть она продолжает улыбаться тебе, друг.~ */
  IF ~~ THEN EXIT
END
