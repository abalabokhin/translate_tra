// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDARNAS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDARNAS~

IF ~~ THEN BEGIN 0 // from:
  SAY #38761 /* ~Назад, дьяволы! Назад, я сказал!~ [BD38761] */
  IF ~~ THEN EXTERN ~BDILLARU~ 1
  IF ~  !Dead("bdcrval")
~ THEN EXTERN ~BDCRVAL~ 0
END

IF ~  Global("bd_darnas_plot","global",2)
~ THEN BEGIN 1 // from:
  SAY #38777 /* ~Благодарю тебя. Если бы не твоя помощь, мы бы уже были мертвы.~ [BD38777] */
  IF ~~ THEN REPLY #38778 /* ~А вы ожидали другой результат, опрометчиво врываясь на Девять Кругов Ада?~ */ DO ~SetGlobal("bd_darnas_plot","global",3)
~ GOTO 2
  IF ~~ THEN REPLY #38779 /* ~Не думай, что ты спасен, крестоносец. Ты жив лишь потому, что можешь быть мне полезен.~ */ DO ~SetGlobal("bd_darnas_plot","global",3)
~ GOTO 2
  IF ~~ THEN REPLY #41656 /* ~Вы УЖЕ мертвы... однако слишком глупы, чтобы это осознать.~ */ DO ~SetGlobal("bd_darnas_plot","global",3)
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #65404 /* ~Всё пошло не так! Мы должны были получить твою кровь, чтобы открыть портал несколько дней назад. Когда мы шли сюда, нашим именем должен был стать легион! Мы никогда не думали, что придётся удерживать Замок Драконьего Копья так долго, никогда не подозревали, что Хефернаан предаст нас, или что наша Леди уйдёт во тьму в одиночку, лишённая помощи...~ [BD65404] */
  IF ~~ THEN REPLY #65405 /* ~Где сейчас Сияющая Леди?~ */ GOTO 5
  IF ~~ THEN REPLY #65406 /* ~Мою кровь? Значит, поэтому Каэлар пыталась убить меня во Вратах Балдура?~ */ GOTO 4
  IF ~  !IsValidForPartyDialogue("Dorn")
~ THEN REPLY #65407 /* ~Дураки, вот вы кто, что стремились за ней.~ */ GOTO 5
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN REPLY #65407 /* ~Дураки, вот вы кто, что стремились за ней.~ */ EXTERN ~BDDORNJ~ 59
END

IF ~~ THEN BEGIN 3 // from: 1.2 6.2
  SAY #65409 /* ~Ты не лучше демонов, которые заполняют эту адскую яму, дитя убийств. Я с удовольствием умру за то, чтобы увидеть, как ты падёшь!~ [BD65409] */
  IF ~~ THEN DO ~AddJournalEntry(59815,QUEST)
SetGlobal("bd_darnas_plot","global",9)
DestroyItem("minhp1")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #38496 /* ~Не убить... похитить. Ей была нужна божественная кровь, а не бездыханное тело. Она послужила ключом, который откроет врата в Ад.~ [BD38496] */
  IF ~~ THEN GOTO 5
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 100
END

IF ~~ THEN BEGIN 5 // from: 2.0 2.2 4.0
  SAY #38780 /* ~Здесь недалеко есть мост, ведущий в башню из серого камня. Когда я в последний раз видел Каэлар, она переходила этот мост в погоне за Хефернааном.~ [BD38780] */
  IF ~~ THEN REPLY #38781 /* ~Идите назад через портал. Возвращайтесь в Драконье Копье и молитесь, что я покончу с этим до того, как демоны разорвут вас в клочья.~ */ GOTO 7
  IF ~~ THEN REPLY #38782 /* ~Ты имеешь ввиду вон ту темную, зловещую башню? Не думаю, что в этом районе есть менее зловещая, предвещающая беду башня, ведь так? Нет, конечно нет, это было бы слишком просто. Ну, тогда ладно, пора в путь.~ */ GOTO 6
  IF ~~ THEN REPLY #38783 /* ~Значит именно туда мне и нужно.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.2
  SAY #38802 /* ~А как же мы?~ */
  IF ~~ THEN REPLY #38803 /* ~Вы не найдете здесь ничего, кроме смерти. Возвращайтесь в Драконье Копье. Я разберусь с Каэлар.~ */ GOTO 7
  IF ~~ THEN REPLY #38804 /* ~Делай что хочешь, пока хватит сил. Не думаю, что ты протянешь долго.~ */ GOTO 8
  IF ~~ THEN REPLY #38805 /* ~Ты? Ты умрешь, как твоя проклятая госпожа и как все, кто осмелился встать на моем пути. Ты же не ожидал другого, да?~ */ GOTO 3
END

IF ~~ THEN BEGIN 7 // from: 5.0 6.0
  SAY #38810 /* ~Я сделаю по-твоему. Пусть Леди... в смысле... Тимора благословит тебя. Прощай.~ [BD38810] */
  IF ~~ THEN DO ~AddJournalEntry(59815,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #65410 /* ~Возможно ты прав, но я всё же благодарю тебя за твою помощь. Прощай.~ [BD65410] */
  IF ~~ THEN DO ~AddJournalEntry(59815,QUEST)
SetGlobal("bd_darnas_plot","global",5)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #65411 /* ~Ты не знаешь её так, как я. Ты не сможешь понять. Но ты прав. Иди, делай, что должен. А мы проложим свой собственный путь.~ [BD65411] */
  IF ~~ THEN DO ~AddJournalEntry(59815,QUEST)
SetGlobal("bd_darnas_plot","global",5)
~ EXIT
END

IF ~  AreaCheck("bd4300")
~ THEN BEGIN 10 // from:
  SAY #39343 /* ~Мы бы не выжили в Авернусе без тебя и твоих друзей. Я у тебя в долгу, который никогда не смогу выплатить.~ */
  IF ~~ THEN EXIT
END
