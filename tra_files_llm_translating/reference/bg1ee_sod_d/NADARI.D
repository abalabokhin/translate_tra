// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NADARI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NADARI~

IF ~  Global("NADARIN","GLOBAL",0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #15228 /* ~С таким резким дыханием можно и великана свалить. А теперь, убирайся отсюда, пока я не навтыкал тебе.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("NADARIN","GLOBAL",0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #15229 /* ~Эй, ты! Ты выглядишь как бездельн<MANWOMAN>, либо как тупица. В любом случае, ты можешь оказать мне услугу. Какой-то умник решил перевезти василиска на корабле, но тот вырвался на свободу и устроил настоящий переполох на одном из складов в порту. Так вот, как я уже сказал, мне нужен либо бездельн<MANWOMAN>, либо тупица.~ */
  IF ~~ THEN DO ~SetGlobal("NADARIN","GLOBAL",1)
~ UNSOLVED_JOURNAL #27299 /* ~Сбежавший василиск
Какой-то идиот позволил василиску сбежать с корабля, на котором его перевозили. И теперь это монстр свободно разгуливает по складу доков и превращает в камень всех кого увидит. Если я смогу разобраться с ним, Надарин наверняка наградит меня.~ */ EXIT
END

IF ~  Global("NADARIN","GLOBAL",1)
!Dead("BASILNAD")
~ THEN BEGIN 2 // from:
  SAY #15230 /* ~Послушай, сколько раз я должен тебя просить? В этих доках уже больше статуй, чем в Высшем Зале Чудес!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("NADARIN","GLOBAL",1)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Dead("BASILNAD")
~ THEN BEGIN 3 // from:
  SAY #15231 /* ~Спасибо, и да здравствует глупость! Вот 500 золотых за то, что тебе удалось так быстро решить эту проблему. И еще, может быть, тебе понравится вот это. Получил эту вещицу от знакомого перекупщика из Аткатлы. Как знать, может, они тебе подойдут.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27299)
AddexperienceParty(1300)
GiveGoldForce(500)
GiveItem("BOOT02",LastTalkedToBy)
SetGlobal("NADARIN","GLOBAL",2)
~ SOLVED_JOURNAL #27300 /* ~Сбежавший василиск
Этот сбежавший василиск больше никого не напугает. Надарин неплохо вознаградил меня его устранение.~ */ EXIT
END

IF ~  Global("NADARIN","GLOBAL",1)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Dead("BASILNAD")
~ THEN BEGIN 4 // from:
  SAY #15232 /* ~Слава богам, что на свете еще остались скучающие искатели приключений. Не знаю, что бы мы без тебя делали. Вот 500 золотых за твою помощь.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27299)
AddexperienceParty(1300)
GiveGoldForce(500)
SetGlobal("NADARIN","GLOBAL",2)
~ SOLVED_JOURNAL #27300 /* ~Сбежавший василиск
Этот сбежавший василиск больше никого не напугает. Надарин неплохо вознаградил меня его устранение.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #15233 /* ~Проклятье! Вы, искатели приключений, все одинаковые! У меня срочное дело, а тебе бы только неприятности устраивать! Да поглотят тебя все Девять Кругов Ада!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #15234 /* ~Благодарю тебя за спасение наших доков, не то они превратились бы в каменоломню!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #18715 /* ~~ */
  IF ~~ THEN EXIT
END
