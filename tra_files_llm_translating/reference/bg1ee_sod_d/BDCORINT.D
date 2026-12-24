// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCORINT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCORINT~

IF ~~ THEN BEGIN 0 // from:
  SAY #47460 /* ~Она лжет!~ */
  IF ~~ THEN EXTERN ~BDVALIS~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47492 /* ~Это всё ложь. Делтон, не верь ей...! Вы все меня знаете - знаете, что я никогда бы не предал Леди!~ [BD47492] */
  IF ~~ THEN REPLY #47493 /* ~Тогда расскажи нам свою версию истории.~ */ GOTO 2
  IF ~~ THEN REPLY #47494 /* ~Я не знаю ни этого, ни тебя, если на то пошло. Но я буду сохранять объективность. Расскажи нам, что произошло в Иннисфолле.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47495 /* ~Я услышал достаточно. Больше не желаю этого слушать.~ */ EXTERN ~BDDORNJ~ 16
  IF ~  !IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47495 /* ~Я услышал достаточно. Больше не желаю этого слушать.~ */ EXTERN ~BDLEOPAS~ 11
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #47497 /* ~Жители Иннисфолла бежали до нас, это правда. Из-за кустов, где я прятался, я видел всадника, который предупредил их о нашем приходе. Это был фермер, который работал на полях в несколько милях от деревни. Он увидел приближение батальона и предупредил своих товарищей. Это начало, и это конец истории.~ */
  IF ~~ THEN EXTERN ~BDVALIS~ 3
END

IF ~  Global("bd_trial_plot","bd4000",7)
Dead("bdvalis")
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 3 // from:
  SAY #47516 /* ~Прости меня, Валис. Я не хотел этого.~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",8)
~ EXTERN ~BDLEOPAS~ 13
END

IF ~  Global("bd_corinth_plot","bd4000",0)
GlobalLT("bd_trial_plot","bd4000",5)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 4 // from:
  SAY #47532 /* ~Что тебе надо?~ [BD47532] */
  IF ~  GlobalGT("bd_trial_plot","bd4000",0)
IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47533 /* ~Ничего кроме правды. Что случилось в Иннисфолле?~ */ DO ~SetGlobal("bd_corinth_plot","bd4000",1)
~ EXTERN ~BDDORNJ~ 17
  IF ~  GlobalGT("bd_trial_plot","bd4000",0)
!IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47533 /* ~Ничего кроме правды. Что случилось в Иннисфолле?~ */ DO ~SetGlobal("bd_corinth_plot","bd4000",1)
~ GOTO 5
  IF ~  Global("bd_trial_plot","bd4000",2)
~ THEN REPLY #47534 /* ~Ты знаешь, что я хочу. Насколько я понимаю, у тебя была семья в Иннисфолле.~ */ DO ~SetGlobal("bd_corinth_plot","bd4000",1)
~ GOTO 6
  IF ~  GlobalGT("bd_trial_plot","bd4000",0)
IsValidForPartyDialogue("Khalid")
~ THEN REPLY #47535 /* ~Что у тебя есть?~ */ DO ~SetGlobal("bd_corinth_plot","bd4000",1)
~ EXTERN ~BDKHALIJ~ 22
  IF ~  GlobalGT("bd_trial_plot","bd4000",0)
!IsValidForPartyDialogue("Khalid")
~ THEN REPLY #47535 /* ~Что у тебя есть?~ */ DO ~SetGlobal("bd_corinth_plot","bd4000",1)
~ GOTO 5
  IF ~~ THEN REPLY #47536 /* ~От тебя? Ничего.~ */ GOTO 16
END

IF ~~ THEN BEGIN 5 // from: 4.1 4.4 6.1 6.3 6.4 7.1 7.3 7.5
  SAY #47540 /* ~Мне нечего тебе сказать. Ты и так уже принял решение, я чувствую это. Они все приняли.~ */
  IF ~~ THEN REPLY #47541 /* ~Я не из них, Коринт. Я ещё не принял решение.~ */ GOTO 12
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #47542 /* ~Во имя Девяти Адов, о чём ты говоришь?~ */ EXTERN ~BDJAHEIJ~ 22
  IF ~  !IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #47542 /* ~Во имя Девяти Адов, о чём ты говоришь?~ */ GOTO 11
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47543 /* ~Признай свою вину, и я избавлю тебя от дальнейших страданий.~ */ EXTERN ~BDDORNJ~ 18
  IF ~  !IsValidForPartyDialogue("Dorn")
