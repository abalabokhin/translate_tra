// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : VELVET.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~VELVET~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #14859 /* ~Сюда, сюда! Подходите и делайте ставки на птичек, прямо здесь у Вельвета! Подходите, не будьте трусливыми как курицы!~ */
  IF ~~ THEN REPLY #14861 /* ~Ставлю на коричневую.~ */ GOTO 1
  IF ~~ THEN REPLY #14860 /* ~Ставлю на черную.~ */ GOTO 1
  IF ~~ THEN REPLY #14862 /* ~Извини, я не играю в азартные игры.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #14863 /* ~Двойной выигрыш или ничего! Сколько ты хочешь поставить?~ */
  IF ~~ THEN REPLY #14864 /* ~35 золотых.~ */ GOTO 10
  IF ~~ THEN REPLY #14865 /* ~65 золотых.~ */ GOTO 10
  IF ~~ THEN REPLY #14866 /* ~100 золотых.~ */ GOTO 10
  IF ~~ THEN REPLY #14867 /* ~Эй, я не буду делать ставку!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.3
  SAY #14868 /* ~Ты либо трусишь, как курица, либо умничаешь, как паладин! Если честно, курицы мне нравятся больше.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #14869 /* ~Хм! Вот твои 35 золотых плюс еще 30. Оставшиеся 5 золотых мне на покупку новой курицы.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #14870 /* ~Хм! Вот твои 65 золотых плюс еще 60. Оставшиеся 5 золотых мне на покупку новой курицы.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #14871 /* ~Хм! Вот твои 100 золотых плюс еще 95. Оставшиеся 5 золотых мне на покупку новой курицы.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 6 // from:
  SAY #14872 /* ~Эх! Повезет в другой раз, <GIRLBOY>. Повезет в другой раз.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 7 // from:
  SAY #14873 /* ~Эй! Здесь участвуют только наши курицы, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 8 // from:
  SAY #14874 /* ~Хм! Вот уж что мне нужно меньше всего, так это компания всяких самодовольных паладиноподобных тупиц, типа тебя, затыкающих мне рот.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 9 // from:
  SAY #14875 /* ~Сожалею, но с одной курицей бой не устроишь. Приходи завтра, я достану парочку новеньких специально для тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.0 1.1 1.2
  SAY #14888 /* ~Рад слышать, рад слышать.~ */
  IF ~~ THEN JOURNAL #15710 /* ~Радостная атмосфера карнавала в Нашкеле просто заразительна. Вельвет и его бойцовые курицы так меня вдохновили, что я даже поучаствовал в одной безобидной азартной игре.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 11 // from:
  SAY #15208 /* ~У нас тут своя жизнь, дубина, и я не советую тебе вмешиваться.~ */
  IF ~~ THEN EXIT
END
