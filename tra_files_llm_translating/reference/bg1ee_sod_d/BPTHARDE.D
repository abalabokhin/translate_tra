// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPTHARDE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPTHARDE~

IF ~  GlobalLT("OPENING","LOCALS",1)
OR(2)
Global("TIER","GLOBAL",0)
Global("TIER","GLOBAL",1)
~ THEN BEGIN 0 // from: 25.3
  SAY #29836 /* ~Что тебе, нарушите<SONDAUGHTER> спокойствия, нужно? Если не легкое оружие, тогда убирайся.~ [BPC101] */
  IF ~~ THEN REPLY #29437 /* ~Покажи, что у тебя есть на продажу.~ */ DO ~SetGlobal("OPENING","LOCALS",1)
StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29837 /* ~Послушай, мы оба в одинаково затруднительном положении. Что плохого в дружелюбии?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 1
  IF ~~ THEN REPLY #29838 /* ~У тебя дурное настроение. Думаю, это вполне естественно для раба дроу.~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 2
  IF ~~ THEN REPLY #29839 /* ~Значит, я сваливаю.~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #29840 /* ~В дружелюбии? Ко всяким посторонним с поверхности? Ха! Не будь Баэлот здесь главным, я и мой народ уже изгнали бы тебя отсюда. Или даже закопали бы, что более вероятно.~ [BPC102] */
  IF ~~ THEN REPLY #29841 /* ~Сомневаюсь в этом. Баэлот может и взял меня в плен, но сначала он поработил вас.~ */ GOTO 2
  IF ~~ THEN REPLY #29842 /* ~Смелые слова для раба дроу.~ */ GOTO 2
  IF ~~ THEN REPLY #29843 /* ~Я нахожу восхитительными твои блистательные шутки, но я здесь, чтобы купить оружие.~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29844 /* ~Я не собираюсь терпеть такое отношение. Займусь своими делами в другом месте.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 1.1
  SAY #29845 /* ~Я не больше раб, чем ты. А может и чуть меньше!~ [BPC103] */
  IF ~~ THEN REPLY #29846 /* ~Как Баэлоту удалось повязать всех вас?~ */ GOTO 3
  IF ~~ THEN REPLY #29847 /* ~Что значит, «чуть меньше»?~ */ GOTO 4
  IF ~~ THEN REPLY #29848 /* ~В таком случае, может нам объединиться, чтобы свергнуть этого Баэлота.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #29849 /* ~Обманом и мерзкой магией, разумеется. Он ведь дроу, или ты не обращаешь внимания на такие вещи, а?~ [BPC104] */
  IF ~~ THEN REPLY #29850 /* ~Обращаю. А теперь насчет оружия, которое ты продаешь...~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29851 /* ~Ты сказал, что ты раб в меньшей степени, чем я. Что ты имел в виду?~ */ GOTO 4
  IF ~~ THEN REPLY #29852 /* ~Как можно мириться с господством дроу? Не понимаю, почему твой народ не свергнет его.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.1
  SAY #29853 /* ~Я имел в виду только, что... а-р-р, неважно, что я имел в виду! Тебе здесь не место, как и Баэлоту. Эти земли принадлежат моему народу, дуэргарам!~ [BPC105] */
  IF ~~ THEN REPLY #29854 /* ~Забудь о моих словах. Итак, что у тебя есть на продажу?~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29855 /* ~Интересно. А теперь давай поторгуем.~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29856 /* ~Любопытно. Ты дал мне пищу для размышлений. А пока что... всего хорошего.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #29857 /* ~Что ты подразумеваешь под «моим народом»?~ [BPC106] */
  IF ~~ THEN REPLY #29858 /* ~Я подразумеваю сильный и смелый народ дуэргаров, конечно же.~ */ GOTO 6
  IF ~~ THEN REPLY #29859 /* ~Мои извинения. Я ничего такого не подразумеваю. Думаю, мне лучше заткнуться и просто прикупить что-нибудь из твоих товаров.~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29860 /* ~Как что, дуэргар? Разве вы, заляпанные углем и пресмыкающиеся в туннелях, не являетесь отбросами благородной расы дворфов?~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #29861 /* ~Ты льстишь точно так же, как и все дроу. Итак, ты собираешься заняться делом? Мой желудок не выдержит твоих насмешек.~ [BPC107] */
  IF ~~ THEN REPLY #29862 /* ~Да, мне хотелось бы кое-что купить.~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29367 /* ~Мне пора идти.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.2
  SAY #29863 /* ~Я вобью кирку в твой мягкий череп! То есть, если Баэлот не прикажет иначе. А теперь, либо покупай что-нибудь, либо не тревожь меня больше.~ [BPC108] */
  IF ~~ THEN REPLY #29525 /* ~Покажи мне свои товары.~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29367 /* ~Мне пора идти.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.2
  SAY #29864 /* ~Не будь тупицей! Тайное могущество Баэлота сильнее, чем ты можешь себе представить, несмотря на его невыразительную внешность. А при поддержке этого проклятого джинна Наджима, Баэлота не остановить.~ [BPC109] */
  IF ~~ THEN REPLY #29865 /* ~Что ж, когда дело идет плохо, надо заняться другим делом. Покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29866 /* ~Не остановить, говоришь? Возможно, надо просто выждать время. А пока давай посмотрим, что у тебя есть на продажу.~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29867 /* ~Возможно, его не остановить... пока что. Я подожду подходящего момента.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",2)
