// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDUMAR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDUMAR~

IF ~~ THEN BEGIN 0 // from:
  SAY #41802 /* ~Каэлет. На поверхности не разговаривают, как мы, помнишь?~ [BD41802] */
  IF ~~ THEN EXTERN ~BDKAELET~ 1
END

IF ~  Dead("BDANKH01")
AreaCheck("BD5100")
Global("bd_sdd318_drow_teens","bd5100",0)
~ THEN BEGIN 1 // from:
  SAY #41810 /* ~Зачем ты помогаешь нам? Ты должно быть ждешь что-то взамен.~ */
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",1)
~ THEN REPLY #69490 /* ~Я столкнулся с боевым отрядом дроу, который искал вас, но они погибли от моей руки. Если это стоит награды, я приму её.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",1)
~ EXTERN ~BDKAELET~ 13
  IF ~~ THEN REPLY #66044 /* ~Я просто рад, что смог помочь. Идите своей дорогой.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",1)
~ EXTERN ~BDKAELET~ 2
  IF ~~ THEN REPLY #66045 /* ~Я надеялся, что у вас будет что-то стоящее моего времени. Если нет - идите прочь.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",1)
~ EXTERN ~BDKAELET~ 2
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41811 /* ~Я ничего не жду, только лишь хочу вернуть вас к вашим людям. Они ищут вас.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",1)
~ GOTO 2
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41812 /* ~Предполагая, что у вас нет денег... у вас нет денег, не так ли? Нет? Думаю, что нет... вы можете расплатиться просто, пойдя со мной. Оставим мое вознаграждение за Шапуром.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",1)
~ GOTO 2
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41813 /* ~Я здесь, чтобы забрать вас. Идите за мной.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.3 1.4 1.5
  SAY #41818 /* ~Нет! Мы не пойдем. Дома нас ничего не ждет. Мы просто понесем наказание, особенно я.~ */
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",1)
~ THEN REPLY #69491 /* ~Вам не нужно возвращаться домой. Я уничтожил боевой отряд, который искал вас.~ */ EXTERN ~BDKAELET~ 13
  IF ~~ THEN REPLY #41819 /* ~Почему именно ты?~ */ GOTO 3
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41820 /* ~Наверняка тебя ждет прекрасная карьера дроу в... чем бы вы там ни занимались. А теперь пошли.~ */ EXTERN ~BDKAELET~ 3
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41821 /* ~Тогда вернитесь и предстаньте перед наказанием, как взрослые.~ */ EXTERN ~BDKAELET~ 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #41829 /* ~Я мужчина и слуга низшей касты. Мы обоюдно решили сбежать, но если нас поймают, мое наказание будет гораздо более жестоким, чем у Каэлет.~ */
  IF ~  !IsValidForPartyDialogue("viconia")
~ THEN REPLY #41830 /* ~Зачем вы сбежали из Андердарка? Жизнь на поверхности не легка для таких, как вы.~ */ EXTERN ~BDKAELET~ 3
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN REPLY #41830 /* ~Зачем вы сбежали из Андердарка? Жизнь на поверхности не легка для таких, как вы.~ */ EXTERN ~BDVICONJ~ 33
  IF ~~ THEN REPLY #41831 /* ~Ой-ой. Кажется, я начинаю понимать, к чему ты клонишь.~ */ EXTERN ~BDKAELET~ 3
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41832 /* ~Не повезло вам, однако не повезет еще больше, если вы попытаетесь мне перечить.~ */ EXTERN ~BDKAELET~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66048 /* ~Мы выживем, пока Каэлет меня защищает.~ */
  IF ~~ THEN EXTERN ~BDKAELET~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41842 /* ~Это, действительно он! Баэлот Дуралейтель!~ */
  IF ~~ THEN EXTERN ~BDBAELOJ~ 28
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41846 /* ~Легендарный Баэлот — шарлатан, что зарабатывает себе на жизнь исполняя трюки для жителей поверхности. ~ */
  IF ~~ THEN EXTERN ~BDBAELOJ~ 29
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 74
END

IF ~~ THEN BEGIN 7 // from:
  SAY #41858 /* ~Наверняка ты обустроила новую жизнь на поверхности.~ */
  IF ~~ THEN EXTERN ~BDVICONJ~ 36
END

IF ~~ THEN BEGIN 8 // from:
  SAY #41873 /* ~Возможно, <PRO_HESHE> прав<PRO_HIMHER>, Каэлет. Ты сильна, но, ты, возможно, не сможешь защитить нас на поверхности.~ */
  IF ~~ THEN EXTERN ~BDKAELET~ 10
END

