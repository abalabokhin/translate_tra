// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTBE4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTBE4~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8069 /* ~Кто... кто здесь? Я не жду никаких гостей. Т-ты с оружием, наверное, хочешь меня обворовать, да? Пожалуйста, не трогай меня.~ */
  IF ~~ THEN REPLY #8073 /* ~Я не занимаюсь воровством. Мои извинения, мне не хотелось тебя пугать.~ */ GOTO 1
  IF ~~ THEN REPLY #8074 /* ~Ты довольно быстро разобрался в ситуации. Веди себя тихо, и я не причиню тебе вреда.~ */ GOTO 2
  IF ~~ THEN REPLY #8075 /* ~Ты меня совершенно не интересуешь. Мне просто хотелось осмотреть этот дом.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8070 /* ~В таком случае, что могло привести тебя в мой дом? Дверь была закрыта. «Случайно» войти нельзя. Если у тебя нет ко мне никаких дел, пожалуйста, уходи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8071 /* ~У меня есть лишь небольшие сбережения и скудное имущество. Ты мало что получишь с меня. Пожалуйста, оставь меня в покое.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8072 /* ~Ты, должно быть, не в себе, если вламываешься в дома просто для того, чтобы взглянуть на них! Пугаешь народ безо всякой надобности. Пожалуйста, покинь мой дом тем же путем, каким тебя сюда занесло!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #8076 /* ~Я слабый старик, память уже отказывает мне. Не думаю, что смогу оказаться полезным для тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9051 /* ~Ты поступаешь плохо! Уходи!~ */
  IF ~~ THEN EXIT
END
