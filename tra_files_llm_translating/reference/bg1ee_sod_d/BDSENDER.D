// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSENDER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSENDER~

IF ~  NumTimesTalkedTo(0)
GlobalLT("bd_210_status","global",2)
~ THEN BEGIN 0 // from:
  SAY #49482 /* ~Не думаю, что мы встречались раньше. Я - Сендерин. А это - мой сын, Мером.~ */
  IF ~~ THEN DO ~SetGlobal("bd_210_status","global",1)
~ EXTERN ~BDMEROME~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #49487 /* ~Меня зовут Сендерин. Мы с моим мужем, то есть, я - торговец лошадьми. Мы переправляли стадо лошадей с побережья на север, к покупателю, когда Освободительный поход напал на нас.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(1)
~ EXTERN ~BDMEROME~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #49494 /* ~Гордостью не насытишься. Когда мы вышли, у нас было много припасов - пока Освободительный поход не догнал нас.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(1)
~ EXTERN ~BDMEROME~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #49511 /* ~Мером! Следи за своим языком. Я тебя не так воспитывала. Фрэйр Тажик хороший человек. Он должен сохранить свою энергию на случай нападения Освободительного похода.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #49512 /* ~Мы просили священника форта Фрэйра Тажика помочь, но он отказал нам.~ */
  IF ~~ THEN EXTERN ~BDMEROME~ 3
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #49513 /* ~Если вы могли бы что-нибудь сделать для наших лошадей, <PRO_SIRMAAM>, мы были бы очень благодарны. Если нет... ну, я не удивлюсь.~ */
  IF ~~ THEN EXTERN ~BDMEROME~ 4
END

IF ~  NumTimesTalkedToGT(0)
OR(2)
Global("bd_210_status","global",1)
Global("bd_210_status","global",3)
~ THEN BEGIN 6 // from:
  SAY #49515 /* ~Ещё раз привет.~ */
  IF ~~ THEN REPLY #49516 /* ~Как поживаешь, Сендерин? У вас всё хорошо с Мером?~ */ EXTERN ~BDMEROME~ 5
  IF ~  Global("bd_210_status","global",1)
!Global("bd_210_tajik_help","global",2)
~ THEN REPLY #49517 /* ~Я всё ещё ищу способ помочь твоим лошадям. Как они себя чувствуют?~ */ GOTO 7
  IF ~  Global("bd_210_status","global",1)
Global("bd_210_tajik_help","global",1)
~ THEN REPLY #49518 /* ~Я разговаривал с Фрэйром Тажиком. К сожалению, я не смог убедить его помочь вам.~ */ GOTO 12
  IF ~  Global("bd_210_status","global",1)
Global("bd_210_tajik_help","global",2)
~ THEN REPLY #49519 /* ~Приходил ли Фрэйр Тажик и помог ли вашим лошадям?~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #49520 /* ~И снова прощайте.~ */ EXTERN ~BDJAHEIJ~ 26
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #49520 /* ~И снова прощайте.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #49521 /* ~Они изо всех сил борются со своей болезнью, но я не знаю, как долго они смогут продержаться.~ */
  IF ~~ THEN EXTERN ~BDMEROME~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #49523 /* ~Я понимаю. Подобные ситуации выявляют наши худшие стороны. Прощайте.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.5
  SAY #49524 /* ~Я не буду держать на тебя зла. Такая ситуация, как эта, выявляет худшие стороны у каждого.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #49531 /* ~Мером! Перестань доставать его. Простите его, милорд. Он ещё молод.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #49539 /* ~Лошади - это наша жизнь. Эта болезнь, которая их уничтожает, также уничтожает нас. Если они умрут... лучше не думать об этом. Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 6.2
  SAY #49540 /* ~Мы очень признательны за усилия.~ */
  IF ~~ THEN REPLY #49541 /* ~Не теряйте надежды. Я уж точно не буду. Я уверен, что Фрэйр придёт.~ */ EXTERN ~BDMEROME~ 8
  IF ~~ THEN REPLY #49542 /* ~Я просто хочу, чтобы усилия давали и результаты.~ */ EXTERN ~BDMEROME~ 10
  IF ~~ THEN REPLY #49543 /* ~Как и должны.~ */ EXTERN ~BDMEROME~ 9
END

