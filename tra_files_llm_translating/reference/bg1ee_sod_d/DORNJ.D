// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DORNJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DORNJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #28394 /* ~Да, Аянтис, успокойся. Я уверен, мои мошеннические наклонности не отразятся на твоем... благочестивом образе жизни.~ [DN30B] */
  IF ~~ THEN EXTERN ~AJANTJ~ 4
END

IF ~  InParty("DORN")
Global("DORNCDEV","GLOBAL",2)
Global("DORNPLOT","GLOBAL",2)
!AreaCheck("AR5500")
!Global("KRYLLDEAD","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #28395 /* ~Стой, <CHARNAME>. Мне надо поговорить с тобой.~ [DN31] */
  IF ~~ THEN REPLY #28396 /* ~Да, в чём дело?~ */ GOTO 2
  IF ~~ THEN REPLY #28397 /* ~Придется это отложить, Дорн.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #28398 /* ~Это касается моей миссии, я напал на след одной из своих прежних компаньонок, некромантки по имени Крилл. Ее видели где-то на востоке от шахт Нашкеля, но ничего более конкретного я не знаю. Я вычислил одну женщину, которой известно, где можно отыскать Крилл, но на моем допросе она этого не сказала.~ [DN32] */
  IF ~~ THEN REPLY #28399 /* ~Где она сейчас?~ */ GOTO 3
  IF ~~ THEN REPLY #28400 /* ~Пожалуй, «допрос» — не самый лучший метод получения информации.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #28401 /* ~Она назвалась Тарис и находится где-то в Нашкеле. Она разыскивала мужа или что-то вроде того. Я не запоминаю подобные мелочи.~ [DN33] */
  IF ~~ THEN REPLY #28402 /* ~Буду иметь ее в виду.~ */ DO ~SetGlobal("DORNCDEV","GLOBAL",3)
~ UNSOLVED_JOURNAL #28403 /* ~Плохой сыщик
Дорн предложил мне поговорить с Тарис в Нашкеле, так как она, кажется, кое-что знает о местонахождении Крилл, его следующей цели. Грубое поведение Дорна слишком испугало Тарис, и она не сказала ему ничего полезного. Он рассчитывает, что любезностью получится добиться больших успехов, чем его угрозами.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #28404 /* ~Быть может, мне не хватает деликатности, <PRO_GIRLBOY>, но именно поэтому я и следую за тобой через это унылое побережье. Женщина, обладающая информацией, известна под именем Тарис. В последний раз я видел ее в Нашкеле, она разыскивала своего мужа.~ [DN34] */
  IF ~~ THEN REPLY #28402 /* ~Буду иметь ее в виду.~ */ DO ~SetGlobal("DORNCDEV","GLOBAL",3)
~ UNSOLVED_JOURNAL #28403 /* ~Плохой сыщик
Дорн предложил мне поговорить с Тарис в Нашкеле, так как она, кажется, кое-что знает о местонахождении Крилл, его следующей цели. Грубое поведение Дорна слишком испугало Тарис, и она не сказала ему ничего полезного. Он рассчитывает, что любезностью получится добиться больших успехов, чем его угрозами.~ */ EXIT
END

IF ~  InParty("DORN")
AreaCheck("AR5500")
Global("kryll_conv","GLOBAL",0)
NumDeadGT("KRYSKEL",0)
Exists("KRYLL")
~ THEN BEGIN 5 // from:
  SAY #28405 /* ~Нежить редко восстает сама по себе, <CHARNAME>. Это дело рук Крилл. Ступай осторожнее. Она где-то поблизости.~ [DN46] */
  IF ~~ THEN REPLY #28406 /* ~Ты намерен ее убить?~ */ GOTO 6
  IF ~~ THEN REPLY #28407 /* ~Эта некромантка нам не ровня.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #28408 /* ~Ни о чём другом я и не мечтал последние месяцы. С тех пор, как я обрел новую силу, желание вонзить клинок в шею каждому предателю ведет меня вперед.~ [DN47] */
  IF ~~ THEN REPLY #28409 /* ~Кто наделил тебя этой силой? Мне хотелось бы узнать, как ты получил свои способности.~ */ GOTO 8
  IF ~~ THEN REPLY #28410 /* ~Ясно. Нам надо идти дальше.~ */ DO ~SetGlobal("kryll_conv","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #28411 /* ~Несмотря на дарованную мне силу и желание разорвать ее плоть, я соблюдаю осторожность. И тебе было бы разумно действовать также.~ [DN48] */
  IF ~~ THEN REPLY #28409 /* ~Кто наделил тебя этой силой? Мне хотелось бы узнать, как ты получил свои способности.~ */ GOTO 8
  IF ~~ THEN REPLY #28412 /* ~Это мы еще посмотрим, Дорн. Пошли и покончим с этим раз и навсегда.~ */ DO ~SetGlobal("kryll_conv","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #28413 /* ~Держи свои слабости при себе, черный страж.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 6.0 7.0
  SAY #28414 /* ~Я заключил сделку и дал согласие на определенных условиях. Больше на эту тему я говорить не буду.~ [DN49] */
  IF ~~ THEN DO ~SetGlobal("kryll_conv","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.2
  SAY #28415 /* ~Хм. От одной бравады толку мало.~ [DN50] */
  IF ~~ THEN DO ~SetGlobal("kryll_conv","GLOBAL",1)
~ EXIT
END

IF ~  Exists("KRYLL")
AreaCheck("AR5500")
!Dead("KRYLL")
Allegiance("KRYLL",NEUTRAL)
NextTriggerObject("KRYLL")
Detect([PC])
~ THEN BEGIN 10 // from:
  SAY #28416 /* ~Я думал, ты одна видела во мне не только полуорка, Крилл. Теперь я понимаю, что ты такая же, как и все остальные. Похоже, Сенджак был слишком хорош для тебя, раз ты не обращала на него внимания, но я уже позаботился об этом.~ [DN51] */
  IF ~~ THEN EXTERN ~KRYLL~ 0
END

IF ~~ THEN BEGIN 11 // from:
  SAY #28417 /* ~Мелочным? Ты бросила меня подыхать в Лускане. За это нет прощения! Склонись и умри, Крилл!~ [DN53] */
  IF ~~ THEN EXTERN ~KRYLL~ 1
END

IF ~  InParty("DORN")
IsValidForPartyDialogue("DORN")
Global("KRYLLDEAD","GLOBAL",1)
Global("DORNPLOT","GLOBAL",2)
GlobalLT("kryll_conv","GLOBAL",2)
~ THEN BEGIN 12 // from:
  SAY #28418 /* ~Я вижу твои страдания, Крилл. Я вижу, как мучается твоя душа в Бездне. Из всех своих предателей, ты та, чьей боли я рад больше всего.~ [DN55] */
  IF ~~ THEN REPLY #28419 /* ~Мало кто так жестоко отзывается о мертвых, Дорн.~ */ GOTO 13
  IF ~~ THEN REPLY #28420 /* ~Полагаю, ты говоришь образно, Дорн? Или ты действительно можешь заглянуть в Бездну?~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #28421 /* ~Мало кого предавали возлюбленные. Когда переживешь нечто подобное, тогда и поговорим.~ [DN56] */
  IF ~~ THEN DO ~SetGlobal("kryll_conv","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #28422 /* ~Возможно, но не в буквальном смысле. Не своими глазами. Через другие каналы связи. Но хватит об этом. Давай обыщем тело.~ [DN57] */
  IF ~~ THEN DO ~SetGlobal("kryll_conv","GLOBAL",2)
~ EXIT
END

IF ~  IsValidForPartyDialogue("DORN")
Global("DORNTARIS","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #28423 /* ~Хм. Когда я спросил эту женщину о Крилл и дал описание, оно совпало с внешностью той таинственной женщины, забравшей ее мужа. Когда я потребовал больше информации, она сбежала. Всё, как всегда.~ [DN40] */
  IF ~~ THEN REPLY #28424 /* ~Пожалуйста, продолжай, Тарис.~ */ DO ~SetGlobal("DORNTARIS","GLOBAL",2)
~ EXTERN ~TARIS~ 5
END

IF ~  Global("DORNTARIS","GLOBAL",3)
IsValidForPartyDialogue("DORN")
~ THEN BEGIN 16 // from:
  SAY #28425 /* ~У меня нет. Крилл обладает некромантией. А она бывала, так сказать, довольно «благосклонной» время от времени. Но мужчинами командовать она не умеет. Не хватает ей чего-то.~ [DN45] */
  IF ~~ THEN REPLY #28426 /* ~Возможно, происходит нечто большее, чем ты ожидал.~ */ DO ~SetGlobal("DORNTARIS","GLOBAL",4)
EraseJournalEntry(28403)
~ UNSOLVED_JOURNAL #28427 /* ~Очарован, несомненно!
Тарис указала направление, куда-то на восток от Нашкеля. Похоже, ее муж, наряду с другими мужчинами, попал под чары волшебницы Крилл. Дорн жаждет выследить ее.~ */ EXIT
END

IF ~  InParty("DORN")
IsValidForPartyDialogue("DORN")
PartyHasItem("DNNOTE")
Global("DORNPLOT","GLOBAL",2)
Global("kryll_conv","GLOBAL",2)
~ THEN BEGIN 17 // from:
  SAY #28428 /* ~Дай мне прочесть эту записку. Наконец-то! Симмеон, главный ублюдок, вот ты где. Быстрее, <CHARNAME>, нам надо спешить!~ [DN58] */
  IF ~~ THEN REPLY #28429 /* ~Тебя не волнует, что он знает о твоем приходе? Там может быть ловушка.~ */ DO ~SetGlobal("DORNPLOT","GLOBAL",3)
~ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #28430 /* ~Это не имеет значения. Я выберусь из любой ловушки, которую они для меня подстроят, я преодолею любое препятствие, которое они поставят на моем пути. Я не стану верить на слово тем, кого я уже убил, но чувствую, что он действительно отдал этот приказ. Симмеон должен умереть.~ [DN59] */
  IF ~~ THEN REPLY #28431 /* ~Он предложил Крилл присоединиться. Разумеется, он более чем готов к встрече с тобой.~ */ GOTO 19
  IF ~~ THEN REPLY #28432 /* ~И где же теперь твоя осторожность, Дорн? Пошли дальше, скоро мы встретимся с Симмеоном.~ */ DO ~EraseJournalEntry(28427)
~ UNSOLVED_JOURNAL #28433 /* ~Еще один враг отдал концы
Крилл убита, и Дорн стал еще на один шаг ближе к свершению мести над своими предателями. У Крилл была записка от Симмеона, последнего из членов его прежней команды искателей приключений. Похоже, Симмеон ждал ее у главного входа во Врата Балдура.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #28434 /* ~Хм. Куда делся твой вкус к мести, <PRO_GIRLBOY>? Не ожидал я, что ты уклонишься от вызова. До этого момента я видел в тебе лишь достойные лидерские качества.~ [DN60] */
  IF ~~ THEN REPLY #28435 /* ~Я всегда принимаю вызов! Так что, давай найдем этого Симмеона и разберемся с ним.~ */ DO ~EraseJournalEntry(28427)
~ UNSOLVED_JOURNAL #28433 /* ~Еще один враг отдал концы
Крилл убита, и Дорн стал еще на один шаг ближе к свершению мести над своими предателями. У Крилл была записка от Симмеона, последнего из членов его прежней команды искателей приключений. Похоже, Симмеон ждал ее у главного входа во Врата Балдура.~ */ EXIT
  IF ~~ THEN REPLY #28436 /* ~Возможно, я просто осторожнее тебя, Дорн. Натура у меня такая. Пошли дальше.~ */ DO ~EraseJournalEntry(28427)
~ UNSOLVED_JOURNAL #28433 /* ~Еще один враг отдал концы
Крилл убита, и Дорн стал еще на один шаг ближе к свершению мести над своими предателями. У Крилл была записка от Симмеона, последнего из членов его прежней команды искателей приключений. Похоже, Симмеон ждал ее у главного входа во Врата Балдура.~ */ EXIT
END

IF ~  InParty("DORN")
AreaCheck("AR0900")
!Dead("SIMMEON")
Global("wyrms_inter","AR0900",1)
Global("DORNPLOT","GLOBAL",3)
~ THEN BEGIN 20 // from:
  SAY #28437 /* ~Я почти ощущаю его присутствие. Мой покровитель оживился от волнения, почуяв эту душу. Он пульсирует энергией. Пойдем, <CHARNAME>! Мы уже совсем близко.~ [DN61] */
  IF ~~ THEN REPLY #28438 /* ~После того, как все это закончится, я хочу узнать больше об этом твоем «покровителе».~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #28439 /* ~Когда немощное тело Симмеона будет лежать у моих ног, возможно, я поведаю тебе свою дальнейшую историю. Но не сейчас.~ [DN62] */
  IF ~~ THEN DO ~SetGlobal("wyrms_inter","AR0900",2)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #28440 /* ~По крайней мере, ты знаешь, что заслуживаешь мести. Все остальные указывали на тебя, надеясь, что я проявлю к ним милосердие. Ты тоже будешь умолять?~ [DN64] */
  IF ~~ THEN EXTERN ~SIMMEON~ 1
END

IF ~~ THEN BEGIN 23 // from:
  SAY #28441 /* ~Знание об источнике моей силы не принесет тебе пользы, разбойник. Ур-Готоз насытится твоей душой!~ [DN66] */
  IF ~~ THEN EXTERN ~SIMMEON~ 2
END

IF ~  InParty("DORN")
IsValidForPartyDialogue("DORN")
Dead("SIMMEON")
Global("DORNPLOT","GLOBAL",4)
~ THEN BEGIN 24 // from:
  SAY #28442 /* ~Наконец-то, Симмеон мертв, а его покровитель низвергнут! Ур-Готоз будет наслаждаться душами моих предателей! Моя месть свершена!~ [DN71] */
  IF ~~ THEN REPLY #28443 /* ~Что произошло с Симмеоном до сражения? Он выглядел так, будто обладал той же силой, что и ты.~ */ DO ~SetGlobal("DORNPLOT","GLOBAL",5)
~ GOTO 25
  IF ~~ THEN REPLY #28444 /* ~Что теперь будешь делать? Твоя миссия завершена.~ */ DO ~SetGlobal("DORNPLOT","GLOBAL",5)
~ GOTO 26
  IF ~~ THEN REPLY #28445 /* ~Теперь ты можешь избавиться от зла, которое овладело тобой!~ */ DO ~SetGlobal("DORNPLOT","GLOBAL",5)
~ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #28446 /* ~Насколько я понимаю, Симмеон заключил такой же темный договор, как и я, только с другим покровителем, врагом Ур-Готоза.~ [DN73] */
  IF ~~ THEN REPLY #28447 /* ~Ур-Готоз? Кто он вообще такой? Или такое?~ */ GOTO 28
  IF ~~ THEN REPLY #28448 /* ~Похоже, выбор Симмеона был неудачным. Что будешь делать теперь, когда он повержен?~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.1 25.1 28.0 29.0
  SAY #28449 /* ~Я лишь знаю, что Ур-Готоз требует крови, и, следуя путем мести, мне было легко платить эту цену. Но твой путь был еще более кровавым. Возможно, мне стоит продолжить свой путь вместе с тобой. Да, даже просто говоря это, я чувствую одобрение Ур-Готоза. Ты... позволишь мне остаться, <CHARNAME>?~ [DN74] */
  IF ~~ THEN REPLY #28450 /* ~Охотно буду сражаться рядом с тобой плечом к плечу.~ */ GOTO 30
  IF ~~ THEN REPLY #28451 /* ~Пожалуй, нет... Думаю, нам лучше расстаться.~ */ GOTO 80
END

IF ~~ THEN BEGIN 27 // from: 24.2
  SAY #28452 /* ~Что? Думаешь, я пленник? Слабак, ведомый страхом? Нет, я согласился на сделку с Ур-Готозом, зная, что хочу получить, и чем придется расплачиваться. Сила — моя, и поэтому на мне лежат обязательства. И я не пожертвовал бы этим, как и ты не станешь просто так жертвовать своей рукой.~ [DN75] */
  IF ~~ THEN REPLY #28453 /* ~Ты сам должен принять решение, Дорн. Я с уважением отнесусь к этому.~ */ GOTO 30
  IF ~~ THEN REPLY #28454 /* ~Но твоя сила происходит из злого источника.~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 25.0
  SAY #28455 /* ~Ур-Готоз — посторонний для этих королевств. Его интересует наш мир, а меня заинтересовала его сила. Наш договор делает меня орудием в его руках.~ [DN76] */
  IF ~~ THEN REPLY #28444 /* ~Что теперь будешь делать? Твоя миссия завершена.~ */ GOTO 26
END

IF ~~ THEN BEGIN 29 // from: 27.1
  SAY #28456 /* ~«Зло» — любимый термин у вечно причитающих слабаков и побежденных. Что же сделал я? Ну, я очистил мир от банды коварных псов. Сила Ур-Готоза позволила мне совершить то, что многие сочли бы... большим благом. Не раздражай меня такими упрощенными понятиями «морали».~ [DN77] */
  IF ~~ THEN REPLY #28444 /* ~Что теперь будешь делать? Твоя миссия завершена.~ */ GOTO 26
END

IF ~~ THEN BEGIN 30 // from: 26.0 27.0
  SAY #28457 /* ~Хорошо. Давай покинем это место. Мне нужно многое обдумать о своем будущем.~ [DN78] */
  IF ~~ THEN DO ~AddJournalEntry(28458,QUEST_DONE)
~ EXIT
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 7
END

IF ~~ THEN BEGIN 31 // from:
  SAY #28459 /* ~Приму это к сведению, дворф.~ [DN77B] */
  IF ~~ THEN DO ~AddJournalEntry(28458,QUEST_DONE)
~ EXIT
END

IF ~  InParty("DORN")
IsValidForPartyDialogue("DORN")
Global("DORNCDEV2","GLOBAL",2)
~ THEN BEGIN 32 // from:
  SAY #28460 /* ~Хм, Врата Балдура. Это место напоминает мне о Лускане. Оба города кишат нечистью, не достойной даже пресмыкаться у моих ног.~ [DNT100] */
  IF ~~ THEN REPLY #28461 /* ~Лускан? Я так понимаю, у тебя были какие-то дела в этом городе.~ */ GOTO 35
  IF ~~ THEN REPLY #28462 /* ~Жители этого города не обязаны служить тебе, Дорн.~ */ GOTO 33
  IF ~~ THEN REPLY #28463 /* ~У меня нет времени это выслушивать, Дорн.~ */ DO ~SetGlobal("DORNCDEV2","GLOBAL",1)
SetGlobalTimer("DORNTIMER2","GLOBAL",THIRTY_DAYS)
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #28464 /* ~Твоя притворная невинность забавляет, <CHARNAME>. Эти жители по сравнению с нами просто овцы. Мы шагаем по миру как владыки, и слабые дрожат при нашем приближении.~ [DNT101] */
  IF ~~ THEN REPLY #28465 /* ~Там, где ты видишь лишь незначительных пешек, я вижу целый народ, и у каждого из них своя жизнь и своя история. Они ничем не хуже нас.~ */ GOTO 34
  IF ~~ THEN REPLY #30779 /* ~Возможно, ты и ты прав, Дорн. Большинство из них ничего из себя не представляет.~ */ GOTO 41
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #28466 /* ~Тьфу! История мужика, который проснулся, весь день ковал железо, а потом опять лег в постель спать, и так тысячу раз — это вообще не история! Это ничтожно и отвратительно.~ [DNT102] */
  IF ~~ THEN REPLY #28467 /* ~Ну конечно, твоя история значительно лучше. Какова же история Дорна Иль-Кхана?~ */ GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 32.0 41.0
  SAY #28468 /* ~Возможно.~ [DNT104] */
  IF ~~ THEN REPLY #28469 /* ~Если уж мы по одну сторону, мне надо знать о тебе больше.~ */ GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 34.0 35.0
  SAY #28470 /* ~Что касается моего прошлого, тебе следует знать лишь то, что предательство я наказываю. Что же касается настоящего, утешься тем, что никто не встанет между тобой и твоими целями, пока я с тобой.~ [DNT105] */
  IF ~~ THEN REPLY #28471 /* ~Как ты стал таким искусным воином?~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #28472 /* ~После того, как огры напали на мое племя у Хребта Мира, я и моя человеческая мать бежали в Лускан. Там я узнал о нравах... «цивилизованного» народа.~ [DNT106] */
  IF ~~ THEN REPLY #28473 /* ~Что ты можешь рассказать о времени, проведенном со своей прежней группой?~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #28474 /* ~Эти времена были не так уж и плохи. Странствовать по горам, побеждать всех соперников, грабить древние храмы — отличное начало для легенды. Но сейчас кровь, которую я больше всего хочу пролить, течет в жилах моих прежних спутников.~ [DN_28474] */
  IF ~~ THEN REPLY #28475 /* ~Как же так?~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #28476 /* ~Наши соперники, завидовав нашей добыче, пустили слухи, что мы расхитители могил и воры. Местные власти послали наемников, чтобы поймать нас. Симмеон, наш лидер, решил, что пришло время показать нашу силу. Мы разграбили поселение Барроу, убивая мужчин, женщин и детей, чтобы показать их правителям, что с нами шутить не стоит.~ [DN_28476] */
  IF ~~ THEN REPLY #28477 /* ~Что было дальше?~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #28478 /* ~Хм. Возможно, в другой раз, <CHARNAME>.~ */
  IF ~~ THEN DO ~SetGlobal("DORNCDEV2","GLOBAL",3)
SetGlobalTimer("DORNTIMER3","GLOBAL",SEVEN_DAYS)
AddJournalEntry(28479,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 33.1
  SAY #28480 /* ~Да! Мы с тобой не такие, как этот скот. Нашим именам суждено стать известными повсюду!~ [DNT103] */
  IF ~~ THEN REPLY #28481 /* ~До этого ты упоминал Лускан. У тебя были там какие-то дела?~ */ GOTO 35
END

IF ~  Global("DORNCDEV3","GLOBAL",1)
InParty("DORN")
IsValidForPartyDialogue("DORN")
~ THEN BEGIN 42 // from:
  SAY #28482 /* ~Чего ты хочешь? Я не люблю пустые разговоры.~ [DNT121] */
  IF ~~ THEN REPLY #28483 /* ~Мне хотелось бы побольше узнать, что произошло в Барроу.~ */ GOTO 43
  IF ~~ THEN REPLY #28484 /* ~Не обращай внимания, поговорим позже.~ */ DO ~SetGlobal("DORNCDEV3","GLOBAL",0)
SetGlobalTimer("DORNTIMER3","GLOBAL",SEVEN_DAYS)
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #28485 /* ~Хм. Пожалуй, пришло время раскрыть следующую часть моей истории.~ [DNT122] */
  IF ~~ THEN REPLY #28486 /* ~Было бы неплохо.~ */ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #31835 /* ~Местные жители не оказали нам особого сопротивления. Среди них практически не было воинов. Осмелившиеся защищаться, вскоре пали от наших мечей и заклинаний. После этого оставалось лишь вырезать женщин и детей.~ [DNT123] */
  IF ~~ THEN REPLY #28488 /* ~Вырезать целую деревню, чтобы оставить послание, не слишком ли это жестоко?~ */ GOTO 45
  IF ~~ THEN REPLY #28489 /* ~Вы сделали то, что было необходимо. Местному правителю надо было оставить убедительное послание.~ */ GOTO 46
  IF ~~ THEN REPLY #28490 /* ~А что вам еще оставалось? Местному правителю надо было оставить убедительное послание.~ */ GOTO 48
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #28491 /* ~Что за наивность! Я не то, что «допустил» это. Я возглавил атаку! И будь я осторожнее, возможно, всё закончилось бы иначе.~ [DNT124] */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 46 // from: 44.1
  SAY #28492 /* ~Хм. Ну, мы были не из тех, кто берет пленных. Единственный узел, что я умею вязать — петля на шею.~ [DNT125] */
  IF ~~ THEN GOTO 48
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 3
END

IF ~~ THEN BEGIN 47 // from:
  SAY #28493 /* ~Хнычущее дитя типа тебя не смогло бы совершить и наименьшего из моих кровавых деяний.~ [DNT125B] */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 44.2 45.0 46.0 47.0
  SAY #28494 /* ~Мы стояли среди трупов подобно богам разрушения, и я улыбнулся, так как почувствовал экстаз триумфа. Остальные же улыбались совсем по другой причине.~ [DNT126] */
  IF ~~ THEN REPLY #28495 /* ~Ты самое чудовище среди чудовищ.~ */ GOTO 49
  IF ~~ THEN REPLY #28496 /* ~Похоже, это был горький опыт. Почему твои друзья улыбались?~ */ GOTO 50
  IF ~~ THEN REPLY #28497 /* ~У меня дурное предчувствие, что я, кажется, знаю, почему улыбались твои друзья.~ */ GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #28498 /* ~Хм. Может я и есть чудовище. Тебе же лучше, что я сражаюсь на твоей стороне, а не преследую тебя во тьме.~ [DNT127] */
  IF ~~ THEN REPLY #28499 /* ~Нет нужды угрожать мне. Так почему улыбались твои друзья?~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 48.1 48.2 49.0
  SAY #28500 /* ~Как выяснилось, они не были мне друзьями. Резня в Барроу была только половиной плана, который они задумали без меня.~ [DNT128] */
  IF ~~ THEN REPLY #28501 /* ~Какого еще плана?~ */ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #28502 /* ~Даже одни эти воспоминания злят меня, и это опасно для всех... включая тебя. Поговорим позже... когда я успокоюсь.~ [DNT129] */
  IF ~~ THEN DO ~SetGlobal("DORNCDEV3","GLOBAL",2)
SetGlobalTimer("DORNTIMER4","GLOBAL",SEVEN_DAYS)
AddJournalEntry(28503,INFO)
~ EXIT
END

IF ~  InParty("DORN")
IsValidForPartyDialogue("DORN")
Global("DORNCDEV4","GLOBAL",1)
~ THEN BEGIN 52 // from:
  SAY #28504 /* ~Дай угадаю, ты задаешься вопросом, что означали улыбки моих прежних компаньонов после резни в Барроу.~ [DNT131] */
  IF ~~ THEN REPLY #28505 /* ~Да, твоя история заинтриговала меня.~ */ GOTO 53
  IF ~~ THEN REPLY #28506 /* ~Да, так и есть. Я хочу знать, что может причинить боль такому чудовищу, как ты.~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0 52.1
  SAY #28507 /* ~Вместо того чтобы заглушить мольбы павших, мои компаньоны обернули свое оружие против меня. «Нам нужен козел отпущения, — сказал Симмеон. — И мы думаем, что им будешь ты».~ [DNT132] */
  IF ~~ THEN REPLY #28508 /* ~Почему ты?~ */ GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #28509 /* ~Я мог зарубить любого из них, но вместе они одолели меня своими заклинаниями и численным перевесом. Они оставили меня лежащим без сознания среди трупов.~ [DNT136] */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #28510 /* ~Пока я ждал казни в темнице Лускана, я понял план Симмеона. Если местные правители поверят, что поймали лидера группы, они прекратят преследование.~ [DNT138] */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #28511 /* ~Симмеон бросил меня, чтобы я в одиночку носил клеймо мясника Барроу. В тот день родилась моя истинная ненависть. Я поклялся отомстить им всем.~ [DNT139] */
  IF ~~ THEN GOTO 58
  IF ~  IsValidForPartyDialogue("KIVAN")
~ THEN EXTERN ~KIVANJ~ 7
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~EDWINJ~ 19
END

IF ~~ THEN BEGIN 57 // from:
  SAY #28512 /* ~Если ты устал от моего голоса, маг, я могу отрезать тебе уши.~ [DNT135B] */
  IF ~~ THEN EXTERN ~EDWINJ~ 20
END

IF ~~ THEN BEGIN 58 // from: 56.0
  SAY #28513 /* ~Целый месяц я гнил в этой тьме. Мои уши были заполнены пищанием крыс и руганью стражников, которой они осыпали меня... и их ненависть делала мою лишь сильнее.~ [DNT140] */
  IF ~~ THEN REPLY #28514 /* ~Как ты сбежал из тюрьмы?~ */ GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #28515 /* ~Замолкни, двуногое существо. Это тебе захотелось услышать мою историю. И рассказывая ее, я вспоминаю гнев, который ощущал в те дни, так что не перебивай. Слушай внимательно, потому что оставшуюся часть истории я расскажу только один раз.~ [DNT141] */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.0
  SAY #28516 /* ~Моя ненависть к Симмеону и остальным проникла так глубоко... что некто за пределами этого мира почувствовал ее. Жестокое и могущественное существо откликнулось на мое желание мести.~ [DNT142] */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 60.0
  SAY #28517 /* ~Это потустороннее существо предложило мне сделку. В обмен на силу сломать оковы на моих руках и отомстить своим предателям, я стану его поборником в мире смертных. Души убитых мной будут утолять его голод.~ [DNT143] */
  IF ~~ THEN GOTO 64
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 3
END

IF ~~ THEN BEGIN 62 // from:
  SAY #28518 /* ~У тебя проблемы с полуорками, дроу? Пожалуй, тебя следует провести через Врата Балдура и посмотреть, какую реакцию вызовет твоя внешность.~ [DNT143B] */
  IF ~~ THEN EXTERN ~VICONJ~ 4
END

IF ~~ THEN BEGIN 63 // from:
  SAY #28519 /* ~Ты сможешь найти утешение в их желании, когда они сожгут тебя на костре. Вот что бывает, когда судишь других по внешнему виду.~ [DNT143D] */
  IF ~~ THEN EXTERN ~VICONJ~ 5
END

IF ~~ THEN BEGIN 64 // from: 61.0
  SAY #28520 /* ~Как только я заключил сделку, настала моя очередь заставить тюремщиков страдать. Вырвавшись из клетки, я убивал всех на своем пути, останавливаясь только, чтобы уделить особое внимание своим мучителям.~ [DNT144] */
  IF ~~ THEN DO ~SetGlobal("DORNCDEV4","GLOBAL",-1)
SetGlobalTimer("DORN_SAFANA","GLOBAL",ONE_DAY)
AddJournalEntry(28521,INFO)
~ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #28522 /* ~Шепча мне из своего далекого мира, мой покровитель привел меня к тебе, <CHARNAME>. Он предвидел великие дела, если мы будем сражаться плечом к плечу.~ [DNT146] */
  IF ~~ THEN REPLY #28078 /* ~Хорошо.~ */ EXIT
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 2
END

IF ~~ THEN BEGIN 66 // from:
  SAY #28523 /* ~А что бы ты сделала? Позволила бы палачу отрубить тебе голову? Я владею силами, на которые тебе даже рассчитывать не стоит. Будь мне надо, я мог бы затмить тебя, как поборник твоего же бога.~ [DNT146B] */
  IF ~~ THEN EXTERN ~BRANWJ~ 3
END

IF ~  InParty("DORN")
IsValidForPartyDialogue("DORN")
Global("DORNCDEV5","GLOBAL",2)
~ THEN BEGIN 67 // from:
  SAY #28524 /* ~Мне с трудом в это верится. Ты порождение самого Баала! Ур-Готоз был мудр, раз связал наши судьбы. Подумай о реках крови, которые мы сможем пролить в этих королевствах!~ [DNT150] */
  IF ~~ THEN REPLY #28525 /* ~Я не собираюсь идти по стопам своего отца. И не стану потакать его злому наследию.~ */ GOTO 68
  IF ~~ THEN REPLY #28526 /* ~Хотя перспектива божественного наследия меня интригует, не могу сказать, что мне по душе его источник.~ */ GOTO 69
  IF ~~ THEN REPLY #28527 /* ~Да, я собираюсь в полной мере использовать свое наследие.~ */ GOTO 71
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #28528 /* ~Тебе стоит принять этот путь. Какой подарок — иметь в своих венах кровь темного бога! Нежели ты не понимаешь своих возможностей? Мы могли бы заставить замолчать всех, кто выступит против нас! И никто не посмел бы усомниться в моем происхождении!~ [DNT151] */
  IF ~~ THEN REPLY #28529 /* ~Твоя окончательная судьба меня не волнует, Дорн. Я не собираюсь вечно тащить тебя за собой.~ */ GOTO 70
  IF ~~ THEN REPLY #28530 /* ~Возможно, ты прав, но я не стану злоупотреблять своим наследием.~ */ GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 67.1 68.1
  SAY #30811 /* ~Разве ты не понимаешь, что источник твоей божественной сущности не имеет значения? Баал МЕРТВ! Говорю тебе, кровь бога — это кровь бога. И ее происхождение не важно.~ [DNT152] */
  IF ~~ THEN REPLY #30812 /* ~Возможно, ты сможешь поделиться со мной мудростью, когда признаешь свое происхождение от ныне мертвого бога, который предвидел свою смерть и оставил после себя множество смертных потомков по всем королевствам. А до тех пор я не хочу слышать твое бормотание.~ */ GOTO 70
  IF ~~ THEN REPLY #30813 /* ~Ты прав. Мне надо принять этот дар.~ */ GOTO 71
END

IF ~~ THEN BEGIN 70 // from: 68.0 69.0
  SAY #28533 /* ~Хм... Вижу, до тебя не достучишься. Если бы я не принял предложение Ур-Готоза, никогда бы не достиг такого величия, так что подумай.~ [DNT153] */
  IF ~~ THEN DO ~SetGlobal("DORNCDEV5","GLOBAL",-1)
~ JOURNAL #28536 /* ~Правая рука тьмы
Дорн стал проявлять сильный интерес к моему происхождению от Баала. Кажется, он не понимает, насколько меня тревожит мое наследие.~ */ EXIT
END

IF ~~ THEN BEGIN 71 // from: 67.2 69.1
  SAY #28534 /* ~Да! Я уже вижу это. Великая судьба ждет тебя. Не забывай тех, кто проливал за тебя кровь, когда, наконец, возвысишься.~ [DNT154] */
  IF ~~ THEN REPLY #28535 /* ~Посмотрим.~ */ DO ~SetGlobal("DORNCDEV5","GLOBAL",-1)
~ JOURNAL #30818 /* ~Верный помощник
Дорн стал проявлять сильный интерес к моему происхождению от Баала. Кажется, он представляет себя моей правой рукой, действуя в честь и славу следующего бога убийств.~ */ EXIT
END

IF ~~ THEN BEGIN 72 // from:
  SAY #28537 /* ~Я не отрицаю своих лишений и не ищу твоего сочувствия.~ [DN115] */
  IF ~~ THEN EXTERN ~SAFANJ~ 8
END

IF ~~ THEN BEGIN 73 // from:
  SAY #28538 /* ~Шаг назад, женщина. Ловкие руки могут соблазнить других мужчин, но я вижу для чего они... средства для воровства. Еще раз увижу тебя около моего снаряжения, перережу горло.~ [DN117] */
  IF ~~ THEN EXTERN ~SAFANJ~ 9
END

IF ~~ THEN BEGIN 74 // from:
  SAY #28539 /* ~У меня нет времени разбираться с такими, как ты.~ [DN120] */
  IF ~~ THEN EXTERN ~SHARTJ~ 5
END

IF ~~ THEN BEGIN 75 // from:
  SAY #28540 /* ~Защищайся, девка, или я вырежу душу из твоей хилой плоти!~ [DN122] */
  IF ~~ THEN EXTERN ~SHARTJ~ 6
END

IF ~~ THEN BEGIN 76 // from:
  SAY #28541 /* ~Это нечестный поединок, женщина. Сразись со мной после дня отдыха только с мечом в руке, и тогда посмотрим, кто из нас лучший боец. Я и так уже весь на взводе.~ [DN125] */
  IF ~~ THEN DO ~SetGlobal("DORN_SHARTEEL_FIGHT","GLOBAL",5)
ActionOverride("Sharteel",ClearActions("Sharteel"))
ClearActions(Myself)
~ EXIT
END

IF ~~ THEN BEGIN 77 // from:
  SAY #28542 /* ~Что ты..?!~ [DN127] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 78 // from:
  SAY #28543 /* ~Ха-ха... ХА-ХА-ХА-ХА-ХА! Жалкий коротышка, ты думал, что своим ошеломительным представлением сможешь украсть мою силу? Да уж, не будь это так смешно, я бы растоптал тебя всмятку!~ [DN130] */
  IF ~~ THEN EXTERN ~TIAXJ~ 5
END

IF ~~ THEN BEGIN 79 // from:
  SAY #28544 /* ~Отвали, насекомое.~ [DN132] */
  IF ~~ THEN EXIT
END

IF ~  !InParty("DORN")
~ THEN BEGIN 80 // from: 26.1
  SAY #28545 /* ~У тебя либо проблемы с головой, либо ты так шутишь, <CHARNAME>, а я не воспринимаю подобного юмора. Я вернусь в гостиницу «Дружеская рука», пока ты не придешь в себя.~ [DN70] */
  IF ~~ THEN REPLY #28546 /* ~Возможно, когда-нибудь мы еще попутешествуем вместе, Дорн.~ */ DO ~SetGlobal("DORNPARTY","GLOBAL",0)
SetDialogue("DORNP")
ChangeEnemyAlly("DORN",NEUTRAL)
EscapeAreaMove("AR2301",1132,727,S)
~ EXIT
  IF ~~ THEN REPLY #28547 /* ~Погоди! Это ошибка. Пожалуйста, останься.~ */ DO ~SetGlobal("DORNPARTY","GLOBAL",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 81 // from:
  SAY #28355 /* ~Я тебе не прислуга. Сам иди за своим элем!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 82 // from:
  SAY #30354 /* ~А тебя не беспокоит, что было бы ошибкой вести за собой кого-то еще? Тебя ведь могут и предать.~ [DNR101] */
  IF ~~ THEN REPLY #30355 /* ~Любой, кто встанет у меня на пути, умрет.~ */ GOTO 83
  IF ~~ THEN REPLY #30356 /* ~Мне начать беспокоиться насчет тебя, Дорн?~ */ GOTO 84
  IF ~~ THEN REPLY #30357 /* ~Подозреваешь кого-то?~ */ GOTO 87
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #30358 /* ~Похвально. Мои предатели оставили меня жить, но твои могут не допустить такой ошибки.~ [DNR102] */
  IF ~~ THEN REPLY #30359 /* ~Никто не выживет, встав у меня на пути.~ */ GOTO 85
  IF ~~ THEN REPLY #30364 /* ~И как же они допустили такую ошибку?~ */ GOTO 86
  IF ~~ THEN REPLY #30361 /* ~Подозреваешь кого-то?~ */ GOTO 87
END

IF ~~ THEN BEGIN 84 // from: 82.1
  SAY #30362 /* ~Пока твое руководство будет таким же сильным и уверенным, можешь во мне не сомневаться.~ [DNR103] */
  IF ~~ THEN REPLY #30363 /* ~Никто не выживет, встав у меня на пути.~ */ GOTO 85
  IF ~~ THEN REPLY #30360 /* ~Кто станет меня предавать? Меня ведь все обожают.~ */ GOTO 87
  IF ~~ THEN REPLY #30365 /* ~А есть кто-то, кому мне не стоит доверять?~ */ GOTO 87
END

IF ~~ THEN BEGIN 85 // from: 83.0 84.0
  SAY #30366 /* ~Это хорошо, но предательство обычно происходит в самый неожиданный момент, так что будь начеку.~ [DNR104] */
  IF ~~ THEN REPLY #30367 /* ~Как думаешь, за кем мне следует присматривать?~ */ GOTO 87
  IF ~~ THEN REPLY #30368 /* ~Что-то мне подсказывает, что ты был недоверчив еще до того, как Симмеон предал тебя.~ */ GOTO 115
END

IF ~~ THEN BEGIN 86 // from: 83.1
  SAY #30369 /* ~Они недооценили силу моего гнева, что настигнет их за предательство.~ [DNR105] */
  IF ~~ THEN REPLY #30367 /* ~Как думаешь, за кем мне следует присматривать?~ */ GOTO 87
  IF ~~ THEN REPLY #30368 /* ~Что-то мне подсказывает, что ты был недоверчив еще до того, как Симмеон предал тебя.~ */ GOTO 115
END

IF ~~ THEN BEGIN 87 // from: 82.2 83.2 84.1 84.2 85.0 86.0
  SAY #30370 /* ~Раз ты спрашиваешь...~ [DNR106] */
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 6
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 15
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 3
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 10
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 6
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 5
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 88 // from:
  SAY #30372 /* ~У меня не вызывают доверия ни намерения этой ведьмы, ни ее фальшивая демонстрация честности.~ [DNR106B] */
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 6
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 15
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 3
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 10
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 6
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 5
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 89 // from:
  SAY #30374 /* ~Эта всего лишь глупое дитя.~ [DNR106D] */
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 15
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 3
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 10
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 6
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 5
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 90 // from:
  SAY #30376 /* ~Кто-нибудь чихнет, и этот трусливый заика тут же сдастся.~ [DNR106F] */
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 15
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 3
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 10
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 6
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 5
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 91 // from:
  SAY #30378 /* ~Могучий воин, но любит свою «песчаную крысу» больше всего остального.~ [DNR106H] */
  IF ~~ THEN EXTERN ~MINSCJ~ 15
END

IF ~~ THEN BEGIN 92 // from:
  SAY #30380 /* ~Я и не собирался угрожать твоему... хомяку.~ [DNR106J] */
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 3
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 10
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 6
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 5
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 93 // from:
  SAY #30382 /* ~Миниатюрный вор? Разве тут могут быть еще какие-то вопросы?~ [DNR106L] */
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 10
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 6
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 5
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 94 // from:
  SAY #30384 /* ~Хотелось бы взглянуть, куда направлен его лук.~ [DNR106N] */
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 6
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 5
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 95 // from:
  SAY #30386 /* ~Этот уже доказал, что любовь — его слабость.~ [DNR106P] */
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 5
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 96 // from:
  SAY #30388 /* ~Этот эльф постоянно бубнит о гибели и поражении.~ [DNR107B] */
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 97 // from:
  SAY #30390 /* ~Прекрасная воительница, но в первую очередь она служит своему богу, а не тебе.~ [DNR107D] */
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 2
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 98 // from:
  SAY #30392 /* ~Эта слишком сильно озабочена корнями и белками.~ [DNR107F] */
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 10
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 99 // from:
  SAY #30394 /* ~Эта служит Арфистам, а не тебе.~ [DNR107H] */
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 5
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 100 // from:
  SAY #30396 /* ~Эта предала своего отца. Предаст и тебя. И прислушайся, как она говорит о заговоре.~ [DNR107J] */
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 4
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 101 // from:
  SAY #30398 /* ~Этот тщеславный дурак верен только самому себе.~ [DNR107L] */
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 2
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 102 // from:
  SAY #30400 /* ~Никогда не доверяй тем, кто имеет дело с иллюзиями.~ [DNR107N] */
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 9
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 103 // from:
  SAY #30402 /* ~Эта использует свои хитрости, чтобы манипулировать мужчинами. Ей нельзя доверять.~ [DNR108B] */
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 21
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 104 // from:
  SAY #30404 /* ~Слышишь это? Красный Волшебник выжидает подходящее время, чтобы заполучить власть.~ [DNR108D] */
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 8
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 105 // from:
  SAY #30406 /* ~Этот дворф любит только золото. Кто угодно сможет его подкупить.~ [DNR108F] */
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 17
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 106 // from:
  SAY #30408 /* ~Этот соблазнитель живет за счет женщин, которых облапошивает.~ [DNR108H] */
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 7
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 107 // from:
  SAY #30410 /* ~Этот мелкий злодей по-своему полезен, но не поворачивайся к нему спиной.~ [DNR108J] */
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 108 // from:
  SAY #30412 /* ~Эта дроу служит только своей темной богине.~ [DNR108L] */
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 8
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 109 // from:
  SAY #30414 /* ~Ее ненависть к мужчинам делает ее непредсказуемой.~ [DNR108N] */
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 6
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 110 // from:
  SAY #30416 /* ~Мне надо добавить что-то еще?~ [DNR108P] */
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 8
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 111 // from:
  SAY #30418 /* ~Никогда не доверяй сумасшедшим.~ [DNR108R] */
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 112 // from:
  SAY #30420 /* ~Служители духовенства всегда скрывают свои истинные мотивы за банальностями.~ [DNR108T] */
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 113 // from:
  SAY #30422 /* ~Даже если это правда, ты не можешь доверять ее необузданной магии.~ [DNR108V] */
  IF ~~ THEN GOTO 114
END

IF ~~ THEN BEGIN 114 // from: 113.0
  SAY #30423 /* ~Как видишь, нельзя доверять даже тем, кто находится совсем рядом.~ [DNR111] */
  IF ~~ THEN REPLY #30424 /* ~Какие-то мрачные перспективы.~ */ GOTO 115
  IF ~~ THEN REPLY #30425 /* ~Ты ко всем относился с подозрением еще до предательства Симмеона, так ведь?~ */ GOTO 116
  IF ~~ THEN REPLY #30426 /* ~Ты прав. Никому нельзя доверять.~ */ GOTO 118
END

IF ~~ THEN BEGIN 115 // from: 85.1 86.1 114.0
  SAY #30427 /* ~Зато реальные.~ [DNR112] */
  IF ~~ THEN GOTO 116
END

IF ~~ THEN BEGIN 116 // from: 114.1 115.0
  SAY #30428 /* ~Я был слишком доверчив к шайке Симмеона. Они скрывали ненависть к моему происхождению и делали вид, что являются мне друзьями.~ [DNR113] */
  IF ~~ THEN GOTO 117
END

IF ~~ THEN BEGIN 117 // from: 116.0
  SAY #30429 /* ~Больше никогда не позволю так себя обманывать.~ [DNR114] */
  IF ~~ THEN REPLY #30430 /* ~Ты мне друг.~ */ EXIT
  IF ~~ THEN REPLY #30431 /* ~Не обязательно быть друзьями. Достаточно лишь доверять друг другу.~ */ EXIT
  IF ~~ THEN REPLY #30432 /* ~Хорошо. В моей компании дураков не будет.~ */ EXIT
END

IF ~~ THEN BEGIN 118 // from: 114.2
  SAY #30433 /* ~Слабые боятся сильных, их страх приводит к неволе или отчаянию. Такие, как ты или я, находясь в отчаянии всегда должны остерегаться предательства.~ [DNR115] */
  IF ~~ THEN REPLY #30434 /* ~Ты можешь доверять мне.~ */ GOTO 120
  IF ~~ THEN REPLY #30435 /* ~Только дурак может попытаться предать меня.~ */ GOTO 121
  IF ~~ THEN REPLY #30436 /* ~Пока служишь мне, тебе не нужно ничего бояться.~ */ GOTO 122
END

IF ~~ THEN BEGIN 119 // from:
  SAY #30437 /* ~Хм. Если однажды это подтвердится, я не окажусь снова обманутым.~ [DNR116] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 120 // from: 118.0
  SAY #30438 /* ~Хм. Возможно, сильные могут доверять сильным, но это еще надо доказать.~ [DNR117] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 121 // from: 118.1
  SAY #30439 /* ~Ты можешь принимать дураков в свою компанию, но я не один из них.~ [DNR118] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 122 // from: 118.2
  SAY #30440 /* ~Не путай мое сотрудничество с повинностью. Я ни перед кем не преклоню колени.~ [DNR119] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 123 // from:
  SAY #30441 /* ~Хм. Ты много времени тратишь на разговоры с теми, кого мы могли бы легко смести с нашего пути. Ты можешь верить только их поступкам, а не словам.~ [DNR121] */
  IF ~~ THEN REPLY #30442 /* ~Не все из них преследуют корыстные цели.~ */ GOTO 124
  IF ~~ THEN REPLY #30443 /* ~Порой проще поговорить, чем драться.~ */ GOTO 125
  IF ~~ THEN REPLY #30444 /* ~Ты сомневаешься в правильности моих решений?~ */ GOTO 126
END

IF ~~ THEN BEGIN 124 // from: 123.0
  SAY #30445 /* ~Нельзя проявлять такую доверчивость! Все по-своему лгут.~ [DNR122] */
  IF ~~ THEN REPLY #30446 /* ~Даже ты?~ */ GOTO 127
  IF ~~ THEN REPLY #30447 /* ~Я не лгу. Я — образец честности.~ */ GOTO 128
  IF ~~ THEN REPLY #30448 /* ~Если лжешь мне, я тебя в землю закопаю.~ */ GOTO 129
END

IF ~~ THEN BEGIN 125 // from: 123.1
  SAY #30449 /* ~Хм. Для кого-то может и так, но только не для Дорна Иль-Кхана.~ [DNR123] */
  IF ~~ THEN REPLY #30450 /* ~Даже не знаю. Для полуорка ты слишком четко выражаешь свои мысли.~ */ GOTO 130
  IF ~~ THEN REPLY #30451 /* ~Мне нравится, когда ты говоришь о себе в третьем лице. От этого аж мурашки по коже.~ */ GOTO 131
  IF ~~ THEN REPLY #30452 /* ~Тогда заткнись и не мешай мне ни с кем разговаривать.~ */ GOTO 129
END

IF ~~ THEN BEGIN 126 // from: 123.2
  SAY #30453 /* ~А что, если так?~ [DNR124] */
  IF ~~ THEN REPLY #30454 /* ~Значит я буду уделять должное внимание услышанным от тебя словам.~ */ GOTO 132
  IF ~~ THEN REPLY #30455 /* ~Боюсь, тогда я убедительно попрошу тебя уйти.~ */ EXIT
  IF ~~ THEN REPLY #30456 /* ~Я прикончу тебя, если будешь сомневаться во мне.~ */ GOTO 129
END

IF ~~ THEN BEGIN 127 // from: 124.0
  SAY #30457 /* ~За меня говорит мой клинок, а он всегда говорит правду.~ [DNR125] */
  IF ~~ THEN REPLY #30458 /* ~Ну и Дорн, ты прямо поэт!~ */ GOTO 129
  IF ~~ THEN REPLY #30459 /* ~Я аж дрожать начинаю, когда ты так жестко говоришь.~ */ GOTO 131
  IF ~~ THEN REPLY #30460 /* ~Напомни своему клинку, что здесь последнее слово за мной.~ */ GOTO 129
END

IF ~~ THEN BEGIN 128 // from: 124.1
  SAY #30461 /* ~Не может этого быть! Даже такие, как ты, порой обманывают, хотя бы самих себя.~ [DNR126] */
  IF ~~ THEN REPLY #30462 /* ~Верно подмечено.~ */ GOTO 135
  IF ~~ THEN REPLY #30463 /* ~Ты действительно в этом уверен, Дорн? Может, ты обманываешь сам себя прямо сейчас?~ */ GOTO 130
  IF ~~ THEN REPLY #30464 /* ~Ты скоро станешь трупом, если не перестанешь обвинять меня во лжи.~ */ GOTO 129
END

IF ~~ THEN BEGIN 129 // from: 124.2 125.2 126.2 127.0 127.2 128.2 130.1 130.2
  SAY #30465 /* ~Как смеешь ты говорить мне что-то подобное? Этим ты подвергаешь себя опасности.~ [DNR127] */
  IF ~~ THEN REPLY #30466 /* ~Э-э, возможно, у меня вырвались не те слова. Только не бей меня!~ */ GOTO 135
  IF ~~ THEN REPLY #30467 /* ~Если не можешь соблюдать дисциплину, я больше в тебе не нуждаюсь.~ */ GOTO 133
  IF ~~ THEN REPLY #30468 /* ~Я не подвергаю себя опасности, Дорн. Я и есть опасность.~ */ GOTO 136
END

IF ~~ THEN BEGIN 130 // from: 125.0 128.1
  SAY #30469 /* ~Что? Ты смеешь насмехаться надо мной?~ [DNR128] */
  IF ~~ THEN REPLY #30470 /* ~Нет.~ */ GOTO 135
  IF ~~ THEN REPLY #30471 /* ~Возможно.~ */ GOTO 129
  IF ~~ THEN REPLY #30472 /* ~Да.~ */ GOTO 129
END

IF ~~ THEN BEGIN 131 // from: 125.1 127.1
  SAY #30473 /* ~Чего? Что это ты имеешь в виду?~ [DNR129] */
  IF ~~ THEN REPLY #30474 /* ~Я имею в виду, что ты достойный спутник.~ */ GOTO 137
  IF ~~ THEN REPLY #30475 /* ~Я имею в виду, что мне плевать, что о тебе говорят другие. Ты — мой типаж черного стража.~ */ GOTO 138
  IF ~~ THEN REPLY #30476 /* ~Я имею в виду, чтобы ты никогда не менялся. Ты нравишься мне таким, какой ты есть.~ */ GOTO 165
END

IF ~~ THEN BEGIN 132 // from: 126.0
  SAY #30477 /* ~Хм. Я был о тебе лучшего мнения.~ [DNR130] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 133 // from: 129.1
  SAY #30478 /* ~Хочешь, чтобы я ушел?~ [DNR131] */
  IF ~~ THEN REPLY #30479 /* ~Да. Убирайся отсюда.~ */ GOTO 134
  IF ~~ THEN REPLY #30480 /* ~Нет, не сейчас.~ */ GOTO 135
END

IF ~~ THEN BEGIN 134 // from: 133.0
  SAY #30481 /* ~Я оставлю тебя, если таково твое желание.~ [DNR132] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 135 // from: 128.0 129.0 130.0 133.1
  SAY #30482 /* ~Твоя неуверенность — признак слабости. Тебе надо быть решительнее. Показывать свою силу!~ [DNR133] */
  IF ~~ THEN REPLY #30483 /* ~Чтобы быть сильнее, я окружаю себя союзниками.~ */ GOTO 166
  IF ~~ THEN REPLY #30484 /* ~Это мне и хотелось услышать. Это была проверка, Дорн. Ты прошел ее.~ */ GOTO 167
  IF ~~ THEN REPLY #30485 /* ~Сила зачастую оказывается внушительнее, когда сокрыта. Не стоит недооценивать ни мою силу, ни мою хитрость.~ */ GOTO 168
END

IF ~~ THEN BEGIN 136 // from: 129.2
  SAY #30486 /* ~Хм. Да, так и есть. Только ты в состоянии одолеть меня. Именно поэтому я и решил остаться с тобой.~ [DNR134] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 137 // from: 131.0
  SAY #30487 /* ~Хм. Достойный спутник. Хотелось бы мне верить...~ [DNR135] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 138 // from: 131.1
  SAY #30488 /* ~И что другие говорят обо мне? Кто осмелился обо мне сплетничать?~ [DNR136] */
  IF ~~ THEN REPLY #30489 /* ~Забудь об этом, Дорн. Мне не нужны лишние проблемы.~ */ EXIT
  IF ~~ THEN REPLY #30490 /* ~Никто ничего не говорил. Я просто подшучиваю над тобой.~ */ EXIT
  IF ~~ THEN REPLY #30491 /* ~Никто ничего не говорил. Это просто такое выражение.~ */ EXIT
  IF ~  InParty("DYNAHEIR")
~ THEN REPLY #30492 /* ~Это была Динахейр.~ */ EXTERN ~DYNAHJ~ 15
  IF ~  InParty("IMOEN")
~ THEN REPLY #30493 /* ~Это была Имоен.~ */ EXTERN ~IMOEN2~ 7
  IF ~  InParty("KHALID")
~ THEN REPLY #30494 /* ~Это был Кхалид.~ */ EXTERN ~KHALIJ~ 10
  IF ~  InParty("MINSC")
~ THEN REPLY #30495 /* ~Это был Минск.~ */ EXTERN ~MINSCJ~ 16
  IF ~  InParty("MINSC")
~ THEN REPLY #30496 /* ~Это был Бу.~ */ EXTERN ~MINSCJ~ 17
  IF ~  InParty("ALORA")
~ THEN REPLY #30497 /* ~Это была Алора.~ */ EXTERN ~ALORAJ~ 4
  IF ~  InParty("CORAN")
~ THEN REPLY #30498 /* ~Это был Коран.~ */ EXTERN ~CORANJ~ 11
  IF ~  InParty("KIVAN")
~ THEN REPLY #30499 /* ~Это был Киван.~ */ EXTERN ~KIVANJ~ 7
  IF ~  InParty("XAN")
~ THEN REPLY #30500 /* ~Это был Ксан.~ */ EXTERN ~XANJ~ 6
  IF ~  InParty("BRANWEN")
~ THEN REPLY #30501 /* ~Это была Бранвен.~ */ EXTERN ~BRANWJ~ 6
  IF ~  InParty("FALDORN")
~ THEN REPLY #30502 /* ~Это была Фалдорн.~ */ EXTERN ~FALDOJ~ 3
  IF ~  InParty("JAHEIRA")
~ THEN REPLY #30503 /* ~Это была Джахейра.~ */ EXTERN ~JAHEIJ~ 11
  IF ~  InParty("SKIE")
~ THEN REPLY #30504 /* ~Это была Ски.~ */ EXTERN ~SKIEJ~ 6
  IF ~  InParty("GARRICK")
~ THEN REPLY #30505 /* ~Это был Гаррик.~ */ EXTERN ~GARRIJ~ 5
  IF ~  InParty("QUAYLE")
~ THEN REPLY #30506 /* ~Это был Квейл.~ */ EXTERN ~QUAYLJ~ 3
  IF ~  InParty("SAFANA")
~ THEN REPLY #30507 /* ~Это была Сафана.~ */ EXTERN ~SAFANJ~ 10
  IF ~  InParty("EDWIN")
~ THEN REPLY #30508 /* ~Это был Эдвин.~ */ EXTERN ~EDWINJ~ 22
  IF ~  InParty("KAGAIN")
~ THEN REPLY #30509 /* ~Это был Кагайн.~ */ EXTERN ~KAGAIJ~ 9
  IF ~  InParty("ELDOTH")
~ THEN REPLY #30510 /* ~Это был Элдот.~ */ EXTERN ~ELDOTJ~ 18
  IF ~  InParty("MONTARON")
~ THEN REPLY #30511 /* ~Это был Монтарон.~ */ EXTERN ~MONTAJ~ 8
  IF ~  InParty("VICONIA")
~ THEN REPLY #30512 /* ~Это была Викония.~ */ EXTERN ~VICONJ~ 19
  IF ~  InParty("SHARTEEL")
~ THEN REPLY #30513 /* ~Это была Шар-Тил.~ */ EXTERN ~SHARTJ~ 9
  IF ~  InParty("TIAX")
~ THEN REPLY #30514 /* ~Это был Тиакс.~ */ EXTERN ~TIAXJ~ 7
  IF ~  InParty("XZAR")
~ THEN REPLY #30515 /* ~Это был Кзар.~ */ EXTERN ~XZARJ~ 9
  IF ~  InParty("RASAAD")
~ THEN REPLY #30516 /* ~Это был Расаад.~ */ EXTERN ~RASAADJ~ 116
  IF ~  InParty("NEERA")
~ THEN REPLY #30517 /* ~Это была Нира.~ */ EXTERN ~NEERAJ~ 153
END

IF ~~ THEN BEGIN 139 // from:
  SAY #30519 /* ~Умри, ведьма!~ [DNR201A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 140 // from:
  SAY #30521 /* ~Умри, жеманное дитя!~ [DNR202A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 141 // from:
  SAY #30523 /* ~Умри, заикающийся заморыш!~ [DNR203A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 142 // from:
  SAY #30525 /* ~Умри, олух!~ [DNR204A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 143 // from:
  SAY #30527 /* ~Умри, олух!~ [DNR205A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 144 // from:
  SAY #30529 /* ~Никогда не доверяй полуросликам. Умри, клеветница!~ [DNR206A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 145 // from:
  SAY #30531 /* ~Умри, полуэльф!~ [DNR207A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 146 // from:
  SAY #30533 /* ~Умри, эльф!~ [DNR208A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 147 // from:
  SAY #30535 /* ~Умри, чародей!~ [DNR209A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 148 // from:
  SAY #30537 /* ~Умри, воинственная сука!~ [DNR210A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 149 // from:
  SAY #30539 /* ~Умри, друидка!~ [DNR211A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 150 // from:
  SAY #30541 /* ~Умри, Арфистка!~ [DNR212A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 151 // from:
  SAY #30543 /* ~Умри, воровка!~ [DNR213A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 152 // from:
  SAY #30545 /* ~Умри, менестрель!~ [DNR214A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 153 // from:
  SAY #30547 /* ~Умри, гном!~ [DNR215A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 154 // from:
  SAY #30549 /* ~Умри, соблазнительница!~ [DNR216A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 155 // from:
  SAY #30551 /* ~Умри, Красный Волшебник!~ [DNR217A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 156 // from:
  SAY #30553 /* ~Умри, дворф!~ [DNR218A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 157 // from:
  SAY #30555 /* ~Умри, псина!~ [DNR219A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 158 // from:
  SAY #30557 /* ~Умри, полурослик!~ [DNR220A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 159 // from:
  SAY #30559 /* ~Умри, дроу!~ [DNR221A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 160 // from:
  SAY #30561 /* ~Умри, сука!~ [DNR222A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 161 // from:
  SAY #30563 /* ~Умри, назойливый клещ!~ [DNR223A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 162 // from:
  SAY #30565 /* ~Умри, псих!~ [DNR224A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 163 // from:
  SAY #30567 /* ~Умри, монах!~ [DNR225A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 164 // from:
  SAY #30569 /* ~Умри, колдунья!~ [DNR226A] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 165 // from: 131.2
  SAY #30570 /* ~Хм. Не доверяю я таким чувствам других, но... возможно, мы с тобой... А, хватит этих глупостей!~ [DNR137] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 166 // from: 135.0
  SAY #30571 /* ~Значит, я был о тебе неверного мнения. Хм. Это разочаровывает.~ [DNR138] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 167 // from: 135.1
  SAY #30572 /* ~Ты смеешь проверять меня? Шутки со мной добром для тебя не кончатся.~ [DNR139] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 168 // from: 135.2
  SAY #30573 /* ~Хм. Твои аргументы... убедительны. Хитрость тоже своего рода сила. Теперь у меня появилась пища для размышлений.~ [DNR140] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 169 // from:
  SAY #30574 /* ~Вот так. Теперь никто больше не будет распускать язык.~ [DNR151] */
  IF ~~ THEN REPLY #30575 /* ~А тебе не кажется, что ты слишком погорячился?~ */ GOTO 170
  IF ~~ THEN REPLY #30576 /* ~Спасибо, что сделал это сам, сэкономив мои силы.~ */ GOTO 171
  IF ~~ THEN REPLY #30577 /* ~То же самое я сделаю с каждым, кто будет шептаться за моей спиной... включая тебя, Дорн.~ */ GOTO 172
END

IF ~~ THEN BEGIN 170 // from: 169.0
  SAY #30578 /* ~Я не терплю непочтительность от нижестоящих по положению. Тебе тоже не советую.~ [DNR152] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 171 // from: 169.1
  SAY #30579 /* ~Не за что. Если тебе нужно будет еще кого-нибудь убить, только скажи.~ [DNR153] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 172 // from: 169.2
  SAY #30580 /* ~Я и не ожидал меньшего. Милосердие порождает неуважение.~ [DNR154] */
  IF ~~ THEN EXIT
END

IF ~  Global("DORN_ROMANCE_1","LOCALS",1)
~ THEN BEGIN 173 // from:
  SAY #30354 /* ~А тебя не беспокоит, что было бы ошибкой вести за собой кого-то еще? Тебя ведь могут и предать.~ [DNR101] */
  IF ~~ THEN REPLY #30355 /* ~Любой, кто встанет у меня на пути, умрет.~ */ DO ~SetGlobal("DORN_ROMANCE_1","LOCALS",2)
~ GOTO 174
  IF ~~ THEN REPLY #30356 /* ~Мне начать беспокоиться насчет тебя, Дорн?~ */ DO ~SetGlobal("DORN_ROMANCE_1","LOCALS",2)
~ GOTO 175
  IF ~  OR(28)
IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("IMOEN")
IsValidForPartyDialogue("KHALID")
IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("ALORA")
IsValidForPartyDialogue("CORAN")
IsValidForPartyDialogue("KIVAN")
IsValidForPartyDialogue("XAN")
IsValidForPartyDialogue("BRANWEN")
IsValidForPartyDialogue("FALDORN")
IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("SKIE")
IsValidForPartyDialogue("GARRICK")
IsValidForPartyDialogue("QUAYLE")
IsValidForPartyDialogue("SAFANA")
IsValidForPartyDialogue("EDWIN")
IsValidForPartyDialogue("KAGAIN")
IsValidForPartyDialogue("ELDOTH")
IsValidForPartyDialogue("MONTARON")
IsValidForPartyDialogue("VICONIA")
IsValidForPartyDialogue("SHARTEEL")
IsValidForPartyDialogue("TIAX")
IsValidForPartyDialogue("XZAR")
IsValidForPartyDialogue("RASAAD")
IsValidForPartyDialogue("NEERA")
IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("YESLICK")
IsValidForPartyDialogue("AJANTIS")
~ THEN REPLY #30357 /* ~Подозреваешь кого-то?~ */ DO ~SetGlobal("DORN_ROMANCE_1","LOCALS",2)
~ GOTO 178
END

IF ~~ THEN BEGIN 174 // from: 173.0
  SAY #30358 /* ~Похвально. Мои предатели оставили меня жить, но твои могут не допустить такой ошибки.~ [DNR102] */
  IF ~~ THEN REPLY #30359 /* ~Никто не выживет, встав у меня на пути.~ */ GOTO 176
  IF ~~ THEN REPLY #30364 /* ~И как же они допустили такую ошибку?~ */ GOTO 177
  IF ~  OR(28)
IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("IMOEN")
IsValidForPartyDialogue("KHALID")
IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("ALORA")
IsValidForPartyDialogue("CORAN")
IsValidForPartyDialogue("KIVAN")
IsValidForPartyDialogue("XAN")
IsValidForPartyDialogue("BRANWEN")
IsValidForPartyDialogue("FALDORN")
IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("SKIE")
IsValidForPartyDialogue("GARRICK")
IsValidForPartyDialogue("QUAYLE")
IsValidForPartyDialogue("SAFANA")
IsValidForPartyDialogue("EDWIN")
IsValidForPartyDialogue("KAGAIN")
IsValidForPartyDialogue("ELDOTH")
IsValidForPartyDialogue("MONTARON")
IsValidForPartyDialogue("VICONIA")
IsValidForPartyDialogue("SHARTEEL")
IsValidForPartyDialogue("TIAX")
IsValidForPartyDialogue("XZAR")
IsValidForPartyDialogue("RASAAD")
IsValidForPartyDialogue("NEERA")
IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("YESLICK")
IsValidForPartyDialogue("AJANTIS")
~ THEN REPLY #30361 /* ~Подозреваешь кого-то?~ */ GOTO 178
END

IF ~~ THEN BEGIN 175 // from: 173.1
  SAY #30362 /* ~Пока твое руководство будет таким же сильным и уверенным, можешь во мне не сомневаться.~ [DNR103] */
  IF ~~ THEN REPLY #30363 /* ~Никто не выживет, встав у меня на пути.~ */ GOTO 176
  IF ~  OR(28)
IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("IMOEN")
IsValidForPartyDialogue("KHALID")
IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("ALORA")
IsValidForPartyDialogue("CORAN")
IsValidForPartyDialogue("KIVAN")
IsValidForPartyDialogue("XAN")
IsValidForPartyDialogue("BRANWEN")
IsValidForPartyDialogue("FALDORN")
IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("SKIE")
IsValidForPartyDialogue("GARRICK")
IsValidForPartyDialogue("QUAYLE")
IsValidForPartyDialogue("SAFANA")
IsValidForPartyDialogue("EDWIN")
IsValidForPartyDialogue("KAGAIN")
IsValidForPartyDialogue("ELDOTH")
IsValidForPartyDialogue("MONTARON")
IsValidForPartyDialogue("VICONIA")
IsValidForPartyDialogue("SHARTEEL")
IsValidForPartyDialogue("TIAX")
IsValidForPartyDialogue("XZAR")
IsValidForPartyDialogue("RASAAD")
IsValidForPartyDialogue("NEERA")
IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("YESLICK")
IsValidForPartyDialogue("AJANTIS")
~ THEN REPLY #30360 /* ~Кто станет меня предавать? Меня ведь все обожают.~ */ GOTO 178
  IF ~  OR(28)
IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("IMOEN")
IsValidForPartyDialogue("KHALID")
IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("ALORA")
IsValidForPartyDialogue("CORAN")
IsValidForPartyDialogue("KIVAN")
IsValidForPartyDialogue("XAN")
IsValidForPartyDialogue("BRANWEN")
IsValidForPartyDialogue("FALDORN")
IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("SKIE")
IsValidForPartyDialogue("GARRICK")
IsValidForPartyDialogue("QUAYLE")
IsValidForPartyDialogue("SAFANA")
IsValidForPartyDialogue("EDWIN")
IsValidForPartyDialogue("KAGAIN")
IsValidForPartyDialogue("ELDOTH")
IsValidForPartyDialogue("MONTARON")
IsValidForPartyDialogue("VICONIA")
IsValidForPartyDialogue("SHARTEEL")
IsValidForPartyDialogue("TIAX")
IsValidForPartyDialogue("XZAR")
IsValidForPartyDialogue("RASAAD")
IsValidForPartyDialogue("NEERA")
IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("YESLICK")
IsValidForPartyDialogue("AJANTIS")
~ THEN REPLY #30365 /* ~А есть кто-то, кому мне не стоит доверять?~ */ GOTO 178
END

IF ~~ THEN BEGIN 176 // from: 174.0 175.0
  SAY #30366 /* ~Это хорошо, но предательство обычно происходит в самый неожиданный момент, так что будь начеку.~ [DNR104] */
  IF ~~ THEN REPLY #30368 /* ~Что-то мне подсказывает, что ты был недоверчив еще до того, как Симмеон предал тебя.~ */ GOTO 206
  IF ~  OR(28)
IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("IMOEN")
IsValidForPartyDialogue("KHALID")
IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("ALORA")
IsValidForPartyDialogue("CORAN")
IsValidForPartyDialogue("KIVAN")
IsValidForPartyDialogue("XAN")
IsValidForPartyDialogue("BRANWEN")
IsValidForPartyDialogue("FALDORN")
IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("SKIE")
IsValidForPartyDialogue("GARRICK")
IsValidForPartyDialogue("QUAYLE")
IsValidForPartyDialogue("SAFANA")
IsValidForPartyDialogue("EDWIN")
IsValidForPartyDialogue("KAGAIN")
IsValidForPartyDialogue("ELDOTH")
IsValidForPartyDialogue("MONTARON")
IsValidForPartyDialogue("VICONIA")
IsValidForPartyDialogue("SHARTEEL")
IsValidForPartyDialogue("TIAX")
IsValidForPartyDialogue("XZAR")
IsValidForPartyDialogue("RASAAD")
IsValidForPartyDialogue("NEERA")
IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("YESLICK")
IsValidForPartyDialogue("AJANTIS")
~ THEN REPLY #30367 /* ~Как думаешь, за кем мне следует присматривать?~ */ GOTO 178
END

IF ~~ THEN BEGIN 177 // from: 174.1
  SAY #30369 /* ~Они недооценили силу моего гнева, что настигнет их за предательство.~ [DNR105] */
  IF ~~ THEN REPLY #30368 /* ~Что-то мне подсказывает, что ты был недоверчив еще до того, как Симмеон предал тебя.~ */ GOTO 206
  IF ~  OR(28)
IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("IMOEN")
IsValidForPartyDialogue("KHALID")
IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("ALORA")
IsValidForPartyDialogue("CORAN")
IsValidForPartyDialogue("KIVAN")
IsValidForPartyDialogue("XAN")
IsValidForPartyDialogue("BRANWEN")
IsValidForPartyDialogue("FALDORN")
IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("SKIE")
IsValidForPartyDialogue("GARRICK")
IsValidForPartyDialogue("QUAYLE")
IsValidForPartyDialogue("SAFANA")
IsValidForPartyDialogue("EDWIN")
IsValidForPartyDialogue("KAGAIN")
IsValidForPartyDialogue("ELDOTH")
IsValidForPartyDialogue("MONTARON")
IsValidForPartyDialogue("VICONIA")
IsValidForPartyDialogue("SHARTEEL")
IsValidForPartyDialogue("TIAX")
IsValidForPartyDialogue("XZAR")
IsValidForPartyDialogue("RASAAD")
IsValidForPartyDialogue("NEERA")
IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("YESLICK")
IsValidForPartyDialogue("AJANTIS")
~ THEN REPLY #30367 /* ~Как думаешь, за кем мне следует присматривать?~ */ GOTO 178
END

IF ~~ THEN BEGIN 178 // from: 173.2 174.2 175.1 175.2 176.1 177.1
  SAY #30370 /* ~Раз ты спрашиваешь...~ [DNR106] */
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 10
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 8
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 10
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
  IF ~  InParty("BAELOTH")
~ THEN EXTERN ~BAELOTHJ~ 9
  IF ~  InParty("YESLICK")
~ THEN EXTERN ~YESLIJ~ 9
  IF ~  InParty("AJANTIS")
~ THEN EXTERN ~AJANTJ~ 9
END

IF ~~ THEN BEGIN 179 // from:
  SAY #30372 /* ~У меня не вызывают доверия ни намерения этой ведьмы, ни ее фальшивая демонстрация честности.~ [DNR106B] */
  IF ~~ THEN GOTO 205
END

IF ~~ THEN BEGIN 180 // from:
  SAY #30374 /* ~Эта всего лишь глупое дитя.~ [DNR106D] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
END

IF ~~ THEN BEGIN 181 // from:
  SAY #30376 /* ~Кто-нибудь чихнет, и этот трусливый заика тут же сдастся.~ [DNR106F] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
END

IF ~~ THEN BEGIN 182 // from:
  SAY #30378 /* ~Могучий воин, но любит свою «песчаную крысу» больше всего остального.~ [DNR106H] */
  IF ~~ THEN EXTERN ~MINSCJ~ 19
END

IF ~~ THEN BEGIN 183 // from:
  SAY #30380 /* ~Я и не собирался угрожать твоему... хомяку.~ [DNR106J] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
END

IF ~~ THEN BEGIN 184 // from:
  SAY #30382 /* ~Миниатюрный вор? Разве тут могут быть еще какие-то вопросы?~ [DNR106L] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
END

IF ~~ THEN BEGIN 185 // from:
  SAY #30384 /* ~Хотелось бы взглянуть, куда направлен его лук.~ [DNR106N] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
END

IF ~~ THEN BEGIN 186 // from:
  SAY #30386 /* ~Этот уже доказал, что любовь — его слабость.~ [DNR106P] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
END

IF ~~ THEN BEGIN 187 // from:
  SAY #30388 /* ~Этот эльф постоянно бубнит о гибели и поражении.~ [DNR107B] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
END

IF ~~ THEN BEGIN 188 // from:
  SAY #30390 /* ~Прекрасная воительница, но в первую очередь она служит своему богу, а не тебе.~ [DNR107D] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
END

IF ~~ THEN BEGIN 189 // from:
  SAY #30392 /* ~Эта слишком сильно озабочена корнями и белками.~ [DNR107F] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
END

IF ~~ THEN BEGIN 190 // from:
  SAY #30394 /* ~Эта служит Арфистам, а не тебе.~ [DNR107H] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
END

IF ~~ THEN BEGIN 191 // from:
  SAY #30396 /* ~Эта предала своего отца. Предаст и тебя. И прислушайся, как она говорит о заговоре.~ [DNR107J] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
END

IF ~~ THEN BEGIN 192 // from:
  SAY #30398 /* ~Этот тщеславный дурак верен только самому себе.~ [DNR107L] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
END

IF ~~ THEN BEGIN 193 // from:
  SAY #30400 /* ~Никогда не доверяй тем, кто имеет дело с иллюзиями.~ [DNR107N] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
END

IF ~~ THEN BEGIN 194 // from:
  SAY #30402 /* ~Эта использует свои хитрости, чтобы манипулировать мужчинами. Ей нельзя доверять.~ [DNR108B] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
END

IF ~~ THEN BEGIN 195 // from:
  SAY #30404 /* ~Слышишь это? Красный Волшебник выжидает подходящее время, чтобы заполучить власть.~ [DNR108D] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
END

IF ~~ THEN BEGIN 196 // from:
  SAY #30406 /* ~Этот дворф любит только золото. Кто угодно сможет его подкупить.~ [DNR108F] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
END

IF ~~ THEN BEGIN 197 // from:
  SAY #30408 /* ~Этот соблазнитель живет за счет женщин, которых облапошивает.~ [DNR108H] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
END

IF ~~ THEN BEGIN 198 // from:
  SAY #30410 /* ~Этот мелкий злодей по-своему полезен, но не поворачивайся к нему спиной.~ [DNR108J] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
END

IF ~~ THEN BEGIN 199 // from:
  SAY #30412 /* ~Эта дроу служит только своей темной богине.~ [DNR108L] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
END

IF ~~ THEN BEGIN 200 // from:
  SAY #30414 /* ~Ее ненависть к мужчинам делает ее непредсказуемой.~ [DNR108N] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
END

IF ~~ THEN BEGIN 201 // from:
  SAY #30416 /* ~Мне надо добавить что-то еще?~ [DNR108P] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 10
END

IF ~~ THEN BEGIN 202 // from:
  SAY #30418 /* ~Никогда не доверяй сумасшедшим.~ [DNR108R] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 10
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 8
END

IF ~~ THEN BEGIN 203 // from:
  SAY #30420 /* ~Служители духовенства всегда скрывают свои истинные мотивы за банальностями.~ [DNR108T] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 10
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 8
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 10
END

IF ~~ THEN BEGIN 204 // from:
  SAY #30422 /* ~Даже если это правда, ты не можешь доверять ее необузданной магии.~ [DNR108V] */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 18
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 10
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 12
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 10
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 8
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 10
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
END

IF ~~ THEN BEGIN 205 // from: 179.0 180.0 181.0 183.0 184.0 185.0 186.0 187.0 188.0 189.0 190.0 191.0 192.0 193.0 194.0 195.0 196.0 197.0 198.0 199.0 200.0 201.0 202.0 203.0 204.0 265.0 266.0 267.0
  SAY #30423 /* ~Как видишь, нельзя доверять даже тем, кто находится совсем рядом.~ [DNR111] */
  IF ~~ THEN REPLY #30424 /* ~Какие-то мрачные перспективы.~ */ GOTO 206
  IF ~~ THEN REPLY #30425 /* ~Ты ко всем относился с подозрением еще до предательства Симмеона, так ведь?~ */ GOTO 207
  IF ~~ THEN REPLY #30426 /* ~Ты прав. Никому нельзя доверять.~ */ GOTO 209
END

IF ~~ THEN BEGIN 206 // from: 176.0 177.0 205.0
  SAY #30427 /* ~Зато реальные.~ [DNR112] */
  IF ~~ THEN GOTO 207
END

IF ~~ THEN BEGIN 207 // from: 205.1 206.0
  SAY #30428 /* ~Я был слишком доверчив к шайке Симмеона. Они скрывали ненависть к моему происхождению и делали вид, что являются мне друзьями.~ [DNR113] */
  IF ~~ THEN GOTO 208
END

IF ~~ THEN BEGIN 208 // from: 207.0
  SAY #30429 /* ~Больше никогда не позволю так себя обманывать.~ [DNR114] */
  IF ~~ THEN REPLY #30430 /* ~Ты мне друг.~ */ GOTO 210
  IF ~~ THEN REPLY #30431 /* ~Не обязательно быть друзьями. Достаточно лишь доверять друг другу.~ */ GOTO 211
  IF ~~ THEN REPLY #30432 /* ~Хорошо. В моей компании дураков не будет.~ */ GOTO 212
END

IF ~~ THEN BEGIN 209 // from: 205.2
  SAY #30433 /* ~Слабые боятся сильных, их страх приводит к неволе или отчаянию. Такие, как ты или я, находясь в отчаянии всегда должны остерегаться предательства.~ [DNR115] */
  IF ~~ THEN REPLY #30434 /* ~Ты можешь доверять мне.~ */ GOTO 211
  IF ~~ THEN REPLY #30435 /* ~Только дурак может попытаться предать меня.~ */ GOTO 212
  IF ~~ THEN REPLY #30436 /* ~Пока служишь мне, тебе не нужно ничего бояться.~ */ GOTO 213
END

IF ~~ THEN BEGIN 210 // from: 208.0
  SAY #30437 /* ~Хм. Если однажды это подтвердится, я не окажусь снова обманутым.~ [DNR116] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 211 // from: 208.1 209.0
  SAY #30438 /* ~Хм. Возможно, сильные могут доверять сильным, но это еще надо доказать.~ [DNR117] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 212 // from: 208.2 209.1
  SAY #30439 /* ~Ты можешь принимать дураков в свою компанию, но я не один из них.~ [DNR118] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 213 // from: 209.2
  SAY #30440 /* ~Не путай мое сотрудничество с повинностью. Я ни перед кем не преклоню колени.~ [DNR119] */
  IF ~~ THEN EXIT
END

IF ~  Global("DORN_ROMANCE_2","LOCALS",1)
~ THEN BEGIN 214 // from:
  SAY #30441 /* ~Хм. Ты много времени тратишь на разговоры с теми, кого мы могли бы легко смести с нашего пути. Ты можешь верить только их поступкам, а не словам.~ [DNR121] */
  IF ~~ THEN REPLY #30442 /* ~Не все из них преследуют корыстные цели.~ */ DO ~SetGlobal("DORN_ROMANCE_2","LOCALS",2)
~ GOTO 215
  IF ~~ THEN REPLY #30443 /* ~Порой проще поговорить, чем драться.~ */ DO ~SetGlobal("DORN_ROMANCE_2","LOCALS",2)
~ GOTO 216
  IF ~~ THEN REPLY #30444 /* ~Ты сомневаешься в правильности моих решений?~ */ DO ~SetGlobal("DORN_ROMANCE_2","LOCALS",2)
~ GOTO 217
END

IF ~~ THEN BEGIN 215 // from: 214.0
  SAY #30445 /* ~Нельзя проявлять такую доверчивость! Все по-своему лгут.~ [DNR122] */
  IF ~~ THEN REPLY #30446 /* ~Даже ты?~ */ GOTO 218
  IF ~~ THEN REPLY #30447 /* ~Я не лгу. Я — образец честности.~ */ GOTO 219
  IF ~~ THEN REPLY #30448 /* ~Если лжешь мне, я тебя в землю закопаю.~ */ GOTO 220
END

IF ~~ THEN BEGIN 216 // from: 214.1
  SAY #30449 /* ~Хм. Для кого-то может и так, но только не для Дорна Иль-Кхана.~ [DNR123] */
  IF ~~ THEN REPLY #30450 /* ~Даже не знаю. Для полуорка ты слишком четко выражаешь свои мысли.~ */ GOTO 221
  IF ~~ THEN REPLY #30451 /* ~Мне нравится, когда ты говоришь о себе в третьем лице. От этого аж мурашки по коже.~ */ GOTO 222
  IF ~~ THEN REPLY #30452 /* ~Тогда заткнись и не мешай мне ни с кем разговаривать.~ */ GOTO 220
END

IF ~~ THEN BEGIN 217 // from: 214.2
  SAY #30453 /* ~А что, если так?~ [DNR124] */
  IF ~~ THEN REPLY #30454 /* ~Значит я буду уделять должное внимание услышанным от тебя словам.~ */ GOTO 223
  IF ~~ THEN REPLY #30455 /* ~Боюсь, тогда я убедительно попрошу тебя уйти.~ */ GOTO 224
  IF ~~ THEN REPLY #30456 /* ~Я прикончу тебя, если будешь сомневаться во мне.~ */ GOTO 220
END

IF ~~ THEN BEGIN 218 // from: 215.0
  SAY #30457 /* ~За меня говорит мой клинок, а он всегда говорит правду.~ [DNR125] */
  IF ~~ THEN REPLY #30458 /* ~Ну и Дорн, ты прямо поэт!~ */ GOTO 220
  IF ~~ THEN REPLY #30459 /* ~Я аж дрожать начинаю, когда ты так жестко говоришь.~ */ GOTO 222
  IF ~~ THEN REPLY #30460 /* ~Напомни своему клинку, что здесь последнее слово за мной.~ */ GOTO 220
END

IF ~~ THEN BEGIN 219 // from: 215.1
  SAY #30461 /* ~Не может этого быть! Даже такие, как ты, порой обманывают, хотя бы самих себя.~ [DNR126] */
  IF ~~ THEN REPLY #30462 /* ~Верно подмечено.~ */ GOTO 226
  IF ~~ THEN REPLY #30463 /* ~Ты действительно в этом уверен, Дорн? Может, ты обманываешь сам себя прямо сейчас?~ */ GOTO 221
  IF ~~ THEN REPLY #30464 /* ~Ты скоро станешь трупом, если не перестанешь обвинять меня во лжи.~ */ GOTO 220
END

IF ~~ THEN BEGIN 220 // from: 215.2 216.2 217.2 218.0 218.2 219.2 221.1 221.2
  SAY #30465 /* ~Как смеешь ты говорить мне что-то подобное? Этим ты подвергаешь себя опасности.~ [DNR127] */
  IF ~~ THEN REPLY #30466 /* ~Э-э, возможно, у меня вырвались не те слова. Только не бей меня!~ */ GOTO 226
  IF ~~ THEN REPLY #30467 /* ~Если не можешь соблюдать дисциплину, я больше в тебе не нуждаюсь.~ */ GOTO 224
  IF ~~ THEN REPLY #30468 /* ~Я не подвергаю себя опасности, Дорн. Я и есть опасность.~ */ GOTO 227
END

IF ~~ THEN BEGIN 221 // from: 216.0 219.1 229.2
  SAY #30469 /* ~Что? Ты смеешь насмехаться надо мной?~ [DNR128] */
  IF ~~ THEN REPLY #30470 /* ~Нет.~ */ GOTO 226
  IF ~~ THEN REPLY #30471 /* ~Возможно.~ */ GOTO 220
  IF ~~ THEN REPLY #30472 /* ~Да.~ */ GOTO 220
END

IF ~~ THEN BEGIN 222 // from: 216.1 218.1
  SAY #30473 /* ~Чего? Что это ты имеешь в виду?~ [DNR129] */
  IF ~~ THEN REPLY #30474 /* ~Я имею в виду, что ты достойный спутник.~ */ GOTO 228
  IF ~~ THEN REPLY #30475 /* ~Я имею в виду, что мне плевать, что о тебе говорят другие. Ты — мой типаж черного стража.~ */ GOTO 229
  IF ~~ THEN REPLY #30476 /* ~Я имею в виду, чтобы ты никогда не менялся. Ты нравишься мне таким, какой ты есть.~ */ GOTO 256
END

IF ~~ THEN BEGIN 223 // from: 217.0 229.1
  SAY #30477 /* ~Хм. Я был о тебе лучшего мнения.~ [DNR130] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 224 // from: 217.1 220.1
  SAY #30478 /* ~Хочешь, чтобы я ушел?~ [DNR131] */
  IF ~~ THEN REPLY #30479 /* ~Да. Убирайся отсюда.~ */ GOTO 225
  IF ~~ THEN REPLY #30480 /* ~Нет, не сейчас.~ */ GOTO 226
END

IF ~~ THEN BEGIN 225 // from: 224.0
  SAY #30481 /* ~Я оставлю тебя, если таково твое желание.~ [DNR132] */
  IF ~~ THEN DO ~SetGlobal("DORNPARTY","GLOBAL",0)
SetDialogue("DORNP")
ChangeEnemyAlly("DORN",NEUTRAL)
EscapeAreaMove("AR2301",1132,727,S)
~ EXIT
END

IF ~~ THEN BEGIN 226 // from: 219.0 220.0 221.0 224.1 229.0
  SAY #30482 /* ~Твоя неуверенность — признак слабости. Тебе надо быть решительнее. Показывать свою силу!~ [DNR133] */
  IF ~~ THEN REPLY #30483 /* ~Чтобы быть сильнее, я окружаю себя союзниками.~ */ GOTO 257
  IF ~~ THEN REPLY #30484 /* ~Это мне и хотелось услышать. Это была проверка, Дорн. Ты прошел ее.~ */ GOTO 258
  IF ~~ THEN REPLY #30485 /* ~Сила зачастую оказывается внушительнее, когда сокрыта. Не стоит недооценивать ни мою силу, ни мою хитрость.~ */ GOTO 259
END

IF ~~ THEN BEGIN 227 // from: 220.2
  SAY #30486 /* ~Хм. Да, так и есть. Только ты в состоянии одолеть меня. Именно поэтому я и решил остаться с тобой.~ [DNR134] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 228 // from: 222.0
  SAY #30487 /* ~Хм. Достойный спутник. Хотелось бы мне верить...~ [DNR135] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 229 // from: 222.1
  SAY #30488 /* ~И что другие говорят обо мне? Кто осмелился обо мне сплетничать?~ [DNR136] */
  IF ~~ THEN REPLY #30489 /* ~Забудь об этом, Дорн. Мне не нужны лишние проблемы.~ */ GOTO 226
  IF ~~ THEN REPLY #30490 /* ~Никто ничего не говорил. Я просто подшучиваю над тобой.~ */ GOTO 223
  IF ~~ THEN REPLY #30491 /* ~Никто ничего не говорил. Это просто такое выражение.~ */ GOTO 221
  IF ~  InParty("DYNAHEIR")
~ THEN REPLY #30492 /* ~Это была Динахейр.~ */ EXTERN ~DYNAHJ~ 15
  IF ~  InParty("IMOEN")
~ THEN REPLY #30493 /* ~Это была Имоен.~ */ EXTERN ~IMOEN2~ 9
  IF ~  InParty("KHALID")
~ THEN REPLY #30494 /* ~Это был Кхалид.~ */ EXTERN ~KHALIJ~ 10
  IF ~  InParty("MINSC")
~ THEN REPLY #30495 /* ~Это был Минск.~ */ EXTERN ~MINSCJ~ 20
  IF ~  InParty("MINSC")
~ THEN REPLY #30496 /* ~Это был Бу.~ */ EXTERN ~MINSCJ~ 21
  IF ~  InParty("ALORA")
~ THEN REPLY #30497 /* ~Это была Алора.~ */ EXTERN ~ALORAJ~ 6
  IF ~  InParty("CORAN")
~ THEN REPLY #30498 /* ~Это был Коран.~ */ EXTERN ~CORANJ~ 13
  IF ~  InParty("KIVAN")
~ THEN REPLY #30499 /* ~Это был Киван.~ */ EXTERN ~KIVANJ~ 9
  IF ~  InParty("XAN")
~ THEN REPLY #30500 /* ~Это был Ксан.~ */ EXTERN ~XANJ~ 8
  IF ~  InParty("BRANWEN")
~ THEN REPLY #30501 /* ~Это была Бранвен.~ */ EXTERN ~BRANWJ~ 6
  IF ~  InParty("FALDORN")
~ THEN REPLY #30502 /* ~Это была Фалдорн.~ */ EXTERN ~FALDOJ~ 5
  IF ~  InParty("JAHEIRA")
~ THEN REPLY #30503 /* ~Это была Джахейра.~ */ EXTERN ~JAHEIJ~ 13
  IF ~  InParty("SKIE")
~ THEN REPLY #30504 /* ~Это была Ски.~ */ EXTERN ~SKIEJ~ 8
  IF ~  InParty("GARRICK")
~ THEN REPLY #30505 /* ~Это был Гаррик.~ */ EXTERN ~GARRIJ~ 7
  IF ~  InParty("QUAYLE")
~ THEN REPLY #30506 /* ~Это был Квейл.~ */ EXTERN ~QUAYLJ~ 5
  IF ~  InParty("SAFANA")
~ THEN REPLY #30507 /* ~Это была Сафана.~ */ EXTERN ~SAFANJ~ 13
  IF ~  InParty("EDWIN")
~ THEN REPLY #30508 /* ~Это был Эдвин.~ */ EXTERN ~EDWINJ~ 24
  IF ~  InParty("KAGAIN")
~ THEN REPLY #30509 /* ~Это был Кагайн.~ */ EXTERN ~KAGAIJ~ 11
  IF ~  InParty("ELDOTH")
~ THEN REPLY #30510 /* ~Это был Элдот.~ */ EXTERN ~ELDOTJ~ 20
  IF ~  InParty("MONTARON")
~ THEN REPLY #30511 /* ~Это был Монтарон.~ */ EXTERN ~MONTAJ~ 10
  IF ~  InParty("VICONIA")
~ THEN REPLY #30512 /* ~Это была Викония.~ */ EXTERN ~VICONJ~ 19
  IF ~  InParty("SHARTEEL")
~ THEN REPLY #30513 /* ~Это была Шар-Тил.~ */ EXTERN ~SHARTJ~ 11
  IF ~  InParty("TIAX")
~ THEN REPLY #30514 /* ~Это был Тиакс.~ */ EXTERN ~TIAXJ~ 9
  IF ~  InParty("XZAR")
~ THEN REPLY #30515 /* ~Это был Кзар.~ */ EXTERN ~XZARJ~ 11
  IF ~  InParty("RASAAD")
~ THEN REPLY #30516 /* ~Это был Расаад.~ */ EXTERN ~RASAADJ~ 116
  IF ~  InParty("NEERA")
~ THEN REPLY #30517 /* ~Это была Нира.~ */ EXTERN ~NEERAJ~ 153
END

IF ~~ THEN BEGIN 230 // from:
  SAY #30519 /* ~Умри, ведьма!~ [DNR201A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 231 // from:
  SAY #30521 /* ~Умри, жеманное дитя!~ [DNR202A] */
  IF ~~ THEN DO ~ActionOverride("Imoen",ChangeAIScript("imoen",OVERRIDE))
SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 232 // from:
  SAY #30523 /* ~Умри, заикающийся заморыш!~ [DNR203A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 233 // from:
  SAY #30525 /* ~Умри, олух!~ [DNR204A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",4)
~ EXIT
END

IF ~~ THEN BEGIN 234 // from:
  SAY #30527 /* ~Умри, олух!~ [DNR205A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",5)
~ EXIT
END

IF ~~ THEN BEGIN 235 // from:
  SAY #30529 /* ~Никогда не доверяй полуросликам. Умри, клеветница!~ [DNR206A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",6)
~ EXIT
END

IF ~~ THEN BEGIN 236 // from:
  SAY #30531 /* ~Умри, полуэльф!~ [DNR207A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",7)
~ EXIT
END

IF ~~ THEN BEGIN 237 // from:
  SAY #30533 /* ~Умри, эльф!~ [DNR208A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",8)
~ EXIT
END

IF ~~ THEN BEGIN 238 // from:
  SAY #30535 /* ~Умри, чародей!~ [DNR209A] */
  IF ~~ THEN DO ~ActionOverride("Xan",ChangeAIScript("XAN",OVERRIDE))
SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",9)
~ EXIT
END

IF ~~ THEN BEGIN 239 // from:
  SAY #30537 /* ~Умри, воинственная сука!~ [DNR210A] */
  IF ~~ THEN DO ~ActionOverride("Branwen",ChangeAIScript("BRANWEN",OVERRIDE))
SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",10)
~ EXIT
END

IF ~~ THEN BEGIN 240 // from:
  SAY #30539 /* ~Умри, друидка!~ [DNR211A] */
  IF ~~ THEN DO ~ActionOverride("Faldorn",ChangeAIScript("FALDORN",OVERRIDE))
SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",11)
~ EXIT
END

IF ~~ THEN BEGIN 241 // from:
  SAY #30541 /* ~Умри, Арфистка!~ [DNR212A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",12)
~ EXIT
END

IF ~~ THEN BEGIN 242 // from:
  SAY #30543 /* ~Умри, воровка!~ [DNR213A] */
  IF ~~ THEN DO ~ActionOverride("Skie",ChangeAIScript("SKIE",OVERRIDE))
SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",13)
~ EXIT
END

IF ~~ THEN BEGIN 243 // from:
  SAY #30545 /* ~Умри, менестрель!~ [DNR214A] */
  IF ~~ THEN DO ~ActionOverride("Garrick",ChangeAIScript("GARRICK",OVERRIDE))
SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",14)
~ EXIT
END

IF ~~ THEN BEGIN 244 // from:
  SAY #30547 /* ~Умри, гном!~ [DNR215A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",15)
~ EXIT
END

IF ~~ THEN BEGIN 245 // from:
  SAY #30549 /* ~Умри, соблазнительница!~ [DNR216A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",16)
~ EXIT
END

IF ~~ THEN BEGIN 246 // from:
  SAY #30551 /* ~Умри, Красный Волшебник!~ [DNR217A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",17)
~ EXIT
END

IF ~~ THEN BEGIN 247 // from:
  SAY #30553 /* ~Умри, дворф!~ [DNR218A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",18)
~ EXIT
END

IF ~~ THEN BEGIN 248 // from:
  SAY #30555 /* ~Умри, псина!~ [DNR219A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",19)
~ EXIT
END

IF ~~ THEN BEGIN 249 // from:
  SAY #30557 /* ~Умри, полурослик!~ [DNR220A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",20)
~ EXIT
END

IF ~~ THEN BEGIN 250 // from:
  SAY #30559 /* ~Умри, дроу!~ [DNR221A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",21)
~ EXIT
END

IF ~~ THEN BEGIN 251 // from:
  SAY #30561 /* ~Умри, сука!~ [DNR222A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",22)
~ EXIT
END

IF ~~ THEN BEGIN 252 // from:
  SAY #30563 /* ~Умри, назойливый клещ!~ [DNR223A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",23)
~ EXIT
END

IF ~~ THEN BEGIN 253 // from:
  SAY #30565 /* ~Умри, псих!~ [DNR224A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",24)
~ EXIT
END

IF ~~ THEN BEGIN 254 // from:
  SAY #30567 /* ~Умри, монах!~ [DNR225A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",25)
~ EXIT
END

IF ~~ THEN BEGIN 255 // from:
  SAY #30569 /* ~Умри, колдунья!~ [DNR226A] */
  IF ~~ THEN DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",26)
~ EXIT
END

IF ~~ THEN BEGIN 256 // from: 222.2
  SAY #30570 /* ~Хм. Не доверяю я таким чувствам других, но... возможно, мы с тобой... А, хватит этих глупостей!~ [DNR137] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 257 // from: 226.0
  SAY #30571 /* ~Значит, я был о тебе неверного мнения. Хм. Это разочаровывает.~ [DNR138] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 258 // from: 226.1
  SAY #30572 /* ~Ты смеешь проверять меня? Шутки со мной добром для тебя не кончатся.~ [DNR139] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 259 // from: 226.2
  SAY #30573 /* ~Хм. Твои аргументы... убедительны. Хитрость тоже своего рода сила. Теперь у меня появилась пища для размышлений.~ [DNR140] */
  IF ~~ THEN EXIT
END

IF ~  Global("DORN_ROMANCE_FIGHT","GLOBAL",99)
~ THEN BEGIN 260 // from:
  SAY #30574 /* ~Вот так. Теперь никто больше не будет распускать язык.~ [DNR151] */
  IF ~~ THEN REPLY #30575 /* ~А тебе не кажется, что ты слишком погорячился?~ */ DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
~ GOTO 261
  IF ~~ THEN REPLY #30576 /* ~Спасибо, что сделал это сам, сэкономив мои силы.~ */ DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
~ GOTO 262
  IF ~~ THEN REPLY #30577 /* ~То же самое я сделаю с каждым, кто будет шептаться за моей спиной... включая тебя, Дорн.~ */ DO ~SetGlobal("DORN_ROMANCE_FIGHT","GLOBAL",-1)
~ GOTO 263
END

IF ~~ THEN BEGIN 261 // from: 260.0
  SAY #30578 /* ~Я не терплю непочтительность от нижестоящих по положению. Тебе тоже не советую.~ [DNR152] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 262 // from: 260.1
  SAY #30579 /* ~Не за что. Если тебе нужно будет еще кого-нибудь убить, только скажи.~ [DNR153] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 263 // from: 260.2
  SAY #30580 /* ~Я и не ожидал меньшего. Милосердие порождает неуважение.~ [DNR154] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 264 // from:
  SAY #31878 /* ~Заткнись, волшебница. Ему нельзя доверять. Дроу! Назови свое имя.~ [DN_31878] */
  IF ~~ THEN EXTERN ~BAELOTH~ 6
END

IF ~~ THEN BEGIN 265 // from:
  SAY #32161 /* ~А вот твоего предательства я боюсь меньше всего.~ */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 19
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 8
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 11
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 10
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 8
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 10
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
END

IF ~~ THEN BEGIN 266 // from:
  SAY #32163 /* ~А что же твой бог, дворф? Нежели Морадин возражает против меня? Или он нашептал тебе каким образом со мной расправиться?~ */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 19
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 8
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 11
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 10
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 8
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 10
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
  IF ~  InParty("BAELOTH")
~ THEN EXTERN ~BAELOTHJ~ 9
END

IF ~~ THEN BEGIN 267 // from:
  SAY #32165 /* ~И всё же ужасающие деяния совершались теми, кто прикрывался незапятнанными мантиями и божественными символами. Тебе я доверяю меньше всего, мальчишка.~ */
  IF ~~ THEN GOTO 205
  IF ~  InParty("DYNAHEIR")
~ THEN EXTERN ~DYNAHJ~ 14
  IF ~  InParty("IMOEN")
~ THEN EXTERN ~IMOEN2~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 9
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 19
  IF ~  InParty("ALORA")
~ THEN EXTERN ~ALORAJ~ 5
  IF ~  InParty("CORAN")
~ THEN EXTERN ~CORANJ~ 12
  IF ~  InParty("KIVAN")
~ THEN EXTERN ~KIVANJ~ 8
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 7
  IF ~  InParty("BRANWEN")
~ THEN EXTERN ~BRANWJ~ 5
  IF ~  InParty("FALDORN")
~ THEN EXTERN ~FALDOJ~ 4
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 12
  IF ~  InParty("SKIE")
~ THEN EXTERN ~SKIEJ~ 7
  IF ~  InParty("GARRICK")
~ THEN EXTERN ~GARRIJ~ 6
  IF ~  InParty("QUAYLE")
~ THEN EXTERN ~QUAYLJ~ 4
  IF ~  InParty("SAFANA")
~ THEN EXTERN ~SAFANJ~ 11
  IF ~  InParty("EDWIN")
~ THEN EXTERN ~EDWINJ~ 23
  IF ~  InParty("KAGAIN")
~ THEN EXTERN ~KAGAIJ~ 10
  IF ~  InParty("ELDOTH")
~ THEN EXTERN ~ELDOTJ~ 19
  IF ~  InParty("MONTARON")
~ THEN EXTERN ~MONTAJ~ 9
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 18
  IF ~  InParty("SHARTEEL")
~ THEN EXTERN ~SHARTJ~ 10
  IF ~  InParty("TIAX")
~ THEN EXTERN ~TIAXJ~ 8
  IF ~  InParty("XZAR")
~ THEN EXTERN ~XZARJ~ 10
  IF ~  InParty("RASAAD")
~ THEN EXTERN ~RASAADJ~ 115
  IF ~  InParty("NEERA")
~ THEN EXTERN ~NEERAJ~ 152
  IF ~  InParty("BAELOTH")
~ THEN EXTERN ~BAELOTHJ~ 9
  IF ~  InParty("YESLICK")
~ THEN EXTERN ~YESLIJ~ 9
END

IF ~~ THEN BEGIN 268 // from:
  SAY #28392 /* ~Хм. Не спеши обзаводиться привычкой совершать подобные ошибки. Потом их будет еще больше. Если передумаешь, найдешь меня в гостинице «Дружеская рука».~ [DN29] */
  IF ~~ THEN DO ~LeaveParty()
ReputationInc(2)
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
SetGlobal("DORNPARTY","GLOBAL",0)
EscapeAreaMove("AR2301",1132,727,S)
~ JOURNAL #30817 /* ~Скатертью дорога
Я на некоторое время отстранил Дорна от наших совместных путешествий. Несмотря на свое недовольство, он высказал намерение вернуться в гостиницу «Дружеская рука». Возможно, если в будущем мне понадобятся его особые таланты, я смогу нанять его там.~ */ EXIT
END
