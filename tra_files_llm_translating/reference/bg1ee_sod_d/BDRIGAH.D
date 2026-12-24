// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDRIGAH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDRIGAH~

IF ~  GlobalGT("BD_GATE_ATTACK","BD5000",0)
Global("BD_SDD330","BD5000",0)
~ THEN BEGIN 0 // from:
  SAY #52483 /* ~Стой, где стоишь. Я хорошо знаю, как использовать свой меч и клянусь защищать Джуланн.~ [BD52483] */
  IF ~~ THEN REPLY #52484 /* ~Не бойся, друг... к тебе у меня нет претензий. Я <CHARNAME>. Кто ты?~ */ DO ~SetGlobal("BD_SDD330","BD5000",1)
~ EXTERN ~BDJULANN~ 1
  IF ~~ THEN REPLY #52485 /* ~Полегче, здоровяк. Я не хочу навредить, кем бы ты ни был. Но ещё меньше я хочу, чтобы ты навредил мне.~ */ DO ~SetGlobal("BD_SDD330","BD5000",1)
~ EXTERN ~BDJULANN~ 1
  IF ~~ THEN REPLY #52486 /* ~Поднимешь меч на меня и твоя жизнь закончится, незнакомец.~ */ DO ~SetGlobal("BD_SDD330","BD5000",1)
~ EXTERN ~BDJULANN~ 1
END

IF ~  Global("BD_GATE_ATTACK","BD5000",0)
Global("BD_SDD330","BD5000",0)
~ THEN BEGIN 1 // from:
  SAY #58207 /* ~Стой там, где стоишь. Я прекрасно знаю, как использовать меч, и сделаю всё, что должен, чтобы защитить свою ведьму.~ [BD58207] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD330","BD5000",1)
~ EXTERN ~BDJULANN~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58217 /* ~Я её телохранитель, а она моя ведьма. Я буду защищать её ценой своей жизни.~ [BD58217] */
  IF ~~ THEN EXTERN ~BDJULANN~ 9
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 67
END

IF ~~ THEN BEGIN 3 // from:
  SAY #58227 /* ~Если у тебя нет к нам дела, я предлагаю тебе идти своей дорогой.~ [BD58227] */
  IF ~  IsValidForPartyDialogue("Voghiln")
OR(4)
IsValidForPartyDialogue("Minsc")
IsValidForPartyDialogue("Dynaheir")
BeenInParty("Minsc")
BeenInParty("Dynaheir")
~ THEN REPLY #58228 /* ~Я не хочу совать нос не в своё дело, но ты ведь из Рашемена? У меня есть друзья, которые родом оттуда.~ */ EXTERN ~BDVOGHIJ~ 15
  IF ~  !IsValidForPartyDialogue("Voghiln")
OR(4)
IsValidForPartyDialogue("Minsc")
IsValidForPartyDialogue("Dynaheir")
BeenInParty("Minsc")
BeenInParty("Dynaheir")
~ THEN REPLY #58228 /* ~Я не хочу совать нос не в своё дело, но ты ведь из Рашемена? У меня есть друзья, которые родом оттуда.~ */ EXTERN ~BDJULANN~ 10
  IF ~  IsValidForPartyDialogue("Voghiln")
OR(2)
IsValidForPartyDialogue("Minsc")
BeenInParty("Minsc")
~ THEN REPLY #58229 /* ~Ты ведь выполняешь дажемму, не так ли? Мой друг Минск был в таком путешествии, когда я его встретил.~ */ EXTERN ~BDVOGHIJ~ 15
  IF ~  !IsValidForPartyDialogue("Voghiln")
OR(2)
IsValidForPartyDialogue("Minsc")
BeenInParty("Minsc")
~ THEN REPLY #58229 /* ~Ты ведь выполняешь дажемму, не так ли? Мой друг Минск был в таком путешествии, когда я его встретил.~ */ EXTERN ~BDJULANN~ 10
  IF ~~ THEN REPLY #70074 /* ~Вы не выглядите, как освободители. Должен предупредить вас, что этот район небезопасен для обычных паломников и путешественников.~ */ GOTO 5
  IF ~~ THEN REPLY #58230 /* ~Дела нет. Я пойду.~ */ GOTO 4
END

IF ~  Global("BD_SDD330_OVER","BD5000",1)
~ THEN BEGIN 4 // from: 3.5
  SAY #58234 /* ~Пусть твоя рука будет сильной.~ [BD58234] */
  IF ~~ THEN EXIT
  IF ~  Global("BD_SDD330_OVER","BD5000",0)
