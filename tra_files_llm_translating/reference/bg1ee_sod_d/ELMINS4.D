// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ELMINS4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ELMINS4~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20531 /* ~<CHARNAME>! Прошу тебя, прекрати это безумие, дитя! Ты пятнаешь эти залы кровью невинных, и я не могу позволить этому продолжаться.~ */
  IF ~~ THEN REPLY #20535 /* ~Назад! Стойте, где стоите! Один из вас носит лицо моего приемного отца, а я знаю, что он мертв!~ */ EXTERN ~GORION3~ 0
  IF ~~ THEN REPLY #20538 /* ~Раскрой свою истинную натуру, доппельгангер! Ты такой же Эльминстер, как я — дроу Дриззт!~ */ GOTO 2
  IF ~~ THEN REPLY #20541 /* ~Объяснись! И если я увижу, что у тебя шевелится что-либо кроме губ, то убью тебя на месте или умру, пытаясь это сделать!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #20545 /* ~Пожалуйста, дитя, спрячь оружие и усмири свое безумие. Пойдем с нами и тогда, наконец, ты будешь в безопасности.~ */
  IF ~~ THEN REPLY #20546 /* ~Да, Эльминстер. Уведи меня из этого ужасного места, чтобы мне хоть пару мгновений побыть со своим приемным отцом.~ */ GOTO 4
  IF ~~ THEN REPLY #20547 /* ~Знаю я тебя, зеркальное отродье, ты такой же Эльминстер, как я — дроу Дриззт!~ */ GOTO 2
  IF ~~ THEN REPLY #20548 /* ~Ты говоришь, эти стены запятнаны кровью невинных? А кто же тогда преследовал меня по этим проклятым залам, повторял мое имя голосами тех, кто когда-то был мне знаком, лишь для того, чтобы приблизиться ко мне и вероломно напасть?~ */ EXTERN ~GORION3~ 1
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #20562 /* ~Но слава богам, ты не Дриззт. А что касается этого дряхлого обличья, неужели ты думаешь, что я позволил бы кому-то копировать его без особого разрешения? У меня есть авторские права на него, да будет тебе известно... Пойдем, бедная душа, оставим эту тьму позади и устремимся к свету. Мы втроем проводим тебя.~ */
  IF ~~ THEN REPLY #20563 /* ~Ладно, Эльминстер. Я последую за тобой отсюда, ты заслужил мое доверие.~ */ GOTO 4
  IF ~~ THEN REPLY #20564 /* ~Не смей пачкать слова о свете слюной, покрывающей твои зубы, порождение тьмы! Я уничтожу тебя, какой бы предательский облик ты ни приняло!~ */ GOTO 5
  IF ~~ THEN REPLY #20565 /* ~А как насчет того, кто носит лицо моего приемного отца, как маску? Я знаю, что он мертв, и только доппельгангер стал бы меня так преследовать!~ */ EXTERN ~GORION3~ 0
  IF ~~ THEN REPLY #20566 /* ~Что здесь происходит? Пока вы не объясните, я не стану доверять никому из вас!~ */ EXTERN ~GORION3~ 1
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #20571 /* ~Глупцом я был, старым и немощным, раз позволил этому случиться! Вот он я, Эльминстер Высокомерный, подталкивающий и подгоняющий, но никогда и ничего не делающий... Могущественнейший маг всех королевств, низведенный до роли презренного кукловода... Слушай внимательно, <CHARNAME>, с помощью доппельгангеров и мощной магии Саревок окружил тебя бесчисленными и жуткими иллюзиями. Не знаю, смогу ли я вообще проникнуть сквозь них и достучаться до тебя. Пришло время для смелого шага, дитя. Тебе надо отвергнуть эти гнусные иллюзии и позволить нам вывести тебя к реальности, где Саревок смертен и уязвим.~ */
  IF ~~ THEN REPLY #20575 /* ~Я мечтаю лишь о теплой постели и луче света, что пробудил бы меня от этого кошмара. Я последую за тобой, Эльминстер, и полностью тебе доверюсь.~ */ GOTO 4
  IF ~~ THEN REPLY #20576 /* ~Если это безумие, пусть оно и остается со мной! Если уйдете сейчас, я не буду пытаться вас убить!~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 3.0
  SAY #20577 /* ~Тогда держись рядом, <CHARNAME>, и не отходи от меня, ибо монстры, воображаемые и настоящие, всё еще прячутся за каждым углом. Я дам тебе дальнейшие указания, когда придет время.~ */
  IF ~~ THEN DO ~ActionOverride("GORION3",MoveToPoint([554.1133]))
ActionOverride("TETHTO3",MoveToPoint([610.1163]))
MoveToPoint([635.1106])
ActionOverride("GORION3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("TETHTO3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("ELMINS4",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT))
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1 3.1
  SAY #20578 /* ~Тс-с-с, так значит, плотская тварь! Сходи с ума, если желаешь, и почувствуй скрежет наших когтей в своем сознании!~ */
  IF ~~ THEN DO ~ActionOverride("GORION3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("TETHTO3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("ELMINS4",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT))
~ EXIT
END

IF ~  False()
~ THEN BEGIN 6 // from:
  SAY #20582 /* ~Успокойся, <CHARNAME>, и держись твердо. Хрупкая сфера реальности вокруг нас слабеет! Проклятье! Что бы ни происходило, не сопротивляйся им. Они всего лишь призрачные иллюзии и не смогут причинить вреда!~ */
  IF ~~ THEN DO ~ActionOverride("GORION3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("TETHTO3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("ELMINS4",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT))
~ EXIT
END

IF ~  False()
~ THEN BEGIN 7 // from:
  SAY #20581 /* ~Говорю тебе, держись рядом, иначе снова станешь жертвой своих заблуждений. Мы уже почти у цели.~ */
  IF ~~ THEN DO ~ActionOverride("GORION3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("TETHTO3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("ELMINS4",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT))
~ EXIT
END
