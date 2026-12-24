// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RAHVIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RAHVIN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19800 /* ~Довольно странное место для встречи с кем-то из живых представителей солнечных миров. Мне любопытно, почему ты здесь. Могу ли предположить, что у тебя есть что-то общее с человеком по имени Саревок Анчев?~ */
  IF ~~ THEN REPLY #19803 /* ~Я не имею ничего общего с Саревоком! Он мерзкий тип, заслуживающий только смерти.~ */ GOTO 3
  IF ~~ THEN REPLY #19804 /* ~Я служу Саревоку.~ */ GOTO 2
  IF ~~ THEN REPLY #19805 /* ~Тебя не касается, кто я и почему я здесь!~ */ GOTO 1
  IF ~~ THEN REPLY #19806 /* ~Прежде, чем я скажу что-нибудь, может, ты сам сообщишь, кто ты такой?~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #19807 /* ~Ты ошибаешься. Нас это очень даже касается. Раз уж ты не собираешься сообщить, кто ты, придется определить это по личным вещам с твоего трупа.~ */
  IF ~~ THEN DO ~ActionOverride("GORF",Enemy())
ActionOverride("HASEO",Enemy())
ActionOverride("SHALDRISSA",Enemy())
ActionOverride("CARSTON",Enemy())
ActionOverride("WUDEI",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19808 /* ~Ты служишь Саревоку, а не Железному Трону? Чем больше я узнаю, тем становится интереснее. Итак... твой хозяин полагает, что сможет избежать гнева Железного Трона? Неужели он думал, что убив двух представителей верховного совета, он сможет избежать возмездия Железного Трона?~ */
  IF ~~ THEN REPLY #19811 /* ~Мой хозяин волен делать всё, что пожелает! Нет никого могущественнее Саревока.~ */ GOTO 4
  IF ~~ THEN REPLY #19812 /* ~Кто ты такой, чтобы подвергать сомнению действия Саревока?!~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #19813 /* ~Ты так сильно ненавидишь его? Он никогда не умел заводить друзей. Я Рахвин, наемник Железного Трона. Мы с компаньонами прибыли сюда из Сембии, узнать, что происходит с нашими делами во Вратах Балдура. Похоже, Саревок был слишком занят убийством Риелтара и всех остальных, кто вставал у него на пути. А что он сделал тебе, остается только догадываться. Погоди! Теперь я узнал тебя. Ты <CHARNAME>! А, значит, ты здесь, чтобы нанести решающий удар Железному Трону. Что ж, избавиться от тебя будет достаточно просто, а потом мы разберемся с Саревоком. Мое руководство будет очень довольно, узнав о твоей смерти.~ */
  IF ~~ THEN DO ~ActionOverride("GORF",Enemy())
ActionOverride("HASEO",Enemy())
ActionOverride("SHALDRISSA",Enemy())
ActionOverride("CARSTON",Enemy())
ActionOverride("WUDEI",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #19820 /* ~Нет никого могущественнее Саревока? Что ж, ты точно не Саревок, и тебе недолго осталось жить на этом свете.~ */
  IF ~~ THEN DO ~ActionOverride("GORF",Enemy())
ActionOverride("HASEO",Enemy())
ActionOverride("SHALDRISSA",Enemy())
ActionOverride("CARSTON",Enemy())
ActionOverride("WUDEI",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3 2.1
  SAY #19821 /* ~Я Рахвин. Я и мои спутники — наемники на службе у Железного Трона. Нас послали выследить Саревока. Похоже, он совсем спятил и начал убивать всех, кто вставал у него на пути, включая Риелтара, а Железный Трон не слишком хорошо относится к убийству своих же высокопоставленных лиц. Знаешь... чем дольше я с тобой говорю, тем сильнее мне кажется, что знаю тебя. Ты ведь <CHARNAME>, не так ли? Ну надо же... похоже, нам сегодня везет. За твое убийство мы получим огромную премию. Извини, но тебя приказано не брать живьем, а всего лишь уничтожить.~ */
  IF ~~ THEN DO ~ActionOverride("GORF",Enemy())
ActionOverride("HASEO",Enemy())
ActionOverride("SHALDRISSA",Enemy())
ActionOverride("CARSTON",Enemy())
ActionOverride("WUDEI",Enemy())
Enemy()
~ EXIT
END
