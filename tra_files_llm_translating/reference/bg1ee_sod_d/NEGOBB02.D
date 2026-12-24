// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NEGOBB02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NEGOBB02~

IF ~~ THEN BEGIN 0 // from:
  SAY #28149 /* ~Баргривьек — бог наших мест обитания и коор-пер... коро-пер...~ [NEG2] */
  IF ~~ THEN REPLY #28138 /* ~Кооперирования?~ */ EXTERN ~NEGOBB01~ 2
  IF ~~ THEN REPLY #28150 /* ~Координирования?~ */ EXTERN ~NEGOBB01~ 1
  IF ~~ THEN REPLY #28151 /* ~Корректирования?~ */ EXTERN ~NEGOBB01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #28152 /* ~Нет, тоже не верно. Баргривьек — бог ко... опе... рирования. Кооперирования! Наших места обитания и кооперирования?~ [NEG4] */
  IF ~~ THEN REPLY #28153 /* ~Я здесь именно по этому поводу, чтобы обсудить с Баргривьеком наше кооперирование. И ваши места обитания. И всё такое прочее.~ */ GOTO 2
  IF ~~ THEN REPLY #28154 /* ~Ваши места обитания и кооперирование? Что же это за жалостливый бог такой?~ */ EXTERN ~NEGOBB01~ 3
  IF ~~ THEN REPLY #28155 /* ~Мне проще убить вас, чем по стольку ждать от вас ответа на каждый свой вопрос.~ */ DO ~Shout(911)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #28156 /* ~Никто больше не сможет увидеть Баргривьека. Король Рогдок держит его подальше от посторонних.~ [NEG6] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #28146 /* ~Хорошо, отведите меня к Рогдоку.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #28147 /* ~Зачем я вообще трачу время на разговоры с вами? Говорите, где найти этого Рогдока.~ */ GOTO 3
  IF ~~ THEN REPLY #28148 /* ~Очередной недоросток? Ненавижу недоростков! Умрите, недоростки!~ */ DO ~Shout(911)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #28157 /* ~Рогдок внутри пещеры, охраняет Баргривьека от других племен. Я отведу тебя туда, так что не испорть нам там ничего!~ [NEG8] */
  IF ~~ THEN REPLY #11383 /* ~Спасибо за помощь.~ */ DO ~SetGlobal("TOUR_CAMP","OH2000",1)
ActionOverride("NEGUAR01",DisplayStringHead(Myself,28158))
~ EXIT
  IF ~~ THEN REPLY #28159 /* ~Вы лучше оставайтесь здесь и поучитесь говорить на всеобщем языке.~ */ EXIT
  IF ~~ THEN REPLY #28160 /* ~Надеюсь, этот Рогдок окажется смышленее своих охранников.~ */ DO ~SetGlobal("TOUR_CAMP","OH2000",1)
ActionOverride("NEGUAR01",DisplayStringHead(Myself,28158))
~ EXIT
END
