// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGARRIC.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGARRIC~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66441 /* ~Что-то мне не нравится об этом месте... В основном трупы. Ты действительно хочешь оставить меня в этом мрачном месте?~ */
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("garrick")
~ THEN REPLY #66442 /* ~Возвращайся туда, где мы вошли в склеп. Если мне понадобятся твои навыки, я буду искать тебя там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 1
  IF ~~ THEN REPLY #66443 /* ~Нет. Оставайся со мной, это будет лучше для нас обоих.~ */ GOTO 2
  IF ~~ THEN REPLY #66444 /* ~Подожди меня здесь, Гаррик. Никуда не уходи, ты можешь мне понадобиться.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #66445 /* ~Я буду чувствовать себя безопаснее рядом с тобой, <CHARNAME>. Но если ты считаешь, что так будет лучше, я сделаю, как ты просишь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #66446 /* ~Хм. Я не подумал об этом раньше. Ну, если мы собираемся сделать это, то давай сделаем.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 3 // from:
  SAY #66447 /* ~Закончили, <CHARNAME>? Очистили склеп от сторонников Саревока?~ */
  IF ~~ THEN REPLY #66448 /* ~Еще нет. Пойдем со мной, Гаррик.~ */ GOTO 4
  IF ~~ THEN REPLY #66449 /* ~Я разбираюсь с этим. Оставайся здесь. Я вернусь, если понадобится.~ */ GOTO 5
  IF ~~ THEN REPLY #66450 /* ~Оставайся здесь. В маловероятном случае, если мне потребуются твои услуги, я приду за тобой.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #66451 /* ~Я должен сказать, что это не было великолепным приглашением. Но я все равно присоединюсь к тебе.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1 3.2
  SAY #66452 /* ~Я сделаю, как ты просишь, и останусь здесь.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("BD_Garrick_Play","BD0109",2)
~ THEN BEGIN 6 // from:
  SAY #34450 /* ~Постой... я тебя знаю, не так ли?~ */
  IF ~~ THEN REPLY #52741 /* ~Прошло совсем немного времени с тех пор, как мы рисковали бок о бок, не так ли, Гаррик?~ */ DO ~SetGlobal("BD_RECOGNIZE_GARRICK","LOCALS",1)
~ GOTO 10
  IF ~~ THEN REPLY #52742 /* ~Возможно, я <CHARNAME> — спасите<PRO_SONDAUGHTER> Врат Балдура. Но тебя я не знаю.~ */ GOTO 8
  IF ~~ THEN REPLY #52743 /* ~Знай дальше и помалкивай.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 11.2
  SAY #34451 /* ~Они наверху, я так полагаю. Просто следуй крикам, и молись, что ты не прервешь их спор...~ */
  IF ~~ THEN DO ~SetGlobal("BD_Garrick_Play","BD0109",6)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #52744 /* ~Тогда нужно это исправить! Я Гаррик. Не менее известный исполнитель, хотя правила дома, увы, не позволяют мне в полной мере продемонстрировать свои таланты. Прошу, присоединяйся.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
MoveToPointNoInterrupt([599.508])
FaceObject(LastTalkedToBy)
SetGlobal("BD_Garrick_Play","BD0109",2)
DialogueInterrupt(TRUE)
~ EXIT
  IF ~  GlobalGT("BD_Garrick_Move","BD0109",0)
