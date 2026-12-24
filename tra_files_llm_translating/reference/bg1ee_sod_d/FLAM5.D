// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAM5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAM5~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5032 /* ~Эй, ты! Ты обвиняешьсяв бандитизме и грабеже на дорогах! Нам известно, что ты принадлежишь к группе бандитов, которые давно терроризируют весь Прибрежный Путь. Сдавайся, или у тебя будут проблемы похуже.~ */
  IF ~~ THEN REPLY #5033 /* ~Ты меня с кем-то путаешь. Я не принадлежу ни к какой группе бандитов.~ */ GOTO 2
  IF ~~ THEN REPLY #5034 /* ~Если хочешь подраться, я устрою тебе драку.~ */ DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ EXIT
  IF ~~ THEN REPLY #5035 /* ~Я сдаюсь, можешь взять меня под стражу. Я даже сложу свое оружие.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #5042 /* ~Вот и хорошо! А вообще, не думаю я, что нужно сажать каждого бандита. Не все они заслуживают комфорта тюремной камеры, за то все они точно заслуживают быстрой расправы.~ */
  IF ~~ THEN DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #5043 /* ~Вот как, и почему я должен тебе поверить?~ */
  IF ~~ THEN REPLY #5061 /* ~Ну, благодаря моей сердечной улыбке и честной натуре.~ */ GOTO 3
  IF ~~ THEN REPLY #5063 /* ~Возьми 50 золотых и оставь меня в покое.~ */ GOTO 4
  IF ~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #5064 /* ~Разве бандиты разгуливают так открыто? Да ладно тебе, позволь мне уйти. Я не из тех, кого ты ищешь.~ */ GOTO 5
  IF ~~ THEN REPLY #5066 /* ~Послушай-ка, уважаемый, мне действительно не нужны неприятности. Как и ты, я выслеживаю бандитов в этом регионе.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #5067 /* ~Лесть тебе больше не поможет.~ */
  IF ~~ THEN REPLY #5068 /* ~Тогда арестуй меня.~ */ GOTO 17
  IF ~~ THEN REPLY #5069 /* ~Без боя я не сдамся.~ */ DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #5065 /* ~Пытаешься подкупить меня, да? Такая погань, как ты, не заслуживает даже сидеть в тюремной камере.~ */
  IF ~~ THEN DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2 6.0
  SAY #5072 /* ~Ладно, похоже, я ошибся насчет тебя. Можешь идти.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.3
  SAY #5073 /* ~Стало быть, ты охотишься на бандитов... Ну и кто же тебя нанял, чтобы разобраться с ними? Или ты делаешь это по доброте душевной?~ */
  IF ~~ THEN REPLY #5075 /* ~Никто меня не нанимал. Я странствую в поисках приключений и просто пытаюсь помочь жителям Побережья Меча.~ */ GOTO 5
  IF ~~ THEN REPLY #5077 /* ~Я работаю на Амн.~ */ GOTO 8
  IF ~~ THEN REPLY #5081 /* ~Меня нанял кое-кто из дворянского сословия, чтобы отомстить за смерть своего брата.~ */ GOTO 10
  IF ~~ THEN REPLY #5082 /* ~Я работаю на наемников Черных Когтей.~ */ DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ GOTO 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #5084 /* ~Замолкни! Своими умными замечаниями ты только наживаешь себе неприятности.~ */
  IF ~~ THEN DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #5085 /* ~Ты довольно далеко от дома, не так ли? Так что, почему бы тебе не повернуть назад и не отправиться домой?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.3
  SAY #5086 /* ~Черные Когти, значит? Что ж, тем хуже для тебя.~ */
  IF ~~ THEN DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.2
  SAY #5087 /* ~Может быть, расскажешь об этой нанявшей тебя знатной персоне.~ */
  IF ~~ THEN REPLY #5088 /* ~Это была Лийя Джаннат из Врат Балдура.~ */ GOTO 11
  IF ~~ THEN REPLY #5089 /* ~Это был сэр Тобин из Аткатлы.~ */ GOTO 12
  IF ~~ THEN REPLY #5090 /* ~Это был Алдет Сашенстар из Кормира.~ */ GOTO 13
  IF ~~ THEN REPLY #5091 /* ~Это был лорд Долсед из Нашкеля.~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #5092 /* ~У Лийи Джаннат нет никакого брата, тупица!~ */
  IF ~~ THEN DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #5093 /* ~Тобин? Необычное имя для уроженца Амна, но так и быть, я отпускаю тебя.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #5094 /* ~Ах ты проныра, Алдет Сашенстар живет во Вратах Балдура!~ */
  IF ~~ THEN DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.3
  SAY #5095 /* ~Я не знаю никого из лордов Нашкеля, так что придется поверить тебе на слово. Можешь идти.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 15 // from:
  SAY #6936 /* ~Я гордый представитель Пламенного Кулака. Наша штаб-квартира находится во Вратах Балдура, хотя мы также действуем в Берегосте и на территории при гостинице «Дружеская рука». Мы весьма обеспокоены внезапной нехваткой железа. Многие полагают, что Амн замышляет войну против нашего великого города. Если это действительно так, даже не могу представить, как мы справимся без такого важного ресурса, как железо.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27088 /* ~Обострение отношений с Амном
Под воздействием очарования солдат Пламенного Кулака сказал мне, что между Вратами Балдура и Амном растет напряжение. Кроме того, он отметил, что Пламенный Кулак отчаянно нуждается в железе.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #9012 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 3.0
  SAY #14385 /* ~Я не оставлю тебя в живых, убийца!~ */
  IF ~~ THEN DO ~ActionOverride("flam5a",Enemy())
ActionOverride("flam5b",Enemy())
Enemy()
~ EXIT
END
