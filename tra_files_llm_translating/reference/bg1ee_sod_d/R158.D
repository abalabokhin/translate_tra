// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : R158.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~R158~

IF ~~ THEN BEGIN 0 // from:
  SAY #2235 /* ~Эй, ты! Остановись и бросай оружие!~ */
  IF ~~ THEN REPLY #2258 /* ~Я сдаюсь!~ */ GOTO 4
  IF ~~ THEN REPLY #2259 /* ~Ни за что!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.0
  SAY #2236 /* ~Сдавайся! Ты разыскиваешься за убийство руководителей Железного Трона.~ */
  IF ~~ THEN REPLY #2260 /* ~Я сдаюсь, только не бейте меня.~ */ GOTO 4
  IF ~~ THEN REPLY #2261 /* ~Ничего не выйдет, болван.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2237 /* ~Что ты здесь делаешь?!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2238 /* ~Тебе не победить. Сдавайся, и тебе будет гарантирован справедливый суд.~ */
  IF ~~ THEN REPLY #2248 /* ~Раньше ад замерзнет, чем я сдамся такому, как ты.~ */ EXIT
  IF ~~ THEN REPLY #2249 /* ~Ладно, я сдаюсь.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.0 1.0 3.1
  SAY #2239 /* ~Обыскать! И отвести к главнокомандующему Анджело Досану.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2240 /* ~Плата за вход в город — шесть золотых с каждой группы путников. Пожалуйста, изложи... Постой-ка, это же тебя разыскивают за убийство. СТРАЖА! Сюда, тут преступн<PRO_MANWOMAN> с плакатов о розыске!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #2241 /* ~Сдавайся и сложи оружие.~ */
  IF ~~ THEN REPLY #2250 /* ~Проклятье, меня поймали. Отведи меня лучше к герцогу Эльтану, наверняка мы уладим это недоразумение.~ */ GOTO 7
  IF ~~ THEN REPLY #2251 /* ~Ни за что!~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #2242 /* ~Герцог Эльтан? Герцог уже неделю лежит при смерти. Сейчас командует Анджело Досан.~ */
  IF ~~ THEN REPLY #2252 /* ~Хм, раз так... тогда я не собираюсь сдаваться.~ */ EXIT
  IF ~~ THEN REPLY #2253 /* ~Что ж, веди меня к нему.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #2243 /* ~Главнокомандующий Досан, вот преступн<PRO_MANWOMAN>, что разыскивается за убийство руководителей Железного Трона.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #2244 /* ~На церемонию инаугурации вход только по приглашениям. У тебя есть приглашение?~ */
  IF ~~ THEN REPLY #2254 /* ~Да, держи.~ */ GOTO 10
  IF ~~ THEN REPLY #2255 /* ~Эх, у меня нету. Так что извиняюсь.~ */ GOTO 15
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #2245 /* ~Хорошо, можешь войти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #2246 /* ~Ты не можешь войти в... постой-ка, тебя же разыскивают за убийство. Сдавайся сейчас же!~ */
  IF ~~ THEN REPLY #2256 /* ~Твоя взяла, я сдаюсь.~ */ EXIT
  IF ~~ THEN REPLY #2257 /* ~Ты уж извини, но у меня есть дела поинтереснее, чем сидеть в тюрьме.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #2247 /* ~Это же убийца! Это <PRO_HESHE> разыскивается за убийство руководителей Железного Трона! Схватить <PRO_HISHER>!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #6939 /* ~Нам приказано выследить наемников, которые совершили убийства в Кендлкипе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #9018 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 9.1
  SAY #16994 /* ~Если у тебя нет приглашения, ты напрасно отнимаешь наше время. Пожалуйста, отойди.~ */
  IF ~~ THEN EXIT
END