~ THEN DO ~SetGlobal("BD_Garrick_Move","BD0109",2)
~ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #52745 /* ~Ты в таверне, <PRO_BROTHERSISTER>, и люди здесь общаются друг с другом. Но если ты предпочитаешь не разговаривать вообще, то я исполню твоё желание. Прощай.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
MoveToPointNoInterrupt([599.508])
SetGlobal("BD_Garrick_Play","BD0109",2)
SetGlobal("BD_Garrick_no_forcetalk","BD0109",1)
DialogueInterrupt(TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.0
  SAY #37913 /* ~<CHARNAME>, это ты. Пожалуйста, присоединяйся.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
MoveToPointNoInterrupt([599.508])
FaceObject(LastTalkedToBy)
SetGlobal("BD_Garrick_Play","BD0109",2)
DialogueInterrupt(TRUE)
~ EXIT
  IF ~  GlobalGT("BD_Garrick_Move","BD0109",0)
~ THEN DO ~SetGlobal("BD_Garrick_Move","BD0109",2)
~ GOTO 11
END

IF ~  Global("BD_Garrick_Play","BD0109",2)
~ THEN BEGIN 11 // from: 8.1 10.1
  SAY #34452 /* ~Расскажи мне свою историю. Что привело тебя сюда?~ */
  IF ~~ THEN REPLY #34453 /* ~Я здесь за твоей помощью, Гаррик. В ближайшее время, я отправляюсь в путешествие на север. Я хочу, чтобы ты присоединился ко мне.~ */ DO ~SetGlobal("BD_Spoken_Garrick","GLOBAL",1)
~ GOTO 38
  IF ~  Global("BD_RECOGNIZE_GARRICK","LOCALS",1)
~ THEN REPLY #34454 /* ~Ты, конечно же. Мне уже давно хочется послушать твое пение.~ */ DO ~SetGlobal("BD_Spoken_Garrick","GLOBAL",1)
~ GOTO 13
  IF ~~ THEN REPLY #34456 /* ~Я ищу пару воров — Сафану и Корана. Они были здесь?~ */ DO ~SetGlobal("BD_Spoken_Garrick","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #52746 /* ~Мои две ноги, которые точно также уведут меня от этого бесцельного разговора.~ */ DO ~SetGlobal("BD_Spoken_Garrick","GLOBAL",1)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.3
  SAY #52747 /* ~Если ты хочешь оскорбить меня, то придётся придумать что-нибудь получше. В последнее время у мена кожа стала слишком толстой. Прощай.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Garrick_Play","BD0109",6)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #34459 /* ~Боюсь, еще придется подождать. «Эльфийская песня» очень разборчива в выборе исполнителей, о чём моя любовь мне бесконечно напоминает.~ */
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #34460 /* ~Твое пение не такое уж и плохое.~ */ EXTERN ~BDSAFANJ~ 5
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #34460 /* ~Твое пение не такое уж и плохое.~ */ GOTO 16
  IF ~~ THEN REPLY #34461 /* ~Твоя кто?~ */ GOTO 20
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #34462 /* ~Я отправляюсь на север с первыми лучами солнца. Присоединяйся ко мне и ты сможешь петь, что захочешь.~ */ EXTERN ~BDMINSCJ~ 9
  IF ~  !IsValidForPartyDialogue("Minsc")
~ THEN REPLY #34462 /* ~Я отправляюсь на север с первыми лучами солнца. Присоединяйся ко мне и ты сможешь петь, что захочешь.~ */ GOTO 38
END

IF ~~ THEN BEGIN 14 // from:
  SAY #52751 /* ~Это правда, к сожалению. Её песней и только её песней клиентам здесь разрешено наслаждаться. ~ */
  IF ~~ THEN EXTERN ~BDDYNAHJ~ 13
END

IF ~~ THEN BEGIN 15 // from:
  SAY #52753 /* ~Ответ на этот вопрос достаточно прост...~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #34463 /* ~Спасибо за комплимент, но не качество моего голоса удерживает меня от выступления, а традиция.~ */
  IF ~~ THEN GOTO 17
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 12
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #38694 /* ~Таверна «Эльфийская песнь» получила свое название благодаря призраку неизвестной служанки-эльфийки, которая умерла давным давно при странных обстоятельствах.~ */
  IF ~~ THEN GOTO 18
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 6
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #38695 /* ~Говорят, если прислушаться, здесь можно услышать ее скорбную песнь. И владелица неуклонно настаивает на том, что те, кто попытается навредить таверне, потом уже не смогут услышать ничего иного.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #38696 /* ~Я собираюсь покинуть это место... отправлюсь куда-нибудь, где смогут оценить мой талант. Но давай не будем об этом. У меня хорошие новости...~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 20 // from: 13.2
  SAY #34464 /* ~Ты разве не знаешь? Конечно же, нет, откуда? Ну, это правда.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 21 // from:
  SAY #34466 /* ~Я не видел тебя с тех пор... ну, даже не помню с каких пор.~ */
  IF ~~ THEN REPLY #34467 /* ~С той поры многое изменилось.~ */ GOTO 23
  IF ~~ THEN REPLY #34468 /* ~Зато я хорошо это помню, не взирая на вещи, которые хотелось бы забыть.~ */ GOTO 22
  IF ~~ THEN REPLY #34469 /* ~Я здесь не для того, чтобы вспоминать прошлое. Я отправляюсь на север с первыми лучами солнца и хочу, чтобы ты пошел со мной.~ */ GOTO 38
END

IF ~~ THEN BEGIN 22 // from: 21.1
  SAY #34470 /* ~Давай не будем зацикливаться на этом. У меня хорошие новости...~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 21.0
  SAY #34471 /* ~Для нас обоих...~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 15.0 19.0 20.0 22.0 23.0
  SAY #34472 /* ~Я влюблен!~ */
  IF ~~ THEN REPLY #34473 /* ~Это замечательная новость!~ */ GOTO 25
  IF ~~ THEN REPLY #34474 /* ~Ты шутишь.~ */ GOTO 26
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #34475 /* ~Серьезно? Или это просто бредни барда?~ */ EXTERN ~BDSAFANJ~ 7
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #34475 /* ~Серьезно? Или это просто бредни барда?~ */ GOTO 28
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #34476 /* ~Ты так считаешь? Возможно, ты можешь поговорить с Алит и попытаться убедить ее в этом.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 26 // from: 24.1
  SAY #34477 /* ~Я сам едва в это верю, но это так.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Garrick_Play","BD0109",3)
ClearActions(LastTalkedToBy)
StartCutSceneMode()
ActionOverride("bdalyth",MoveToPoint([664.501]))
Wait(3)
ActionOverride("bdalyth",FaceObject(LastTalkedToBy))
SmallWait(2)
EndCutSceneMode()
ActionOverride("bdalyth",StartDialogNoSet(LastTalkedToBy))
~ EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #34479 /* ~Ах, моя дорогая, я рад, что ты здесь.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 28 // from: 24.3
  SAY #34480 /* ~Ну... ТАКИХ искренних чувств я ещё никогда не испытывал.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 25.0 28.0
  SAY #34481 /* ~Объектом моей любви является... не то что она в меня, как я в нее.~ */
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #34482 /* ~Безответная любовь. Самая неприятная разновидность.~ */ EXTERN ~BDSAFANJ~ 8
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #34482 /* ~Безответная любовь. Самая неприятная разновидность.~ */ GOTO 30
  IF ~~ THEN REPLY #34483 /* ~Я в шоке.~ */ GOTO 32
  IF ~~ THEN REPLY #34484 /* ~Ты бард, живущий впроголодь, еле зарабатывающий на свой ужин. Кто в здравом уме смог бы противостоять твоим чарам?~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 29.1
  SAY #34485 /* ~Я уверен, что в конце концов она придет.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Garrick_Play","BD0109",4)
ClearActions(LastTalkedToBy)
StartCutSceneMode()
ActionOverride("bdalyth",MoveToPoint([664.501]))
Wait(3)
ActionOverride("bdalyth",FaceObject(LastTalkedToBy))
SmallWait(2)
EndCutSceneMode()
ActionOverride("bdalyth",StartDialogNoSet(LastTalkedToBy))
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 10
END

IF ~~ THEN BEGIN 31 // from: 29.3 32.0
  SAY #34486 /* ~Ее имя Алит. Я зову её — Али. Ей это не нравится. Уверен, что в конце концов она придет.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Garrick_Play","BD0109",4)
ClearActions(LastTalkedToBy)
StartCutSceneMode()
ActionOverride("bdalyth",MoveToPoint([664.501]))
Wait(3)
ActionOverride("bdalyth",FaceObject(LastTalkedToBy))
SmallWait(2)
EndCutSceneMode()
ActionOverride("bdalyth",StartDialogNoSet(LastTalkedToBy))
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 10
END

IF ~~ THEN BEGIN 32 // from: 29.2
  SAY #34487 /* ~Я едва сам это понимаю.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 33 // from: 27.0
  SAY #34493 /* ~<CHARNAME>, это — Али... я имею в виду Алит, леди Алит Элендара — владелеца «Эльфийской песни». Она та девушка, о которой я рассказывал.~ */
  IF ~~ THEN REPLY #34494 /* ~Любой друг Гаррика — мой друг. Приятно познакомиться.~ */ EXTERN ~BDALYTH~ 3
  IF ~~ THEN REPLY #34495 /* ~Эта та девушка, которую ты любишь, Гаррик?~ */ EXTERN ~BDALYTH~ 6
  IF ~~ THEN REPLY #34496 /* ~Я не вижу девушки. Это — женщина.~ */ EXTERN ~BDALYTH~ 7
END

IF ~~ THEN BEGIN 34 // from:
  SAY #34498 /* ~Не откажусь от вина.~ */
  IF ~~ THEN EXTERN ~BDALYTH~ 5
END

IF ~~ THEN BEGIN 35 // from:
  SAY #34505 /* ~Видишь, как она меня дразнит, <CHARNAME>? Разве удивительно, что я беспомощен ей противостоять? Принеси нам вина, моя дорогая. Хорошая девушка.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Garrick_Play","BD0109",5)
SetCutSceneLite(TRUE)
Wait(3)
ActionOverride(LastTalkedToBy,FaceObject("BDGARRIC"))
SmallWait(2)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF ~  Global("BD_Garrick_Play","BD0109",5)
~ THEN BEGIN 36 // from:
  SAY #34507 /* ~Но ты здесь не для простой болтовни? Что я могу сделать для тебя?~ */
  IF ~~ THEN REPLY #34510 /* ~Я вскоре покидаю Врата Балдура и отправляюсь на север. Присоединяйся ко мне.~ */ GOTO 38
  IF ~~ THEN REPLY #34509 /* ~Отговори меня от очень глупокого поступка, который я собираюсь совершить. Я покидаю Врата Балдура через несколько часов и отправляюсь на север.~ */ GOTO 38
  IF ~~ THEN REPLY #34511 /* ~На самом деле, именно поэтому. И теперь после этого я прощаюсь с тобой.~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.2
  SAY #34512 /* ~Неужели...? Ну, похоже, у тебя есть дела. Прощай, <CHARNAME>. До новых встреч...~ */
  IF ~~ THEN DO ~SetGlobal("BD_Garrick_Play","BD0109",6)
~ EXIT
END

IF ~~ THEN BEGIN 38 // from: 11.0 13.4 21.2 36.0 36.1
  SAY #34515 /* ~Ох... Ты выбрал<PRO_HIMHER> самое неудачное время для такого путешествия, <PRO_BROTHERSISTER>. Наверняка, тебе доводилось слышать о так называемом Освободительном походе Каэлар Аргент.~ */
  IF ~~ THEN REPLY #34516 /* ~Мы еще не встречались, но я слишком хорошо знаю Каэлар. Ее агенты пытались убить меня.~ */ GOTO 39
  IF ~~ THEN REPLY #34517 /* ~Доводилось и не только слышать. Убийцы с клеймом Каэлар пытались зарезать меня... причём прямо во Дворце Герцогов.~ */ GOTO 39
  IF ~~ THEN REPLY #34518 /* ~На самом деле, собираюсь... и намереваюсь дойти до конца. Поможешь мне?~ */ GOTO 42
END

IF ~~ THEN BEGIN 39 // from: 38.0 38.1
  SAY #34519 /* ~Она пыталась убить героя Врат Балдура? Смелый шаг, но рискованный. Неудача, несомненно, вовлекает тебя в конфликт...~ */
  IF ~~ THEN REPLY #34520 /* ~Похоже она решила, что тот, кто не рискует, не пьет эля.~ */ GOTO 40
  IF ~~ THEN REPLY #34521 /* ~Так и есть. Остается всего один вопрос, присоединишься ли ты ко мне в этой авантюре.~ */ GOTO 42
  IF ~~ THEN REPLY #34522 /* ~Успех, естественно, не вовлек бы меня в это. Какими бы ни были ее причины, она должна заплатить за свои действия.~ */ GOTO 41
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #34523 /* ~Возможно, ты спросишь у нее. Но боюсь, что тебе придется сделать это без меня. Я почти сломал стену равнодушия Алит. Я не могу уйти сейчас. Но желаю тебе всего наилучшего, <CHARNAME>. Да прибудет с тобой удача на севере.~ */
  IF ~~ THEN DO ~AddJournalEntry(61620,INFO)
SetGlobal("BD_Garrick_Play","BD0109",6)
SetGlobal("BD_ALYTH_REWARD","BD0109",1)
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 39.2
  SAY #34530 /* ~Уверен, что заплатит. Но боюсь, что тебе придется заставить ее заплатить без меня. Я почти сломал стену равнодушия Алит. Я не могу уйти сейчас. Но желаю тебе всего наилучшего, <CHARNAME>. Да прибудет с тобой удача на севере.~ */
  IF ~~ THEN DO ~AddJournalEntry(61620,INFO)
SetGlobal("BD_Garrick_Play","BD0109",6)
SetGlobal("BD_ALYTH_REWARD","BD0109",1)
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 38.2 39.1
  SAY #34531 /* ~Извини, <CHARNAME>. Спроси ты об этом две недели назад, то всё сложилось бы по-другому.~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #34532 /* ~Я не могу сейчас покинуть «Эльфийскую песню». Я почти сломал стену равнодушия Алит. Но желаю тебе всего наилучшего. Да прибудет с тобой удача на севере.~ */
  IF ~~ THEN DO ~AddJournalEntry(61620,INFO)
SetGlobal("BD_Garrick_Play","BD0109",6)
SetGlobal("BD_ALYTH_REWARD","BD0109",1)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 44 // from:
  SAY #38697 /* ~Она по-прежнему сопротивляется моим чарам, <CHARNAME>. Но в конце концов я ее добьюсь.~ */
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #38698 /* ~Восхищаюсь твоим упорством.~ */ EXTERN ~BDSAFANJ~ 9
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #38698 /* ~Восхищаюсь твоим упорством.~ */ GOTO 46
  IF ~~ THEN REPLY #38699 /* ~Расскажи-ка мне историю, Гаррик. Историю о Сияющей Леди Каэлар Аргент.~ */ GOTO 47
  IF ~~ THEN REPLY #38700 /* ~Какой же тип мужчин предпочитает поношенных женщин?~ */ GOTO 53
END

IF ~~ THEN BEGIN 45 // from:
  SAY #52762 /* ~При всём уважении, миледи, я хорошо знаю, что женщинам нравится. Артисты часто сталкиваются с отказом. Нам требуется больше, чем просто «нет», чтобы обескуражить нас.~ */
  IF ~~ THEN EXTERN ~BDSAFANJ~ 10
END

IF ~~ THEN BEGIN 46 // from: 44.1
  SAY #38701 /* ~Исполнители часто сталкиваются с неприятием, но великих это не остановит.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from: 44.2
  SAY #38702 /* ~Она притча во языцех. Тысячи беженцев во Вратах бежали с севера от освободительного похода Каэлар.~ */
  IF ~~ THEN REPLY #38703 /* ~Насколько я слышал<PRO_HIMHER>, Каэлар — настоящая легенда, героиня тысяч еще не рассказанных историй. А истории — это твое дело, Гаррик. Наверняка ты знаешь еще что-нибудь?~ */ GOTO 48
  IF ~~ THEN REPLY #38704 /* ~И это всё, что ты знаешь?~ */ GOTO 52
  IF ~~ THEN REPLY #38705 /* ~Любой дурак уже в курсе этого. Ты знаешь ещё что-нибудь важное?~ */ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0 47.2 52.0
  SAY #38706 /* ~Сплетни. Так, слушки да шепотки, ничего более. Кто-то говорит, что она аасимар. Другие, что она ребенок бога. Есть даже те, кто верит, что она родная сестра Саревока.~ */
  IF ~~ THEN GOTO 49
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 15
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #38707 /* ~Как бы то ни было, неоспоримым остается ее искусство вселять чувство великой верности в своих последователей. Многих из тех, кто сейчас ищет убежище, выгнали из домов их родные, братья и сестры.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #38708 /* ~Она пытается собрать огромную армию, но для чего — я могу лишь догадываться. Учитывая прогресс, достигнутый ее войсками за последние недели, не хотел бы я встать между ней и ее целью, какой бы она ни была.~ */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #38709 /* ~Вот, что я знаю о Каэлар Аргент. Если ты хочешь бросить ей вызов... Ну, ты победил<PRO_HIMHER> Саревока Анчева. Полагаю, ты знаешь, что делаешь. Если у меня будет выбор, я не бы не хотел с ней сталкиваться. Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from: 47.1
  SAY #38710 /* ~Не всё. Есть еще... как бы это лучше сказать?..~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 53 // from: 44.3
  SAY #38711 /* ~Тот, кого поглотила любовь.~ */
  IF ~~ THEN REPLY #38712 /* ~Не думаю, что это любовь.~ */ GOTO 54
  IF ~~ THEN REPLY #38713 /* ~Как скажешь...~ */ GOTO 55
  IF ~~ THEN REPLY #38714 /* ~Что-то определенно тебя поглощает, это без сомнения.~ */ GOTO 55
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #38715 /* ~В таком случае, тебе не знакома любовь. Мне жаль тебя.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 10
END

IF ~~ THEN BEGIN 55 // from: 53.1 53.2
  SAY #38716 /* ~Ты сомневаешься в моей преданности? Ты ничего не знаешь. Ты никогда не чувствовал<PRO_HIMHER> любовь, так как я, ты не сможешь понять той неистовой бури эмоций, которая заставляет меня действовать.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #38717 /* ~Разговор окончен. Мне остается лишь попрощаться с тобой.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 10
END
