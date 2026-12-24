// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GORPEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GORPEL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #19535 /* ~Привет, коллега-искате<SONDAUGHTER> приключений! Иди сюда и выпей с Горпелом Хиндом и его отрядом Веселых Придурков! Со мной тут Фарлук Бесстрашный, Турпин Ревущий Следопыт и Нелик Хитрейший и Злобный из Воров! (Мы должны ему денег, поэтому и придумали прозвище получше...) Но хватит этих скучных предисловий! Садись к бару и расскажи нам небылицу о своих последних приключениях!~ */
  IF ~~ THEN REPLY #19539 /* ~Ну, как-то мне довелось побывать в Клоаквуде и с боем пробиваться через каждый уровень тайной охраняемой железной шахты, расположенной в самом его сердце! За каждым поворотом меня поджидали маги, метавшие в меня молнии и огненные шары, а после исчезавшие в дверях измерений, чтобы возобновить атаки с другой стороны! Да, много было потерь в той бойне, но я до сих пор с удовольствием вспоминаю об этом!~ */ DO ~SetNumTimesTalkedTo(1)
~ GOTO 1
  IF ~~ THEN REPLY #19543 /* ~Нет, небылицы меня не прельщают. Лучше держите их при себе, как и я. Всего хорошего и до свидания, мистер Хинд.~ */ DO ~SetNumTimesTalkedTo(1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19545 /* ~Железные шахты в Клоаквуде? Вот уж точно небылица, теперь у нас на одну больше. Мы принимаем тебя в почетные члены Веселых Придурков, пусть эль и дружба никогда не иссякнут в этих священных залах! Эй, пьяницы, тост за тебя, <CHARNAME>, и всех тех, кто окружает нас!~ */
  IF ~~ THEN DO ~CreateCreature("GRETEK",[743.1041],S)
CreateCreature("PARGUS",[681.1029],S)
CreateCreature("WILF",[775.1135],S)
CreateCreature("NADER",[845.992],S)
CreateCreature("ARLIN",[812.1057],S)
CreateCreature("CATURA",[376.1045],S)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19554 /* ~Всего хорошего и прощай, <CHARNAME>. Что-то мы засиделись, и нам уже пора в путь, не так ли, мои Веселые Придурки?~ */
  IF ~~ THEN DO ~CreateCreature("GRETEK",[743.1041],S)
CreateCreature("PARGUS",[681.1029],S)
CreateCreature("WILF",[775.1135],S)
CreateCreature("NADER",[845.992],S)
CreateCreature("ARLIN",[812.1057],S)
CreateCreature("CATURA",[376.1045],S)
ActionOverride("FARLUCK",EscapeArea())
ActionOverride("TURPIN",EscapeArea())
ActionOverride("NELIK",EscapeArea())
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  Dead("GRETEK")
Dead("PARGUS")
Dead("WILF")
Dead("NADER")
Dead("ARLIN")
Dead("CATURAK")
~ THEN BEGIN 3 // from:
  SAY #19610 /* ~Твое присутствие здесь сегодня было для нас большой честью, и мы поражены твоей доблестью. Однако я должен покинуть тебя, некоторые из моих ребят ранены и нуждаются в помощи. Теперь мы навсегда будем связаны дружбой, Горпел Хинд и ты, <CHARNAME>... Пойдемте, парни, и стойко переносите свои раны.~ */
  IF ~~ THEN DO ~ActionOverride("FARLUCK",EscapeArea())
ActionOverride("TURPIN",EscapeArea())
ActionOverride("NELIK",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #19611 /* ~Сражайтесь, храбрецы! Гретек и его прихвостни уже давно этого добивались.~ */
  IF ~~ THEN EXIT
END
