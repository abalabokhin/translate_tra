// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBANNO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBANNO~

IF ~  NumTimesTalkedTo(0)
Global("BD_Helped_Announcer","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #65511 /* ~Подходите, молодёжь! Хотите стать свидетелем самых страшных битв нашего времени? Вот, держите листовку.~ [BD65511] */
  IF ~~ THEN REPLY #65512 /* ~Может быть. Куда мне идти, чтобы увидеть эти эпические битвы?~ */ DO ~GiveItemCreate("BDBFLYER",Player1,0,0,0)
AddMapNoteColor([2000.540],67515,SLATE)
SetGlobal("bd_baeloth_map_note","BD1000",1)
~ GOTO 2
  IF ~~ THEN REPLY #65513 /* ~Я уже был свидетелем довольно страшных битв в своей жизни.~ */ DO ~GiveItemCreate("BDBFLYER",Player1,0,0,0)
AddMapNoteColor([2000.540],67515,SLATE)
SetGlobal("bd_baeloth_map_note","BD1000",1)
~ GOTO 1
  IF ~~ THEN REPLY #65514 /* ~Мне не интересно это безвкусное развлечение.~ */ DO ~GiveItemCreate("BDBFLYER",Player1,0,0,0)
AddMapNoteColor([2000.540],67515,SLATE)
SetGlobal("bd_baeloth_map_note","BD1000",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #65519 /* ~Ничего подобного, уверяю вас! В Черных Ямах вы станете свидетелями смертельных матчей, подобных которым вы никогда не могли себе представить! Это лучшее развлечение, которое может предложить Побережье Меча!~ [BD65519] */
  IF ~~ THEN REPLY #65520 /* ~Интересно. Я посмотрю. Как мне попасть на эти самые впечатляющие спектакли?~ */ GOTO 2
  IF ~~ THEN REPLY #65521 /* ~Звучит впечатляюще, но слова стоят дешевле, чем жизнь. Шоу действительно так хорошо, как ты говоришь? Будь честным.~ */ GOTO 4
  IF ~~ THEN REPLY #65522 /* ~Такие отвратительные развлечения меня не интересуют.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #66149 /* ~Иди прямо по этой тропинке, <PRO_SIRMAAM> - скоро должен начаться новый бой!~ [BD66149] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2
  SAY #65523 /* ~Безвкусное? Оставьте эту мысль! Это же знаменитые Чёрные Ямы! Свирепые звери вступают в смертельную схватку три раза в час, и каждый бой более зрелищный и кровавый, чем предыдущий! Следующий скоро начнётся. Просто идите по тропинке.~ [BD65523] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #65524 /* ~Ну... если честно, я делаю эту работу лишь для того, чтобы прокормить семью. Я потерял всё из-за Освободительного похода. Баэлот платит мне несколько лишних медяков, чтобы я не рассказывал, насколько плохое шоу на самом деле.~ [BD65524] */
  IF ~~ THEN REPLY #65525 /* ~Я ценю твою честность. Я всё равно взгляну.~ */ GOTO 5
  IF ~  PartyGoldGT(9)
~ THEN REPLY #65526 /* ~Мне жаль, что с тобой случилось такое несчастье. Вот, возьми эти 10 золотых монет. Это не так много, но они должны помочь тебе прокормить семью какое-то время.~ */ GOTO 6
  IF ~~ THEN REPLY #65527 /* ~Я понимаю. У всех есть свой угол.~ */ GOTO 5
  IF ~~ THEN REPLY #65528 /* ~Обман и ложь. Я думаю, в данный момент я не могу ожидать ничего большего.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.2 4.3
  SAY #65529 /* ~Если вы хотите посмотреть шоу, просто идите по тропинке.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #65530 /* ~Вы сделаете это для меня, незнакомец? Благословляю вас, милорд! Спасибо, большое спасибо.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Helped_Announcer","LOCALS",1)
TakePartyGold(10)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("BD_Helped_Announcer","LOCALS",0)
~ THEN BEGIN 7 // from:
  SAY #65531 /* ~Пройдите вперёд! Матч скоро начнется, просто идите по тропинке.~ */
  IF ~~ THEN EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("BD_Helped_Announcer","LOCALS",1)
~ THEN BEGIN 8 // from:
  SAY #65532 /* ~Ещё раз спасибо, милорд. Теперь у моей семьи на столе будет какая-то приличная еда.~ */
  IF ~~ THEN EXIT
END