CheckStatGT(Player1,17,CHR)
~ THEN REPLY #47543 /* ~Признай свою вину, и я избавлю тебя от дальнейших страданий.~ */ GOTO 8
  IF ~  !IsValidForPartyDialogue("Dorn")
!CheckStatGT(Player1,17,CHR)
~ THEN REPLY #47543 /* ~Признай свою вину, и я избавлю тебя от дальнейших страданий.~ */ GOTO 11
END

IF ~~ THEN BEGIN 6 // from: 4.2 18.1
  SAY #47546 /* ~А если и так?~ */
  IF ~  Alignment(Player1,MASK_GOOD)
OR(2)
Class(Player1,PALADIN)
Class(Player1,CLERIC_ALL)
~ THEN REPLY #47547 /* ~Это абсолютно нормально, что ты захотел избавить их от конфронтации с Освободительным походом.~ */ GOTO 7
  IF ~  OR(2)
!Alignment(Player1,MASK_GOOD)
!Class(Player1,PALADIN)
OR(2)
!Alignment(Player1,MASK_GOOD)
!Class(Player1,CLERIC_ALL)
~ THEN REPLY #47547 /* ~Это абсолютно нормально, что ты захотел избавить их от конфронтации с Освободительным походом.~ */ GOTO 5
  IF ~  Alignment(Player1,MASK_GOOD)
OR(2)
Class(Player1,PALADIN)
Class(Player1,CLERIC_ALL)
~ THEN REPLY #47548 /* ~Это не то, во что мне хотелось бы углубляться.~ */ GOTO 7
  IF ~  OR(2)
!Alignment(Player1,MASK_GOOD)
!Class(Player1,PALADIN)
OR(2)
!Alignment(Player1,MASK_GOOD)
!Class(Player1,CLERIC_ALL)
~ THEN REPLY #47548 /* ~Это не то, во что мне хотелось бы углубляться.~ */ GOTO 5
  IF ~~ THEN REPLY #47549 /* ~Ты задаёшь вопрос, когда и так на самом деле знаешь ответ. У тебя была семья в Иннисфолле или нет?~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.2
  SAY #47550 /* ~Я... я верю в Каэлар. Она - свет. Моя семья многих потеряла в Войнах Драконьего Копья...~ */
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #47551 /* ~Смотреть, как еду и ценности отбирают у семьи - тяжёло, даже если ты знаешь, что это пойдёт на благородное дело.~ */ EXTERN ~BDMINSCJ~ 62
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #47551 /* ~Смотреть, как еду и ценности отбирают у семьи - тяжёло, даже если ты знаешь, что это пойдёт на благородное дело.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #47552 /* ~Я чувствую усталость в твоём голосе. Тебе надоело хранить секреты. Расскажи мне, что случилось в Иннисфолле.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #47552 /* ~Я чувствую усталость в твоём голосе. Тебе надоело хранить секреты. Расскажи мне, что случилось в Иннисфолле.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #47553 /* ~Они могли бы потерять ещё больше, если бы остались в Иннисфолле и попытались сопротивляться нам.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #47553 /* ~Они могли бы потерять ещё больше, если бы остались в Иннисфолле и попытались сопротивляться нам.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 5.4 7.2 7.4 12.2
  SAY #47555 /* ~Ах, боги, помогите мне...! Я предал моих друзьей, моих братьев по оружию... я предал Леди! Я сделал то, что говорила Валис... Я предупредил Иннисфолл о приближении Освободительного похода. Я не мог смотреть, как мою семью лишают имущества.~ */
  IF ~~ THEN REPLY #47556 /* ~Ты защищал своих близких, Коринт. В этом нет греха.~ */ DO ~SetGlobal("bd_trial_plot","bd4000",2)