IF ~~ THEN BEGIN 13 // from:
  SAY #49545 /* ~Не будь таким занудой, Мером. Не обращай на него внимания. Большое спасибо тебе за то, что по крайне мере пытался помочь нам. Это многое значит, больше, чем ты думаешь. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_210_status","global",2)
~ THEN BEGIN 14 // from:
  SAY #49548 /* ~Спасибо! Спасибо тебе огромное. Мне кажется, я должна тебя как-то вознаградить...~ */
  IF ~~ THEN REPLY #49549 /* ~Не за что. Я просто рад, что лошади снова здоровы. Теперь, если позволите, у меня есть другие дела.~ */ DO ~AddJournalEntry(61767,QUEST_DONE)
SetGlobal("bd_210_status","global",3)
SetNumTimesTalkedTo(1)
ActionOverride("bdmerome",SetNumTimesTalkedTo(1))
~ GOTO 22
  IF ~~ THEN REPLY #49550 /* ~Я всегда хотел иметь свою лошадь. Может быть, я мог бы купить одну из них, которую я помог спасти?~ */ DO ~SetGlobal("bd_210_status","global",3)
SetNumTimesTalkedTo(1)
ActionOverride("bdmerome",SetNumTimesTalkedTo(1))
~ GOTO 16
  IF ~~ THEN REPLY #49551 /* ~Какое совпадение. Я считаю точно также.~ */ DO ~SetGlobal("bd_210_status","global",3)
SetNumTimesTalkedTo(1)
ActionOverride("bdmerome",SetNumTimesTalkedTo(1))
~ GOTO 20
  IF ~~ THEN REPLY #49552 /* ~Сколько у вас золота?~ */ DO ~SetGlobal("bd_210_status","global",3)
SetNumTimesTalkedTo(1)
ActionOverride("bdmerome",SetNumTimesTalkedTo(1))
~ GOTO 20
END

IF ~~ THEN BEGIN 15 // from: 6.3
  SAY #49553 /* ~Да, он помог. Тарт и Бресс чувствуют себя намного лучше. Надеюсь, что всё это скоро закончится и они снова смогут пастись. Спасибо тебе огромное. Мне кажется, я должна тебя как-то отблагодарить... ~ */
  IF ~~ THEN REPLY #49549 /* ~Не за что. Я просто рад, что лошади снова здоровы. Теперь, если позволите, у меня есть другие дела.~ */ DO ~SetGlobal("bd_210_status","global",3)
SetNumTimesTalkedTo(1)
ActionOverride("bdmerome",SetNumTimesTalkedTo(1))
~ GOTO 22
  IF ~~ THEN REPLY #49550 /* ~Я всегда хотел иметь свою лошадь. Может быть, я мог бы купить одну из них, которую я помог спасти?~ */ DO ~SetGlobal("bd_210_status","global",3)
SetNumTimesTalkedTo(1)
ActionOverride("bdmerome",SetNumTimesTalkedTo(1))
~ GOTO 16
  IF ~~ THEN REPLY #49551 /* ~Какое совпадение. Я считаю точно также.~ */ DO ~SetGlobal("bd_210_status","global",3)
SetNumTimesTalkedTo(1)
ActionOverride("bdmerome",SetNumTimesTalkedTo(1))
~ GOTO 20
  IF ~~ THEN REPLY #49552 /* ~Сколько у вас золота?~ */ DO ~SetGlobal("bd_210_status","global",3)
SetNumTimesTalkedTo(1)
ActionOverride("bdmerome",SetNumTimesTalkedTo(1))
~ GOTO 20
END

IF ~~ THEN BEGIN 16 // from: 14.1 15.1 20.0
  SAY #49558 /* ~Ты хочешь... ЕЗДИТЬ на них?~ */
  IF ~  !IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDMEROME~ 11
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 0
END

IF ~~ THEN BEGIN 17 // from:
  SAY #49564 /* ~Ездить на лошади для еды? Какое отвратительное понятие.~ */
  IF ~~ THEN EXTERN ~BDMEROME~ 12
END

IF ~~ THEN BEGIN 18 // from:
  SAY #49565 /* ~Я бы не хотела есть больную лошадь. А ты? Или ту, на которой уже ездили, если подумать. Это было бы антисанитарийно.~ */
  IF ~~ THEN EXTERN ~BDMEROME~ 12
