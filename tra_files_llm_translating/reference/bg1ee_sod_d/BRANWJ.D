// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BRANWJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BRANWJ~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #16632 /* ~Ты не благороднее, чем отродья Локи, с которыми я рассталась.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #16633 /* ~Мы сражались достойно и храбро. Если Темпусу будет угодно, быть может, когда-нибудь я снова буду драться на твоей стороне.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("BranwP")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28340 /* ~Мне знакома боль, когда компаньоны злоупотребляют твоим доверием, Дорн. Но такое упертое стремление к мести не принесет тебе ничего хорошего.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 66
END

IF ~~ THEN BEGIN 3 // from:
  SAY #28341 /* ~Пусть Темпус и бог войны, но он не упивается бессмысленной бойней. Возможно, тебе пора найти нового покровителя.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH3010")
~ THEN BEGIN 4 // from:
  SAY #28982 /* ~Кощунство! Последователи Культа Темной Луны осквернили храм Сокрушителя Врагов! Давай же во имя Темпуса сметем этих закутанных в тень негодяев с горы.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 29
END

IF ~~ THEN BEGIN 5 // from:
  SAY #30389 /* ~Клянусь Сокрушителем Врагов, мне совсем не нравятся твои намеки, полуорк.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 188
END

IF ~~ THEN BEGIN 6 // from:
  SAY #30536 /* ~Клянусь Сокрушителем Врагов, я сказала...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 239
END

IF ~~ THEN BEGIN 7 // from:
  SAY #32755 /* ~Во имя Темпуса! Ведь в эти клетки сажали бойцовых зверей и монстров. Так священники Сокрушителя Врагов оттачивали свои боевые навыки.~ */
  IF ~~ THEN DO ~SetGlobal("bd_rsu101","OH3020",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #32778 /* ~К чему такая спешка, Транциг? Ты лишь оттянешь неизбежное.~ */
  IF ~~ THEN EXTERN ~TRANZI~ 13
END

IF ~~ THEN BEGIN 9 // from:
  SAY #32780 /* ~Для тебя это привычное дело — обратить кого-то в камень, маг?~ */
  IF ~~ THEN EXTERN ~TRANZI~ 14
END

IF ~~ THEN BEGIN 10 // from:
  SAY #32782 /* ~Я же сказала, что увижу тебя мертвым, прежде чем увижу снова берега родных островов, трус, и во имя Темпуса, так и будет! Приготовься!~ */
  IF ~~ THEN DO ~ActionOverride("Tranzig",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #32783 /* ~Ты не дождешься от нас пощады, злодей! Во имя Темпуса я сражу тебя!~ */
  IF ~~ THEN REPLY #32840 /* ~Он нужен нам живым, Бранвен. Если ты действительно в долгу передо мной, ты не станешь его добивать.~ */ GOTO 12
  IF ~~ THEN REPLY #8875 /* ~Никакой пощады такому, как ты!~ */ EXTERN ~TRANZI~ 10
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #32841 /* ~Тогда вытяни из него то, что тебе нужно! Я разберусь с этим трусом позже. Клянусь Темпусом.~ */
  IF ~~ THEN REPLY #8876 /* ~Тогда выкладывай всё, что знаешь! Если меня удовлетворит твой рассказ, я сохраню тебе жизнь.~ */ EXTERN ~TRANZI~ 8
  IF ~~ THEN REPLY #8875 /* ~Никакой пощады такому, как ты!~ */ EXTERN ~TRANZI~ 10
END