IF ~~ THEN BEGIN 9 // from:
  SAY #41875 /* ~Я буду ждать, госпожа.~ */
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41876 /* ~Это очень, э-э, романтично. А теперь отправляйтесь в северную пещеру, где вас ждет Шапур.~ */ EXTERN ~BDKAELET~ 12
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41877 /* ~Ну же, хватит болтать, убирайтесь отсюда. В северной пещере ждет ваш народ.~ */ EXTERN ~BDKAELET~ 12
  IF ~~ THEN REPLY #41878 /* ~Тогда отправляйтесь домой. Обратный путь может быть опасным.~ */ EXTERN ~BDKAELET~ 12
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41879 /* ~Ты не заставишь нас пойти с тобой. Мы скорее умрем, чем расстанемся. Даже если ты возьмешь нас в плен, мы сбежим снова, как только появится возможность.~ */
  IF ~~ THEN REPLY #41880 /* ~Не мое это дело, препятствовать настоящей любви. Но убежать от тех, кто ищет вас, будет непросто.~ */ EXTERN ~BDKAELET~ 11
  IF ~~ THEN REPLY #41881 /* ~Вам не обо мне стоит беспокоится, а о вашем народе.~ */ EXTERN ~BDKAELET~ 11
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41882 /* ~Если я не верну вас к Шапур, то рискую разгневать ее. А на это я пойти не готов<PRO_HIMHER>.~ */ EXTERN ~BDKAELET~ 11
END

IF ~~ THEN BEGIN 11 // from:
  SAY #41888 /* ~Прощай. Мы никогда не забудем тебя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",3)
GiveItem("bdinsigc",LastTalkedToBy(Myself))
AddJournalEntry(61920,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #62576 /* ~«Спасибо». Мы правда благодарим тебя. А теперь нам надо на поверхность. Прощай!~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",3)
AddexperienceParty(6000)
AddJournalEntry(61922,QUEST_DONE)
~ EXIT
END

IF ~  Global("bd_sdd318_drow_teens","bd5100",2)
Global("bd_sdd318_drows_hostile","bd5100",1)
AreaCheck("BD5100")
~ THEN BEGIN 13 // from:
  SAY #66051 /* ~Я думала, что здесь будут наши, чтобы отвести нас домой. Вместо этого я вижу только их трупы. Какое приятное зрелище.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_shapur_dead","bd5100",1)
~ EXTERN ~BDKAELET~ 16
  IF ~  Global("bd_sdd318_crusaders_leave","bd5100",0)
!Dead("bdtherli")
~ THEN DO ~SetGlobal("bd_sdd318_shapur_dead","bd5100",1)
~ EXTERN ~BDTHERLI~ 9
  IF ~  Global("bd_sdd318_crusaders_leave","bd5100",0)
!Dead("bdtherli")
Global("bd_sdd318_therli_patrols","bd5100",0)
~ THEN DO ~SetGlobal("bd_sdd318_shapur_dead","bd5100",1)
~ EXTERN ~BDTHERLI~ 7
END

IF ~~ THEN BEGIN 14 // from:
  SAY #66057 /* ~Нам нужна помощь. Мы чуть не оказались в животе у анкхега.~ */
  IF ~~ THEN EXTERN ~BDTHERLI~ 10
END

IF ~~ THEN BEGIN 15 // from:
  SAY #41274 /* ~Если бы не твоя сила, Каэлет, мне бы не хватило смелости выйти. Ты — тьма, в которой мне комфортно.~ [BD41274] */
  IF ~~ THEN EXTERN ~BDKAELET~ 19
END

IF ~  GlobalLT("bd_sdd318_drow_teens","bd5000",4)
AreaCheck("BD5000")
~ THEN BEGIN 16 // from:
  SAY #41278 /* ~Достигнув поверхности, мы начали искать место для укрытия и обдумывать наш следующий шаг. Тогда мы увидели дым от костра огров и попросили присоединиться к ним. Мурс согласилась.~ */
  IF ~  Dead("bdmurs")
~ THEN REPLY #41279 /* ~Приятно видеть, что ты в добром здравии, но подойдет ли тебе жизнь среди огров?~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5000",4)
~ EXTERN ~BDKAELET~ 20
  IF ~  !Dead("bdmurs")
~ THEN REPLY #41279 /* ~Приятно видеть, что ты в добром здравии, но подойдет ли тебе жизнь среди огров?~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5000",4)
~ EXTERN ~BDKAELET~ 21
  IF ~  Dead("bdmurs")
~ THEN REPLY #41280 /* ~От дроу к ограм. Наверное, это шаг вперед.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5000",4)
~ EXTERN ~BDKAELET~ 20
  IF ~  !Dead("bdmurs")
~ THEN REPLY #41280 /* ~От дроу к ограм. Наверное, это шаг вперед.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5000",4)
~ EXTERN ~BDKAELET~ 21
  IF ~~ THEN REPLY #41281 /* ~С меня хватит этой утомительной истории.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5000",4)
~ EXTERN ~BDKAELET~ 22
END

IF ~  Global("bd_sdd318_drow_teens","bd5000",4)
AreaCheck("BD5000")
~ THEN BEGIN 17 // from:
  SAY #41286 /* ~Мы правда очень тебе благодарны.~ */
  IF ~~ THEN EXTERN ~BDKAELET~ 22
END

IF ~  RandomNum(4,1)
~ THEN BEGIN 18 // from:
  SAY #70621 /* ~Я делаю все возможное.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 19 // from:
  SAY #70622 /* ~Что теперь?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 20 // from:
  SAY #70623 /* ~Я думаю, мы потерялись.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 21 // from:
  SAY #70624 /* ~Осторожно!~ */
  IF ~~ THEN DO ~SetSequence(SEQ_ATTACK_SLASH)
~ EXIT
END