END

IF ~~ THEN BEGIN 19 // from:
  SAY #49567 /* ~Золото, это здорово, <CHARNAME>, но мы оставим лошадей. Вот, возьми вместо этого этот шлем в знак благодарности. Спасибо ещё раз тебе за помощь. Ты спас наши жизни. Я этого не забуду. Прощай.~ */
  IF ~~ THEN DO ~AddJournalEntry(61768,QUEST_DONE)
GiveItemCreate("bdhelm07",LastTalkedToBy,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 14.2 14.3 15.2 15.3
  SAY #49569 /* ~Освободительный поход забрал всё наше золото вместе с лошадьми, поэтому нам нечего предложить тебе. Может быть, ты заинтересован купить Тарта или Бресса? Разумеется, с очень щедрой скидкой.~ */
  IF ~~ THEN REPLY #49570 /* ~Должен признаться, свой собственный конь сделает мои путешествия менее тяжёлыми.~ */ GOTO 16
  IF ~~ THEN REPLY #49571 /* ~Мне мало пользы от лошади.~ */ GOTO 21
  IF ~~ THEN REPLY #49572 /* ~Ты хочешь, чтобы я дал тебе денег? Я думаю, ты неправильно понимаешь, как нужно благодарить, полуэльфийка.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.1 20.2
  SAY #49573 /* ~Вот, возьми тогда этот шлем. Он принадлежал моему мужу, и это самая ценная вещь, которая у меня есть. Если не будешь носить его, то за него можно получить хорошую сумму на любом более нормальном рынке.~ */
  IF ~~ THEN DO ~AddJournalEntry(61768,QUEST_DONE)
GiveItemCreate("bdhelm07",LastTalkedToBy,0,0,0)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 14.0 15.0 21.0
  SAY #49574 /* ~Спасибо тебе за помощь. Ты спас наши жизни. Мы никогда этого не забудем. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_210_status","global",2)
~ THEN BEGIN 23 // from:
  SAY #49577 /* ~Как ты, <CHARNAME>? Всё хорошо?~ */
  IF ~~ THEN REPLY #49578 /* ~Я надеюсь, что ситуация с Освободительным походом будет решена в короткие сроки.~ */ DO ~SetGlobal("bd_210_status","global",5)
~ GOTO 26
  IF ~~ THEN REPLY #49579 /* ~Так хорошо, как и следовало ожидать. Что совсем не хорошо, но жизнь продолжается.~ */ DO ~SetGlobal("bd_210_status","global",5)
~ GOTO 24
  IF ~~ THEN REPLY #49580 /* ~Будет значительно лучше, когда я перестану разговаривать с тобой.~ */ DO ~SetGlobal("bd_210_status","global",5)
~ GOTO 27
END

IF ~~ THEN BEGIN 24 // from: 23.1 28.1
  SAY #49581 /* ~Так и есть. Ещё раз спасибо за помощь с лошадьми.~ */
  IF ~~ THEN EXTERN ~BDMEROME~ 13
END

IF ~~ THEN BEGIN 25 // from:
  SAY #49583 /* ~Извините нас. Нам нужно отдохнуть и пищу переварить. Всего хорошего.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 23.0 28.0
  SAY #49584 /* ~Я уверена, что так и будет. Ещё раз спасибо за помощь с Тартом и Бресс.~ */
  IF ~~ THEN EXTERN ~BDMEROME~ 13
END

IF ~~ THEN BEGIN 27 // from: 23.2 28.2
  SAY #49585 /* ~Тогда не будем тебя задерживать. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #49587 /* ~Мером! Где ты научился таким манерам? Пожалуйста, прости его, <CHARNAME>. Как ты? Всё хорошо?~ */
  IF ~~ THEN REPLY #49578 /* ~Я надеюсь, что ситуация с Освободительным походом будет решена в короткие сроки.~ */ GOTO 26
  IF ~~ THEN REPLY #49579 /* ~Так хорошо, как и следовало ожидать. Что совсем не хорошо, но жизнь продолжается.~ */ GOTO 24
  IF ~~ THEN REPLY #49580 /* ~Будет значительно лучше, когда я перестану разговаривать с тобой.~ */ GOTO 27
END