~ GOTO 9
  IF ~~ THEN REPLY #47557 /* ~У меня нет собственной семьи, всё же, я понимаю твои чувства. Ты сделал то, что считал правильным. Ты больше ничего не мог сделать.~ */ DO ~SetGlobal("bd_trial_plot","bd4000",2)
~ GOTO 9
  IF ~~ THEN REPLY #47558 /* ~И поэтому ты предал Каэлар.~ */ DO ~SetGlobal("bd_trial_plot","bd4000",2)
~ GOTO 14
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1
  SAY #47559 /* ~Я сомневаюсь, что Леопас посмотрит на ситуацию с этой точки зрения. Валис уж точно нет.~ */
  IF ~~ THEN REPLY #47560 /* ~Будь сильным, Коринт. Ты переживёшь это, я обещаю.~ */ GOTO 10
  IF ~~ THEN REPLY #47561 /* ~Я разберусь с ними, не беспокойся об этом.~ */ GOTO 10
  IF ~~ THEN REPLY #47562 /* ~И не должны. Ты предал их.~ */ GOTO 17
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1 14.0 14.1
  SAY #47563 /* ~Да благословят тебя боги, <PRO_SIRMAAM>. Спасибо, и да благословят тебя боги, как за мою жизнь, так и за жизнь моей семьи.~ */
  IF ~~ THEN DO ~SetGlobal("bd_corinth_plot","bd4000",3)
~ UNSOLVED_JOURNAL #58790 /* ~Суд

Я должен продолжить расследование действий Коринта, а затем вернуться к Леопасу, когда выясню правду.

Следопыт Коринт предупредил деревню Иннисфолл, и это стоило Освободительному походу новобранцев и провизии. Его командир Леопас ждёт, что я объявлю Коринта виновным или невиновным. Это может быть сложно...~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 5.2 5.5 12.1 12.3 18.0 18.2 18.4
  SAY #47564 /* ~Отстань от меня! Пожалуйста, просто... просто оставь меня в покое.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_corinth_journal","locals",0)
~ THEN DO ~SetGlobal("bd_corinth_journal","locals",1)
~ UNSOLVED_JOURNAL #58789 /* ~Суд

Я должен продолжить расследование действий Коринта, а затем вернуться к Леопасу, когда выясню правду.

Я разговаривал со следопытом Коринтом, которого освободитель Валис обвиняет в том, что тот предал их в деревне Иннисфолл. Для того, кто хочет быстрее защищать свою невиновность, он, кажется, очень неохотно говорил со мной.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 5.0
  SAY #47565 /* ~Я не сделал ничего плохого. Ты должен поверить в это. Я не сделал ничего плохого.~ */
  IF ~~ THEN REPLY #47566 /* ~Не бойся, Коринт. Я верю тебе.~ */ GOTO 13
  IF ~~ THEN REPLY #47567 /* ~Ну, вперёд тогда. Убеди меня.~ */ GOTO 11
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #47568 /* ~Хорошее и плохое не имеет к этому никакого отношения. Ты предал свою госпожу или нет?~ */ GOTO 8
  IF ~  CheckStatLT(Player1,18,CHR)
~ THEN REPLY #47568 /* ~Хорошее и плохое не имеет к этому никакого отношения. Ты предал свою госпожу или нет?~ */ GOTO 11
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #47569 /* ~Тогда скажи это Леопасу, пожалуйста. Желательно прежде, чем эта проклятая Валис пустит стрелу мне в шею. Теперь у меня есть дела, которые нужно выполнить. Всего тебе хорошего.~ */
  IF ~~ THEN DO ~SetGlobal("bd_corinth_plot","bd4000",2)
~ UNSOLVED_JOURNAL #58789 /* ~Суд

Я должен продолжить расследование действий Коринта, а затем вернуться к Леопасу, когда выясню правду.

