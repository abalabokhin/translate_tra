// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MAREK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MAREK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1420 /* ~Можно отвлечь тебя на минутку?~ */
  IF ~~ THEN REPLY #1425 /* ~Не сейчас.~ */ GOTO 1
  IF ~~ THEN REPLY #1426 /* ~В чём дело?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1421 /* ~Вообще-то, мы настаиваем. Нам нужно поговорить о твоей причастности к делам Железного Трона.~ */
  IF ~~ THEN REPLY #1428 /* ~Меня это не интересует.~ */ GOTO 2
  IF ~~ THEN REPLY #1429 /* ~Хорошо, продолжай. Что вы хотите?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #1422 /* ~Что ж, мы пытались тебя предупредить.~ */
  IF ~~ THEN DO ~ActionOverride("Lothander",EscapeArea())
SetGlobal("LothanderMove","GLOBAL",3)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #1423 /* ~Для начала, позволь представиться. Я Марек, а это мой напарник Лотандер. Я подумал, что тебе следует знать наши имена, ведь если ты не воспользуешься нашим советом, нас двоих тебе придется видеть чаще. Я знаю о твоем активном участии в разрушении Железного Трона, и не пытайся это отрицать. Мы с напарником работаем на вышеупомянутый Железный Трон. Мы подумали, что с нашей стороны будет вежливо предупредить тебя в последний раз: перестань вмешиваться в дела нашего нанимателя. Можешь не обращать внимания на мои слова, но если ты так поступишь, это будет твоим последним решением в жизни. До встречи.~ */
  IF ~~ THEN REPLY #1427 /* ~Можете угрожать, сколько угодно. Это не я стою одной ногой в могиле. Поплатятся те, кому хватит глупости встать у меня на пути.~ */ DO ~ActionOverride("Lothander",EscapeArea())
SetGlobal("LothanderMove","GLOBAL",3)
EscapeArea()
~ JOURNAL #7081 /* ~Мне угрожали два ассасина, работающие на Железный Трон. Их зовут Марек и Лотандер, и они велели мне оставить Железный Трон в покое.~ */ EXIT
  IF ~~ THEN REPLY #1430 /* ~Вот это да, спасибо за предупреждение.~ */ DO ~ActionOverride("Lothander",EscapeArea())
SetGlobal("LothanderMove","GLOBAL",3)
EscapeArea()
~ JOURNAL #7081 /* ~Мне угрожали два ассасина, работающие на Железный Трон. Их зовут Марек и Лотандер, и они велели мне оставить Железный Трон в покое.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 5 even though they appear after this state */
~  Global("MarekMove","GLOBAL",1)
HasItem("POTN47",Myself)
~ THEN BEGIN 4 // from:
  SAY #1424 /* ~Итак, полагаю, ты здесь за противоядием. Ты лишь приближаешь свою собственную смерть, но это не самое страшное в данную минуту.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  Global("MarekMove","GLOBAL",1)
HasItem("POTN47",Myself)
StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6296 /* ~Привет, <GIRLBOY>. Вот, возьми противоядие. Оно всё равно мне не нужно.~ */
  IF ~~ THEN DO ~GiveItem("POTN47",LastTalkedToBy)
~ EXIT
END

IF WEIGHT #3 ~  Global("MarekMove","GLOBAL",1)
!HasItem("POTN47",Myself)
~ THEN BEGIN 6 // from:
  SAY #9167 /* ~Я тебе череп расколю за такие дела!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