!IsValidForPartyDialogue("Minsc")
!IsValidForPartyDialogue("Dynaheir")
!BeenInParty("Minsc")
!BeenInParty("Dynaheir")
~ THEN DO ~SetGlobal("BD_SDD330_OVER","BD5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.4 7.4
  SAY #70075 /* ~Я покажу свою важность. Слабая рука может сильно ударить.~ [BD58234] */
  IF ~~ THEN EXIT
  IF ~  Global("BD_SDD330_OVER","BD5000",0)
!IsValidForPartyDialogue("Minsc")
!IsValidForPartyDialogue("Dynaheir")
!BeenInParty("Minsc")
!BeenInParty("Dynaheir")
~ THEN DO ~SetGlobal("BD_SDD330_OVER","BD5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #52498 /* ~Я хотел бы поговорить с братом из ложи. Когда он вернётся к тебе, приведи его ко мне, умоляю тебя.~ [BD52498] */
  IF ~~ THEN DO ~AddJournalEntry(61900,QUEST)
~ EXIT
END

IF ~  Global("BD_SDD330","BD5000",1)
Global("BD_MINSC_TALKED","BD5000",0)
~ THEN BEGIN 7 // from:
  SAY #52546 /* ~Соблюдай дистанцию. Моя ведьма доверяет незнакомцам... а я более осторожен.~ [BD52546] */
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #52547 /* ~Разумный подход, но, уверяю, я не причиню вам вреда.~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #52547 /* ~Разумный подход, но, уверяю, я не причиню вам вреда.~ */ GOTO 10
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #52548 /* ~Это благоразумно, что наводит меня на мысль, почему ты говоришь это. Мой друг-берсерк, Минск, никогда бы не сказал так.~ */ GOTO 8
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #52548 /* ~Это благоразумно, что наводит меня на мысль, почему ты говоришь это. Мой друг-берсерк, Минск, никогда бы не сказал так.~ */ GOTO 10
  IF ~~ THEN REPLY #70074 /* ~Вы не выглядите, как освободители. Должен предупредить вас, что этот район небезопасен для обычных паломников и путешественников.~ */ GOTO 5
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #52549 /* ~Я тоже тебе не доверяю.~ */ GOTO 9
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #52549 /* ~Я тоже тебе не доверяю.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #62584 /* ~Некоторые любят ярость. Они готовы выпустить монстра при любом удобном случае. Другие используют это с умом. Я стараюсь быть в числе вторых.~ [BD62584] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0 7.5
  SAY #52550 /* ~Тогда ты понимаешь меня.~ [BD52550] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.1 7.3 7.6
  SAY #52550 /* ~Тогда ты понимаешь меня.~ [BD52550] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 71
END

IF ~~ THEN BEGIN 11 // from:
  SAY #52552 /* ~Согласен. Я уже слишком давно не видел свой народ.~ [BD52552] */
  IF ~~ THEN REPLY #52553 /* ~Как давно ты выполяешь свою дажемму?~ */ GOTO 12
  IF ~~ THEN REPLY #52554 /* ~Если хочешь пообщаться с Минском, то устраивайся поудобнее. Чтобы понять его, потребуется некоторое время.~ */ GOTO 14
  IF ~~ THEN REPLY #52555 /* ~Говори с Минском, если хочешь, но только быстро. У нас есть важные дела.~ */ GOTO 16
END

IF ~~ THEN BEGIN 12 // from: 11.0 15.0
  SAY #52556 /* ~Слишком долго. Когда я покинул место своего рождения, я жаждал увидеть новые земли, повстречать новые народы. Года шли, и я ни разу не возвращался домой.~ [BD52556] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 73
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDMINSCJ~ 72
END

IF ~~ THEN BEGIN 13 // from:
  SAY #52559 /* ~У меня нет «Бу», какое бы это ни было существо. Но у меня есть ведьма. О да. У меня есть ведьма.~ [BD52559] */
  IF ~~ THEN REPLY #52560 /* ~Похоже, тебе есть что рассказать.~ */ GOTO 14
  IF ~~ THEN REPLY #52561 /* ~Тебе с Минском есть что обсудить.~ */ GOTO 16
  IF ~~ THEN REPLY #52562 /* ~Возможно, мы ещё поговорим. Но сейчас, нам нужно продолжить свой путь.~ */ GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 11.1 13.0
  SAY #52563 /* ~Понять твоего друга берсерка не труднее, чем мою ведьму, Джуланн. У неё незаурядный ум.~ [BD52563] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 75
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDMINSCJ~ 74
END

IF ~~ THEN BEGIN 15 // from:
  SAY #52566 /* ~Я думал, что научусь у своей ведьмы... что она направит меня, пока я защищаю её. Но каждый день более запутанный, чем предыдущий.~ [BD52566] */
  IF ~~ THEN REPLY #52553 /* ~Как давно ты выполяешь свою дажемму?~ */ GOTO 12
  IF ~~ THEN REPLY #62585 /* ~Если ты думаешь, что разговор с Минском поможет что-то распутать, тебе стоит подумать ещё раз.~ */ GOTO 16
  IF ~~ THEN REPLY #62586 /* ~У нас нет времени на пустую болтовню. Нам пора идти.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 11.2 13.1 15.1
  SAY #52567 /* ~Я хочу больше, чем общение с ним. Я надеялся на его совет. В течение многих лет я следовал каждому приказу Джуланн, потакал каждому её капризу, даже когда мы всё дальше и дальше отдалялись от дома.~ [BD52567] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 13.2 15.2
  SAY #52568 /* ~Постой! Я не просто хочу пообщаться с твоим берсерком... я ищу его совета. В течение многих лет я следовал каждому капризу Джуланн, выполняя все её приказы. В течение многих лет, мы всё дальше и дальше отдалялись от Рашемена.~ [BD52568] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 16.0 17.0
  SAY #52570 /* ~Я уже потерял надежду увидеть снова свою родину. Как тебе это удаётся, брат Минск? Как ты терпишь произвольные капризы твоей ведьмы?~ [BD52570] */
  IF ~~ THEN REPLY #52571 /* ~Боюсь, ты не получишь помощи в этом от Минска, Ригах. Он до глубины души предан Динахейр.~ */ GOTO 19
  IF ~~ THEN REPLY #52572 /* ~Ты должен знать, Ригах, что когда речь о знакомых мне рашеми, то Дайнахейр, безусловно, более вменяемая.~ */ GOTO 19
  IF ~~ THEN REPLY #52573 /* ~Бессмысленное усилие. Динахейр настолько же предсказуема, как и горы.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.1 18.2
  SAY #52574 /* ~Это возможно? Неужели не все ведьмы такие же бешеные и неудержимые, как моя?~ [BD52574] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 77
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDMINSCJ~ 76
END

IF ~~ THEN BEGIN 20 // from:
  SAY #52577 /* ~Я... я понимаю. Тогда я совсем один.~ [BD52577] */
  IF ~  CheckStatGT(Player1,13,INT)
~ THEN REPLY #52578 /* ~Неправда. Без тебя, Ригах, Джуланн точно бы заблудилась. Ты единственная стабильность в её жизни.~ */ GOTO 21
  IF ~  CheckStatLT(Player1,14,INT)
~ THEN REPLY #52578 /* ~Неправда. Без тебя, Ригах, Джуланн точно бы заблудилась. Ты единственная стабильность в её жизни.~ */ GOTO 24
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #52579 /* ~Ты не один, Ригах. Мудрость и сила твоей ложи стоят за тобой. Тебе дали эту дажемму, потому что ты лучше всего подходишь для защиты Джуланн. Гордись этим.~ */ GOTO 21
  IF ~~ THEN REPLY #52581 /* ~Да, так и есть. Продолжай слепо следовать за своей ведьмой, и всё будет только хуже.~ */ GOTO 23
  IF ~~ THEN REPLY #52582 /* ~У меня нет времени на твоё жалкое нытьё. Разберись с этим и продолжай свою жизнь.~ */ GOTO 25
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.2
  SAY #52583 /* ~Это лишь одна точка зрения.~ [BD52583] */
  IF ~~ THEN REPLY #52584 /* ~Ты защитник Джуланн. Она не продержалась бы и часа без твоего присмотра. Она нуждается в тебе... в твоей мудрости, в твоих умениях и, прежде всего, в твоём терпении.~ */ GOTO 22
  IF ~~ THEN REPLY #62587 /* ~Да, такой мудрый и честный человек, как ты, Ригах, должен смотреть на них.~ */ GOTO 22
  IF ~~ THEN REPLY #62588 /* ~Смотрите на них, как хочешь. Мне то что.~ */ GOTO 25
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1 23.1
  SAY #52585 /* ~Ты говоришь правду. Я оберегаю Джуланн. Пока она на этом свете, я защищу её. Спасибо тебе. Ты развеял<PRO_HIMHER> туман с моего разума.~ [BD52585] */
  IF ~~ THEN DO ~SetGlobal("BD_MINSC_TALKED","BD5000",1)
SetGlobal("BD_ENCOURAGE_RIGAH","BD5000",1)
AddJournalEntry(61904,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.3
  SAY #52586 /* ~О чём ты говоришь?~ [BD52586] */
  IF ~~ THEN REPLY #52587 /* ~Джуланн ведёт тебя по ложному пути. Будешь следовать за ней и твоя дажемма будет длиться вечно. Ты больше никогда не увидишь свой дом, пока она жива.~ */ GOTO 24
  IF ~~ THEN REPLY #62589 /* ~Послушай, Ригах: жизнь с Джуланн никогда не будет лёгкой, но честная жизнь редко такой бывает. Ты ей нужен. Она пропадёт без твоего руководства и защиты. Соберись с силами и двигайся вперед.~ */ GOTO 22
  IF ~~ THEN REPLY #62590 /* ~Разберись сам. У меня есть дела поважнее, чем водить тебя за руку.~ */ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 20.1 23.0
  SAY #52588 /* ~Возможно, ты прав<PRO_HIMHER>. Я должен смириться с этой жизнью. У меня не будет другой.~ [BD52588] */
  IF ~~ THEN DO ~SetGlobal("BD_MINSC_TALKED","BD5000",1)
SetGlobal("BD_DISCOURAGE_RIGAH","BD5000",1)
AddJournalEntry(61905,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 20.4 21.2 23.2
  SAY #52589 /* ~Конечно. Извиняюсь за то, что отнял у тебя столько времени.~ [BD52589] */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_SDD330","BD5000",1)
Global("BD_MINSC_TALKED","BD5000",1)
~ THEN BEGIN 26 // from:
  SAY #52647 /* ~Благодаря тебе, мне теперь есть о чём подумать. Я хотел бы побыть один, чтобы обдумать твои слова.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #52600 /* ~Ты позволил своей ведьме пасть? Позор. Ты должен сделать всё возможное, чтобы вернуть её к жизни.~ [BD52600] */
  IF ~~ THEN EXTERN ~BDJULANN~ 35
END

IF ~~ THEN BEGIN 28 // from:
  SAY #52605 /* ~Согласен. Это разумное решение.~ [BD52605] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #52622 /* ~Джуланн, ты должна доверять этому. Другая ведьма и её берсерк доверяют, как и я.~ [BD52622] */
  IF ~~ THEN EXTERN ~BDJULANN~ 40
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 78
END

IF ~~ THEN BEGIN 30 // from:
  SAY #52631 /* ~Если таково ваше желание, госпожа.~ [BD52631] */
  IF ~~ THEN EXTERN ~BDJULANN~ 42
END

IF ~~ THEN BEGIN 31 // from:
  SAY #52634 /* ~Да. Да, теперь я вижу. Её безумие стало неконтролируемым.~ [BD52634] */
  IF ~~ THEN EXTERN ~BDJULANN~ 43
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 84
END

IF ~  Global("BD_SDD330","BD5000",2)
Dead("BDJULANN")
~ THEN BEGIN 32 // from:
  SAY #52648 /* ~Что я наделал?.. Как я стал таким... таким монстром?~ [BD52648] */
  IF ~~ THEN REPLY #52649 /* ~Ты не монстр, Ригах. Ты удержал Джуланн от уничтожения бесчисленных жизней на службе освободительного похода.~ */ GOTO 33
  IF ~~ THEN REPLY #52650 /* ~Единственным монстром здесь была Джуланн. Она получила по заслугам, и теперь ты тоже... можешь наконец вернуться домой.~ */ GOTO 33
  IF ~~ THEN REPLY #52651 /* ~Требуется смелость сделать то, что было сделано. Ты это показал здесь сегодня. Я уважаю это.~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0 32.1 32.2
  SAY #52652 /* ~Возможно... возможно ты прав<PRO_HIMHER>. Я вернусь в Рашемен и признаюсь в своих поступках. Ложа определит мне моё наказание.~ [BD52652] */
  IF ~~ THEN GOTO 34
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 80
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #52654 /* ~Ты помогал<PRO_HIMHER> мне, когда я был в смятении. Вот, возьми это как символ моей благодарности. Я думаю, что мне это больше не понадобится.~ [BD52654] */
  IF ~~ THEN DO ~GiveItem("bdsw2h01",Player1)
EscapeAreaObject("door01")
~ EXIT
END