Я разговаривал со следопытом Коринтом, которого освободитель Валис обвиняет в том, что тот предал их в деревне Иннисфолл. Для того, кто хочет быстрее защищать свою невиновность, он, кажется, очень неохотно говорил со мной.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 8.2
  SAY #47570 /* ~Предал. Но я не хотел, ты должен мне поверить. Но я предал. Пожалуйста, милорд, не говори Леопасу. Он оторвёт мне голову, или, ещё хуже, позволит Валис делать со мной всё, что её душе захочется.~ */
  IF ~~ THEN REPLY #47571 /* ~Я не позволю этому случиться.~ */ GOTO 10
  IF ~~ THEN REPLY #47572 /* ~Успокойся, друг мой. Я не выдам тебя этим шакалам.~ */ GOTO 10
  IF ~~ THEN REPLY #47573 /* ~Возможно, мы сможем договориться. Сколько заплатишь за моё молчание?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #47574 /* ~Что? Я... я мало что могу предложить, милорд. Мои доспехи, мой меч, мой лук и колчан стрел. Горстку золота, больше ничего.~ */
  IF ~~ THEN REPLY #47575 /* ~Выкладывай. Всё.~ */ DO ~SetGlobal("bd_corinth_gave_bow","locals",1)
GiveItem("bdbow02",LastTalkedToBy(Myself))
GiveItem("leat10",LastTalkedToBy(Myself))
GiveItem("sw1h07",LastTalkedToBy(Myself))
GiveItem("arow02",LastTalkedToBy(Myself))
GivePartyGold(50)
~ GOTO 17
  IF ~~ THEN REPLY #47576 /* ~Это всё? Должно хватить.~ */ DO ~SetGlobal("bd_corinth_gave_bow","locals",1)
GiveItem("bdbow02",LastTalkedToBy(Myself))
GiveItem("leat10",LastTalkedToBy(Myself))
GiveItem("sw1h07",LastTalkedToBy(Myself))
GiveItem("arow02",LastTalkedToBy(Myself))
GivePartyGold(50)
~ GOTO 17
  IF ~~ THEN REPLY #47577 /* ~Недостаточно.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 4.5
  SAY #47582 /* ~Тогда проваливай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 9.2 15.0 15.1 15.2
  SAY #47586 /* ~Пожалуйста, милорд - у меня семья, жена и две дочери. Не рассказывай об этом Леопасу. Умоляю тебя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_corinth_plot","bd4000",3)
~ UNSOLVED_JOURNAL #58790 /* ~Суд

Я должен продолжить расследование действий Коринта, а затем вернуться к Леопасу, когда выясню правду.

Следопыт Коринт предупредил деревню Иннисфолл, и это стоило Освободительному походу новобранцев и провизии. Его командир Леопас ждёт, что я объявлю Коринта виновным или невиновным. Это может быть сложно...~ */ EXIT
END

IF ~  Global("bd_corinth_plot","bd4000",1)
GlobalLT("bd_trial_plot","bd4000",5)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 18 // from:
  SAY #47587 /* ~Пожалуйста, пожалуйста, почему ты не оставишь меня в покое?~ [BD47587] */
  IF ~~ THEN REPLY #47588 /* ~Я не могу этого сделать, Коринт. Пока не узнаю правду.~ */ GOTO 11
  IF ~  Global("bd_trial_plot","bd4000",2)
~ THEN REPLY #47589 /* ~Насколько я понимаю, у тебя была семья в Иннисфолле. Это правда?~ */ GOTO 6
  IF ~~ THEN REPLY #47590 /* ~Мне нравится смотреть, как ты мучаешься.~ */ GOTO 11
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #47591 /* ~Я знаю, что ты предал Освободительный поход, Коринт. Признавай свои грехи, бесполезная личинка!~ */ EXTERN ~BDGLINTJ~ 62
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #47591 /* ~Я знаю, что ты предал Освободительный поход, Коринт. Признавай свои грехи, бесполезная личинка!~ */ GOTO 11
END

IF ~  GlobalGT("bd_corinth_plot","bd4000",1)
GlobalLT("bd_trial_plot","bd4000",5)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 19 // from:
  SAY #47592 /* ~Ты уже разговаривал с Леопасом?~ [BD47592] */
  IF ~~ THEN REPLY #47593 /* ~Нет, ещё нет.~ */ GOTO 20
  IF ~~ THEN REPLY #47594 /* ~Нет, у меня на самом деле не было возможности поговорить с ним.~ */ GOTO 20
  IF ~~ THEN REPLY #47595 /* ~Поверь, ты бы узнал, если я поговорил.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0 19.1 19.2
  SAY #47596 /* ~Это ожидание сводит меня с ума! Я хочу, чтобы это закончилось, и чем быстрее, тем лучше.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #47862 /* ~Я этого не делал, клянусь, я этого не делал!~ */
  IF ~~ THEN EXTERN ~BDVALIS~ 25
