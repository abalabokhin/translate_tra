// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LAKADA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LAKADA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18773 /* ~Стой, где стоишь, и назови свое имя!~ */
  IF ~~ THEN REPLY #18775 /* ~Мое имя <CHARNAME>, я путешествую в поисках приключений.~ */ GOTO 1
  IF ~~ THEN REPLY #18776 /* ~Тебе незачем знать мое имя. На самом деле, было бы лучше, если бы сначала ты назвал свое.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18778 /* ~С какой целью ты здесь?~ */
  IF ~~ THEN REPLY #18780 /* ~До меня дошли слухи, что поблизости завелись виверны.~ */ GOTO 2
  IF ~~ THEN REPLY #18782 /* ~До меня дошли слухи, что в этих лесах было замечено присутствие Железного Трона, и я здесь, чтобы выяснить это.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18784 /* ~Виверны?~ */
  IF ~~ THEN REPLY #18785 /* ~Да. С ужасными клыками и с таким сильным ядом в хвосте, что его достаточно для убийства дюжины лошадей.~ */ GOTO 3
  IF ~~ THEN REPLY #18786 /* ~О, нет причин для беспокойства. Они обычно придерживаются своих территорий, и если они еще ни разу не встречались, то и волноваться не стоит.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #18787 /* ~Э-э, прошу прощения, но у меня есть срочные дела в другом месте.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #18789 /* ~В самом деле. Так вот, могу тебя заверить, что здесь их нет, поскольку мы стоим тут лагерем уже довольно долгое время.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #18792 /* ~Что ж, боюсь, сейчас мы не рады посетителям. Парни, разберитесь тут, да побыстрее!~ */
  IF ~~ THEN DO ~CreateCreature("IRONGU",[1650.582],S)
CreateCreature("IRONGU",[1650.582],S)
CreateCreature("IRONGU",[1650.582],S)
CreateCreature("IRONGU",[1650.582],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #18794 /* ~Я Лакадаар из Железного Трона, а это мои ребята. Сожалею, но эта информация уже не выйдет за пределы этого леса. Устройте тут зачистку, парни, никто не должен знать о нашем присутствии здесь.~ */
  IF ~~ THEN DO ~CreateCreature("IRONGU",[1650.582],S)
CreateCreature("IRONGU",[1650.582],S)
CreateCreature("IRONGU",[1650.582],S)
CreateCreature("IRONGU",[1650.582],S)
Enemy()
~ EXIT
END
