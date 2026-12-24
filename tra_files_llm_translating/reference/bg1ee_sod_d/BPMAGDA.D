// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPMAGDA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPMAGDA~

IF ~  GlobalLT("OPENING","LOCALS",1)
OR(2)
Global("TIER","GLOBAL",0)
Global("TIER","GLOBAL",1)
~ THEN BEGIN 0 // from: 28.4
  SAY #29715 /* ~Тупица, ты даже не представляешь, для чего находишься здесь. Тебе надо вооружиться как можно лучше. Я могу помочь с этим, если у тебя хватит монет.~ [BPB101] */
  IF ~~ THEN REPLY #29264 /* ~Что у тебя есть на продажу?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
StartStore("BPMAGD01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29716 /* ~Что женщина-дуэргар, как ты, делает тут? Ох, погоди. Не бери в голову. С таким недовольным лицом, как у тебя, тебе здесь самое место.~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 1
  IF ~~ THEN REPLY #29717 /* ~Почему ты выглядишь такой угрюмой?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #29718 /* ~Я не нахожу особых причин для веселья, после того как дроу спустил на нас своих монстров. И он никогда бы этого не сделал, будь СРЕДИ НАС ХОТЯ БЫ ОДИН ДОСТОЙНЫЙ МУЖЧИНА!~ [BPB102] */
  IF ~~ THEN REPLY #29719 /* ~Ты кому это говоришь?~ */ GOTO 2
  IF ~~ THEN REPLY #29720 /* ~Не сомневаюсь, каждый сопротивлялся, как мог.~ */ GOTO 3
  IF ~~ THEN REPLY #29721 /* ~Почему ты всю вину возлагаешь на мужчин? Мне казалось, женщины-дуэргары тоже свирепые воительницы.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #29722 /* ~Никому, кому бы это было ВАЖНО. Никому, кто бы это УСЛЫШАЛ. Никому, кто ОТВЕТИЛ бы мне на это.~ [BPB103] */
  IF ~~ THEN REPLY #29723 /* ~Ты всё время смотришь на того дуэргара, который продает легкие доспехи. Кто он?~ */ GOTO 3
  IF ~~ THEN REPLY #29724 /* ~Думаю, это не мое дело...~ */ GOTO 3
  IF ~~ THEN REPLY #29725 /* ~Скажи, как ты себя чувствуешь на самом деле.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0 2.1 2.2
  SAY #29726 /* ~Ты здесь за сплетнями или оружием?~ [BPB104] */
  IF ~~ THEN REPLY #29727 /* ~Вообще-то за сплетнями. Но вижу, ты очень утомлена, так что всего хорошего.~ */ EXIT
  IF ~~ THEN REPLY #29728 /* ~Разумеется за оружием. Покажи, что из оружия у тебя есть на продажу.~ */ DO ~StartStore("BPMAGD01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #29729 /* ~Ты ошибаешься, принимая меня за простую воительницу, чужезем<MALEFEMALE>. Я жрица Ладугвера, Серого Защитника.~ [BPB105] */
  IF ~~ THEN REPLY #29730 /* ~И это лучше, чем быть воительницей?~ */ GOTO 5
  IF ~~ THEN REPLY #29731 /* ~Да? И как это тебе помогает?~ */ GOTO 5
  IF ~~ THEN REPLY #29732 /* ~Жаль, что ваш бог не смог защитить вас от Баэлота.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.2
  SAY #29733 /* ~Как ты смеешь?.. Хотя это верно подмечено, даже несмотря на твои невыносимые манеры. Видимо, Ладугвер отвернулся от нас. Мы должны доказать, что достойны, прежде чем он снова предоставит нам свою защиту.~ [BPB106] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #29734 /* ~Мне катастрофически не хватает общения, иначе я отплатила бы тебе тем же за твою наглость. ЖАЛЬ, ЧТО НЕТ ЗДЕСЬ МУЖЧИНЫ, КОТОРЫЙ ЗАСТУПИЛСЯ БЫ ЗА МЕНЯ. Я ЖДУ... Ах, это бесполезно. А теперь, ты собираешься что-нибудь покупать, или будешь просто раздражать меня дальше?~ [BPB107] */
  IF ~~ THEN REPLY #29437 /* ~Покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPMAGD01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29735 /* ~Возможно, я вернусь в более подходящее время.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #29736 /* ~Совершенно верно, НЕ ОБРЕМЕНЯЙ ТЯЖЕСТЬЮ ДОСПЕХОВ СВОИ НОГИ, чтобы ты мог УДРАТЬ от разговора со своей собственной ЖЕНОЙ!~ [BPE102] */
  IF ~~ THEN REPLY #29737 /* ~Магда твоя жена? Почему ты отказываешься с ней разговаривать?~ */ EXTERN ~BPBRENDA~ 1
  IF ~~ THEN REPLY #29738 /* ~У этой Магды грубый язык. Не могу даже упрекнуть тебя за то, что ты избегаешь ее.~ */ EXTERN ~BPBRENDA~ 2
  IF ~~ THEN REPLY #29739 /* ~Похоже, это не мое дело.~ */ EXTERN ~BPBRENDA~ 3
END

IF ~~ THEN BEGIN 8 // from:
  SAY #29740 /* ~По крайне мере, на этот раз он не только со мной отказывается говорить! Я уж не знаю, что и думать об этом.~ [BPE104] */
  IF ~~ THEN EXTERN ~BPBRENDA~ 5
END

IF ~~ THEN BEGIN 9 // from:
  SAY #29741 /* ~Видишь? ВИДИШЬ, как он себя ведет?~ [BPE106] */
  IF ~~ THEN EXTERN ~BPBRENDA~ 5
END

IF ~  GlobalLT("OPENING","LOCALS",2)
Global("TIER","GLOBAL",2)
~ THEN BEGIN 10 // from: 28.5
  SAY #29742 /* ~Никто не ожидал, что ты продержишься так долго. Я бы уже начала принимать ставки... если бы рядом был КОЕ-КАКОЙ МУЖЧИНА, который соизволил бы ПОГОВОРИТЬ СО МНОЙ.~ [BPB201] */
  IF ~~ THEN REPLY #29662 /* ~Мне нужно снаряжение, что у тебя есть на продажу?~ */ DO ~SetGlobal("OPENING","LOCALS",2)
StartStore("BPMAGD02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29743 /* ~Вы с Брендаком поругались?~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ GOTO 11
  IF ~~ THEN REPLY #29744 /* ~О, только не это. Я вернусь позже.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #29745 /* ~Поругались? Так вот как ОН это называет? Почему тогда ОН не сказал МНЕ ЭТО В ЛИЦО?~ [BPB202] */
  IF ~~ THEN REPLY #29746 /* ~Нет, Брендак ничего такого не говорил.~ */ GOTO 12
  IF ~~ THEN REPLY #29747 /* ~Мне просто показалось...~ */ GOTO 12
  IF ~~ THEN REPLY #29748 /* ~Этому должно быть какое-то объяснение.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #29749 /* ~С тех пор как этот проклятый дроу захватил нас, Брендак не сказал мне ни слова. Он разговаривает с кем угодно, только не со СВОЕЙ ЖЕНОЙ.~ [BPB203] */
  IF ~~ THEN REPLY #29750 /* ~Любопытно.~ */ GOTO 13
  IF ~~ THEN REPLY #29751 /* ~Знаешь ли, тебе не хватает сдержанности.~ */ GOTO 14
  IF ~~ THEN REPLY #29752 /* ~Не могу сказать, что виню его.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #29753 /* ~Любопытство еще никого до добра не доводило, знаешь ли.~ [BPB204] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #29754 /* ~СДЕРЖАННОСТИ? Я сейчас покажу тебе, кому тут не хватает СДЕРЖАННОСТИ!~ [BPB205] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 12.2
  SAY #29755 /* ~Встаешь на его сторону, да?~ [BPB206] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 13.0 14.0 15.0
  SAY #29756 /* ~Слушай, ты будешь покупать оружие или нет?~ [BPB207] */
  IF ~~ THEN REPLY #29757 /* ~Да, мадам, покажите, пожалуйста, что у вас есть.~ */ DO ~StartStore("BPMAGD02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29758 /* ~Нет, я лучше пойду.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",3)
Global("TIER","GLOBAL",3)
GlobalLT("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 17 // from: 28.6
  SAY #29759 /* ~Ты точно действуешь Баэлоту на нервы. Вот бы наши мужчины-дуэргары показали бы такой боевой дух, когда Баэлот напал на нас. Тебе нужно новое вооружение для боев?~ [BPB301] */
  IF ~~ THEN REPLY #29760 /* ~Покажи, какое новое оружие у тебя есть на продажу.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
StartStore("BPMAGD03",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("BRENDAK_REVEAL","GLOBAL",0)
~ THEN REPLY #29761 /* ~Кажется, тебе очень горько, что твой клан потерпел поражение от Баэлота.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ GOTO 18
  IF ~  Global("BRENDAK_REVEAL","GLOBAL",0)
~ THEN REPLY #29762 /* ~Как обстоят между тобой и Брендаком дела? Вы, два взбалмошных ребенка, уже заговорили друг с другом?~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ GOTO 18
  IF ~  Global("BRENDAK_REVEAL","GLOBAL",2)
~ THEN REPLY #29763 /* ~Послушай, Магда, Брендак игнорирует тебя не по собственному желанию. Баэлот пригрозил убивать по одному дуэргару за каждое слово, которое Брендак скажет тебе.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
SetGlobal("MAGDA_KNOWS","GLOBAL",1)
~ GOTO 20
  IF ~~ THEN REPLY #29643 /* ~Сейчас мне не нужны твои товары. Всего хорошего.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 17.1 17.2
  SAY #29764 /* ~Как бы я не обвиняла других за неспособность остановить дроу, я тоже не смогла направить силу Ладугвера против наших врагов. Возможно, Брендак стыдится моей неудачи.~ [BPB302] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #29765 /* ~Он до сих пор отказывается говорить со мной, хотя и постоянно болтает с Горчем.~ [BPB303] */
  IF ~~ THEN REPLY #29760 /* ~Покажи, какое новое оружие у тебя есть на продажу.~ */ DO ~StartStore("BPMAGD03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29766 /* ~Хватит с меня на сегодня семейных драм. Всего хорошего.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 17.3
  SAY #29767 /* ~ЧТО?! Он столько времени молча терпел всю силу моего гнева, а на самом деле, он лишь пытался защитить остатки выживших.~ [BPB304] */
  IF ~~ THEN REPLY #29768 /* ~Теперь, когда мы с этим разобрались, покажи, какое новое оружие у тебя есть на продажу.~ */ DO ~StartStore("BPMAGD03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29769 /* ~Он не единственный, кто это терпел. Представь себе!~ */ EXIT
  IF ~~ THEN REPLY #29770 /* ~Мне приятно, что удалось помочь тебе прояснить эту ситуацию.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",4)
Global("TIER","GLOBAL",3)
Global("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 21 // from: 28.7
  SAY #29771 /* ~Думаю, тебе с самого начала было известно, что в итоге ты этого добьешься.~ [BPB401] */
  IF ~~ THEN REPLY #29772 /* ~Мне пришлось постараться. Большего еще никому не удавалось сделать.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 22
  IF ~~ THEN REPLY #29773 /* ~Не всё так просто, как кажется на первый взгляд, не забывай об этом.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 22
  IF ~  Global("BRENDAK_MESSAGE","GLOBAL",1)
~ THEN REPLY #29774 /* ~Послушай, Брендак просил передать тебе кое-что на словах. Он сказал, что ему было мучительно трудно не разговаривать с тобой, и он молится о скорейшей смерти Баэлота, чтобы самому сказать тебе об этом.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 23
  IF ~~ THEN REPLY #29775 /* ~Покажи мне лучшее из твоего нового оружия.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
StartStore("BPMAGD03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29333 /* ~Вообще-то, у меня сейчас нет времени разговаривать с тобой.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1
  SAY #29776 /* ~Неплохой результат, чужезем<MALEFEMALE>. Надеюсь, ты не закончишь как предыдущий чемпион, бросивший вызов Баэлоту.~ [BPB402] */
  IF ~~ THEN REPLY #29777 /* ~Не беспокойся. Баэлот сделал мне одолжение, позволив столько тренироваться.~ */ GOTO 24
  IF ~~ THEN REPLY #29778 /* ~Баэлот совершил роковую ошибку, когда выбрал меня для своего «представления».~ */ GOTO 24
  IF ~~ THEN REPLY #29779 /* ~Знаешь, что может мне помочь? Новое оружие. Покажи, что у тебя есть.~ */ DO ~StartStore("BPMAGD03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.2
  SAY #29780 /* ~Он попросил тебя рассказать об этом мне? Какой же риск он на себя взял! Узнай про это Баэлот... О, мой дорогой, храбрый Брендак! Благодарю за передачу его слов.~ [BPB403] */
  IF ~~ THEN REPLY #29781 /* ~Мне ничего не надо. Я лучше пойду.~ */ EXIT
  IF ~~ THEN REPLY #29779 /* ~Знаешь, что может мне помочь? Новое оружие. Покажи, что у тебя есть.~ */ DO ~StartStore("BPMAGD03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.0 22.1
  SAY #29782 /* ~Не переоценивай свои силы. Баэлот коварен. Не жди, что он будет сражаться с тобой один.~ [BPB404] */
  IF ~~ THEN REPLY #29783 /* ~Я приму это к сведению.~ */ EXIT
  IF ~~ THEN REPLY #29784 /* ~Спасибо за совет. А теперь, насчет твоего оружия...~ */ DO ~StartStore("BPMAGD03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  Global("BAELOTH_DEFEATED","GLOBAL",1)
GlobalLT("BPMAGDA_DIALOG","GLOBAL",40)
~ THEN BEGIN 25 // from:
  SAY #29785 /* ~У тебя получилось, <CHARNAME>! Признаюсь, поначалу я и не думала, что кто-то сможет освободить нас от этого безумного дроу. Уж во всяком случае, не ты.~ [BPTZ108] */
  IF ~~ THEN DO ~SetGlobal("BPMAGDA_DIALOG","GLOBAL",40)
~ EXTERN ~BPBRENDA~ 24
END

IF ~~ THEN BEGIN 26 // from:
  SAY #29786 /* ~Несмотря на нашу благодарность, тебе нельзя здесь долго оставаться. Остальные члены нашего клана не слишком доброжелательно относятся к пришлым, особенно среди своих же родичей.~ [BPTZ110] */
  IF ~~ THEN EXTERN ~BPBRENDA~ 25
END

IF ~  Global("BAELOTH_DEFEATED","GLOBAL",1)
Global("BPMAGDA_DIALOG","GLOBAL",40)
~ THEN BEGIN 27 // from:
  SAY #29943 /* ~Уходи, <CHARNAME>! И даже не надейся, что сможешь победить всех дуэргаров.~ [BPTZ121] */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 28 // from:
  SAY #32139 /* ~Давай ближе к делу! Я уже устала от твоей бесконечной болтовни!~ */
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #29264 /* ~Что у тебя есть на продажу?~ */ DO ~StartStore("BPMAGD01",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #29264 /* ~Что у тебя есть на продажу?~ */ DO ~StartStore("BPMAGD02",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",3)
~ THEN REPLY #29264 /* ~Что у тебя есть на продажу?~ */ DO ~StartStore("BPMAGD03",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",4)
~ THEN REPLY #29264 /* ~Что у тебя есть на продажу?~ */ DO ~StartStore("BPMAGD03",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 0
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 10
  IF ~  Global("OPENING","LOCALS",3)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 17
  IF ~  Global("OPENING","LOCALS",4)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 21
  IF ~~ THEN REPLY #29781 /* ~Мне ничего не надо. Я лучше пойду.~ */ EXIT
END