END

IF ~~ THEN BEGIN 22 // from: 23.2 24.3
  SAY #47885 /* ~Я бы многое тебе сказал, но я не пойду против того, кто спас мне жизнь. Всего хорошего.~ [BD47885] */
  IF ~~ THEN DO ~EscapeAreaObject("crusader_camp")
~ EXIT
END

IF ~  GlobalGT("bd_trial_plot","bd4000",11)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 23 // from:
  SAY #47886 /* ~Кажется, я обязан тебе жизнью. Хотя... я не совсем уверен, насколько она дорога в последнее время.~ */
  IF ~~ THEN REPLY #47887 /* ~Любая жизнь имеет ценность, Коринт. Ты должен верить в это.~ */ GOTO 24
  IF ~~ THEN REPLY #47888 /* ~Тогда сделай её стоящей. Сделай, что должен, чтобы найти смысл в своих действиях.~ */ GOTO 25
  IF ~~ THEN REPLY #47889 /* ~Она мало для меня значит. Проваливай.~ */ GOTO 22
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #47890 /* ~Мне казалось, что я сумею с этим справиться. Сражаться за Каэлар, ради общего блага. Это то, что я хотел делать. Её дело праведное. Я верю в неё, но... кое-что из увиденного во время служения ей... кое-что сделанное...~ */
  IF ~~ THEN REPLY #47891 /* ~Тебе не нужно этого делать, Коринт. Возможно, ты не сможешь остановить Освободительный поход, но никто не может заставить тебя быть его частью.~ */ GOTO 26
  IF ~~ THEN REPLY #47892 /* ~Мы делаем то, что должны, чтобы выжить.~ */ GOTO 25
  IF ~~ THEN REPLY #47893 /* ~Война - это прародитель многих злодеяний.~ */ GOTO 25
  IF ~~ THEN REPLY #47894 /* ~Что ты на самом деле сделал? Я отвечу тебе: ничего. Ты ничего не знаешь об истинных ужасах, которые может предложить этот мир. Пошёл прочь, не хочу больше слышать это жалкое нытьё.~ */ GOTO 22
END

IF ~~ THEN BEGIN 25 // from: 23.1 24.1 24.2
  SAY #47895 /* ~Никто никогда не обвинял меня в том, что я гордый человек. Но я никогда не испытывал такого чувства, никогда раньше не стыдился. Я надеюсь, что Каэлар преуспеет. Надеюсь, что души мёртвых будут восстановлены. Но я не могу быть частью этого. Больше не могу.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.0 25.0
  SAY #47896 /* ~Как только подвернётся случай, я покину это место. Бегство может показаться не очень благородным, но это лучшее, что я могу сделать. Всё это - слишком. Это всё слишком велико для таких, как я.~ */
  IF ~~ THEN DO ~EscapeAreaObject("crusader_camp")
~ EXIT
  IF ~  Global("bd_corinth_plot","bd4000",3)
~ THEN DO ~ReputationInc(1)
EscapeAreaObject("crusader_camp")
~ EXIT
  IF ~  Global("bd_corinth_gave_bow","locals",0)
~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.2
  SAY #47897 /* ~Мой отец дал мне этот лук. Я бы хотел, чтобы ты взял его. Пожалуйста. Это всё, что я могу предложить тебе за твою помощь. Я не заслуживаю носить его. Мне он в любом случае не понадобится там, куда я собираюсь пойти. Всего хорошего.~ */
  IF ~~ THEN DO ~GiveItem("bdbow02",LastTalkedToBy(Myself))
EscapeAreaObject("crusader_camp")
~ EXIT
  IF ~  Global("bd_corinth_plot","bd4000",3)
~ THEN DO ~ReputationInc(1)
GiveItem("bdbow02",LastTalkedToBy(Myself))
EscapeAreaObject("crusader_camp")
~ EXIT
END