Global("TIER","GLOBAL",2)
~ THEN BEGIN 9 // from: 25.4
  SAY #29868 /* ~Твоя удаль в бою стала общеизвестной, чужезем<MALEFEMALE>. Возможно, именно мое оружие изменило баланс сил в твою пользу.~ [BPC201] */
  IF ~~ THEN REPLY #29869 /* ~Мне нужно вооружение. Покажи, что у тебя есть.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
StartStore("BPTHAR02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29870 /* ~Возможно. И возможно ты мог бы изготовить клинок, который сразил бы Баэлота.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ GOTO 10
  IF ~~ THEN REPLY #29643 /* ~Сейчас мне не нужны твои товары. Всего хорошего.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #29871 /* ~Сразил бы Баэлота? Не говори так. Он тебя услышит! К тому же, находясь под его заклятием обета, ты никогда не сможешь использовать такой клинок против него.~ [BPC202] */
  IF ~~ THEN REPLY #29872 /* ~А вдруг получится, если он решит сразиться со мной на арене.~ */ GOTO 11
  IF ~~ THEN REPLY #29873 /* ~У меня нет такой уверенности в этом. Не все здесь находятся под заклятием обета.~ */ GOTO 12
  IF ~~ THEN REPLY #29874 /* ~Неужели ты не хочешь освободиться от него?~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0 12.0 13.0
  SAY #29875 /* ~Он слишком умен, чтобы пойти на это. Я еще не видел, чтобы хоть кто-то заставил его потерять самообладание.~ [BPC203] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #29876 /* ~Только его друзья и союзники не подвержены заклятию обета, и все они также могущественны, как и он сам.~ [BPC204] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #29877 /* ~Ты точно тупица! Кто из местных дуэргаров не хотел бы этого? Просто в отличие от своего кузена Горча, у меня нет никаких иллюзий относительно происходящего.~ [BPC205] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 14 // from: 11.0
  SAY #29878 /* ~Итак, ты здесь, чтобы покупать оружие или ездить мне по ушам? Что дальше-то?~ [BPC206] */
  IF ~~ THEN REPLY #29504 /* ~Покажи мне свои товары.~ */ DO ~StartStore("BPTHAR02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29879 /* ~Пока это всё.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",3)
Global("TIER","GLOBAL",3)
GlobalLT("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 15 // from: 25.5
  SAY #29880 /* ~Только одному Ладугверу известно, как тебе удалось продержаться так долго. Должно быть, благодаря предоставленному мной превосходному оружию. Ты здесь, чтобы купить что-нибудь из моей последней партии товара?~ [BPC301] */
  IF ~~ THEN REPLY #29881 /* ~Покажи свой ассортимент.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
StartStore("BPTHAR03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29882 /* ~Так где, говоришь, ты был, когда Баэлот покорил твой народ?~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ GOTO 16
  IF ~~ THEN REPLY #7069 /* ~Прощай.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #29883 /* ~Я не..! Я не..! Ты не знаешь, о чём говоришь. Всё, что наплел тебе болтун Горч — это ложь!~ [BPC302] */
  IF ~~ THEN REPLY #29884 /* ~Вау, ты складываешься, как дешевый плащ.~ */ GOTO 17
  IF ~~ THEN REPLY #29885 /* ~В моих словах ничего и не было о разговоре с Горчем.~ */ GOTO 17
  IF ~~ THEN REPLY #29886 /* ~Вот, теперь тебе есть над чем подумать.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #29887 /* ~Кто еще мог знать... Точнее, кто еще мог так подумать... То есть, он... он всегда распространяет вранье обо мне! Не стоит верить его словам.~ [BPC303] */
  IF ~~ THEN REPLY #29888 /* ~Ясно. Покажи свой ассортимент.~ */ DO ~StartStore("BPTHAR03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29889 /* ~Не переживай. Думаю, я уже знаю, кто тут настоящий лжец.~ */ EXIT
  IF ~~ THEN REPLY #29890 /* ~Не волнуйся. Твой секрет в безопасности.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.2
  SAY #31478 /* ~У меня нет секретов! Нет никаких секретов!~ [BPC304] */
  IF ~~ THEN REPLY #31479 /* ~Всего хорошего.~ */ EXIT
  IF ~~ THEN REPLY #31480 /* ~*подмигивает*~ */ EXIT
  IF ~~ THEN REPLY #31481 /* ~Ты еще пожалеешь, Тардек.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",4)
Global("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 19 // from: 25.6
  SAY #29891 /* ~Покупай, что тебе нужно, чужезем<MALEFEMALE>, и быстро. У меня нет желания разговаривать с тобой.~ [BPC401] */
  IF ~~ THEN REPLY #29892 /* ~Позволь взглянуть на твое оружие.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
StartStore("BPTHAR03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29893 /* ~Скажи мне кое-что, Тардек. Каково это предать свой народ?~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 20
  IF ~~ THEN REPLY #29894 /* ~Какое совпадение! У меня тоже нет ни малейшего желания с тобой говорить.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #29895 /* ~Дуэргар в первую очередь верен сам себе! Если бы я сопротивлялся Баэлоту, то погиб бы, как погибнешь ты, когда он разделается с тобой на арене.~ [BPC402] */
  IF ~~ THEN REPLY #29896 /* ~Всё может произойти совсем наоборот. Интересно, что сделает с тобой твой народ, когда с моей помощью обретет свободу.~ */ EXIT
  IF ~~ THEN REPLY #29897 /* ~Я могу и удивить тебя. Я хитрее, чем ты думаешь.~ */ EXIT
  IF ~~ THEN REPLY #29898 /* ~Хватит трепаться. Показывай свое оружие.~ */ DO ~StartStore("BPTHAR03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #29899 /* ~Баэлот! Позволь мне сражаться на твоей стороне в этом бою. Я хочу воочию увидеть, как будет убито это создание!~ [BPT3B505] */
  IF ~~ THEN EXTERN ~BPGORCH~ 20
END

IF ~~ THEN BEGIN 22 // from:
  SAY #29900 /* ~Ты сам вынудил меня, кузен, своими незаметными намеками.~ [BPT3B507] */
  IF ~~ THEN EXTERN ~BPGORCH~ 21
END

IF ~~ THEN BEGIN 23 // from:
  SAY #29901 /* ~Я не стану больше этого отрицать. Баэлот нашел меня прежде, чем прибыл к нашим пещерам. Он сохранил мне жизнь в обмен на информацию о нашей обороне. Он всё равно преодолел бы ее своими мощными заклинаниями. Так зачем я должен был жертвовать своей жизнью только ради того, чтобы остальные прожили еще немного?~ [BPT3B509] */
  IF ~~ THEN EXTERN ~BPGORCH~ 22
END

IF ~~ THEN BEGIN 24 // from:
  SAY #29902 /* ~Давай попробуй, кузен. Можешь даже не рассчитывать на победу, пока я на стороне Баэлота.~ [BPT3B511] */
  IF ~~ THEN EXTERN ~BPBAELOT~ 70
END

IF ~  True()
~ THEN BEGIN 25 // from:
  SAY #32140 /* ~Вижу, это снова ты... что на сей раз?~ */
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #29892 /* ~Позволь взглянуть на твое оружие.~ */ DO ~StartStore("BPTHAR01",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #29892 /* ~Позволь взглянуть на твое оружие.~ */ DO ~StartStore("BPTHAR02",LastTalkedToBy(Myself))
~ EXIT
  IF ~  GlobalGT("OPENING","LOCALS",2)
~ THEN REPLY #29892 /* ~Позволь взглянуть на твое оружие.~ */ DO ~StartStore("BPTHAR03",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 0
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 9
  IF ~  Global("OPENING","LOCALS",3)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 15
  IF ~  Global("OPENING","LOCALS",4)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 19
  IF ~~ THEN REPLY #29781 /* ~Мне ничего не надо. Я лучше пойду.~ */ EXIT
END
