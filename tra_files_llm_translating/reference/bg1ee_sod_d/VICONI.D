// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : VICONI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~VICONI~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #519 /* ~Помоги! Если ты не поможешь, они убьют меня!~ */
  IF ~~ THEN REPLY #529 /* ~Извиняюсь, леди, это не мое дело.~ */ GOTO 2
  IF ~~ THEN REPLY #530 /* ~Успокойся, я помогу. Но сперва скажи, кто ты.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #520 /* ~Меня зовут Викония, я... я не из этих мест. Спасибо тебе огромное за помощь.~ */
  IF ~  RandomNum(2,1)
~ THEN DO ~CreateCreatureObjectOffset("FLAM2",Myself,[-350.-350])
~ EXIT
  IF ~  RandomNum(2,2)
~ THEN DO ~CreateCreatureObjectOffset("FLAM2",Myself,[-350.350])
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #521 /* ~Я ожидала от тебя подобной трусости, обитате<SONDAUGHTER> поверхности. Гнить тебе во всех Девяти Кругах Ада!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #522 /* ~Они лгут. Я не сделала ничего плохого.~ */
  IF ~~ THEN REPLY #542 /* ~Если она нужна тебе, забирай. Я не буду стоять у тебя на пути.~ */ EXTERN ~FLAM2~ 3
  IF ~~ THEN REPLY #543 /* ~Тебе придется иметь дело со мной, если хочешь заполучить ее!~ */ EXTERN ~FLAM2~ 2
  IF ~~ THEN REPLY #544 /* ~Что ты собираешься с ней сделать?~ */ EXTERN ~FLAM2~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #523 /* ~Ты вероломное ничтожество, впрочем, как и все обитатели поверхности!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  Dead("FlamingFist2")
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 5 // from:
  SAY #524 /* ~Ради меня, тебе пришлось рискнуть своей жизнью, спасибо. Я знаю, о чём ты думаешь и почему не доверяешь мне, когда видишь мою темную кожу. Я — темная эльфийка, но меня изгнали. Мне нужна твоя помощь. Я больше не нахожусь под покровительством Паучьей Богини, которую вы, наземные жители, так боитесь. Богиня Шар дарует мне мудрость, а она — божество поверхности. Если позволишь мне присоединиться, я буду очень благодарна тебе. Мне больше некуда идти.~ */
  IF ~~ THEN REPLY #531 /* ~Сожалею, но я не могу покрывать дроу.~ */ GOTO 8
  IF ~~ THEN REPLY #532 /* ~Я ни о ком не сужу по цвету кожи, я приму тебя.~ */ GOTO 9
  IF ~~ THEN REPLY #533 /* ~Это никак не связано с твоей расой, мне просто не нужен кто-то еще, о ком придется беспокоиться. Извини.~ */ GOTO 8
END

IF ~  Dead("FlamingFist2")
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 6 // from:
  SAY #525 /* ~Благодарю тебя. Я знаю, ты скорей всего не дашь мне такой возможности, ведь у меня темная кожа. Я дроу, но если позволишь присоединиться к тебе, ты об этом не пожалеешь. Так что? Сейчас мне нужны друзья больше, чем когда-либо.~ */
  IF ~~ THEN REPLY #534 /* ~Я никогда не поверю темной эльфийке. Убирайся с глаз моих!~ */ GOTO 8
  IF ~~ THEN REPLY #535 /* ~Мне не помешает помощница, так что, конечно же, я приму тебя.~ */ GOTO 9
  IF ~~ THEN REPLY #536 /* ~Не могу позволить себе тащить мертвый груз. Уж извини.~ */ GOTO 8
END

IF ~  Dead("FlamingFist2")
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 7 // from:
  SAY #526 /* ~Благодарю за помощь, но я пойду своей дорогой. Может быть, наши пути еще пересекутся.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0 5.2 6.0 6.2
  SAY #527 /* ~Все вы, обитатели поверхности, настолько слабые, что я рада вашему отказу.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.1 6.1
  SAY #528 /* ~Я не разочарую тебя, обещаю.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #6425 /* ~Я родом из города Мензоберранзан. Всю мою семью безжалостно убили, и мне пришлось бежать на поверхность. Когда я добралась до королевств света, предательница Лолт оставила меня. Не знаю, чтобы со мной стало, если бы не помощь великой Шар! Она приняла меня к себе и дала мне волю и силы выжить! Я так счастлива, что встретила тебя, <BROTHERSISTER>, и что ты помогаешь мне приспособиться к жизни на поверхности.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 11 // from:
  SAY #6428 /* ~Прости, что я так нервничаю, но мир поверхности настолько огромный, он кажется бесконечным по сравнению с моей родиной.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #3223 /* ~Долгожданное освобождение. Твоя немощная жизнь на поверхности вызывает отвращение. Возможно, мне лучше вновь укрыться под землей. По крайней мере, своих сородичей я понимала.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #13756 /* ~Я не встречала никого доброжелательнее тебя в этом странном и светлом мире. Но, возможно, ты поступаешь верно. Дроу не должны знаться с другими расами... Береги себя, ладно?~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("VICONP")
~ EXIT
END
