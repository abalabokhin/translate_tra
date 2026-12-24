// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDROBEL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDROBEL~

IF ~  Global("BD_DRY_CRIER","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #57597 /* ~Добро пожаловать в «Три старых бочонка»! Войдите в эту дверь и наслаждайтесь одним из лучших трактиров во Вратах Балдура!~ */
  IF ~~ THEN REPLY #57598 /* ~Вижу, твой бизнес идёт в гору.~ */ GOTO 1
  IF ~~ THEN REPLY #57599 /* ~Ты стоишь снаружи и орёшь весь день?~ */ GOTO 1
  IF ~~ THEN REPLY #57600 /* ~Спасибо.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #57601 /* ~О, да. Улицы полны беженцев, которые ищут жилье. Здание Железного Трона предлагает временное убежище тем, кто не может позволить себе комнату. Я здесь для того, чтобы те, кто могут заплатить, знали, что «Три старых бочонка» предлагает отличное качество по разумной цене!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #57602 /* ~Этот «Освободительный поход» может и плох для Побережья Меча, но для нас это сущее благословение. Однако работа становится слегка утомительной. Могу ли я попросить вас об одном одолжении?~ */
  IF ~~ THEN REPLY #57603 /* ~В чём дело?~ */ GOTO 3
  IF ~~ THEN REPLY #57604 /* ~Можешь, но я ничего не обещаю.~ */ GOTO 3
  IF ~~ THEN REPLY #57605 /* ~Нет.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #57606 /* ~Я кричу здесь часами - мой голос уже охрип. Если вы идете внутрь, не могли бы вы попросить Катиру прислать мне глоток вина?~ */
  IF ~~ THEN REPLY #57607 /* ~Конечно.~ */ GOTO 5
  IF ~~ THEN REPLY #57608 /* ~И что мне с этого будет?~ */ GOTO 4
  IF ~~ THEN REPLY #57609 /* ~Мне не интересно.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #57610 /* ~Моя благодарность. Неужели вы правда хотите платы за такую мелочь?~ */
  IF ~~ THEN REPLY #57611 /* ~Конечно, нет. Я поговорю с этой Катирой сейчас.~ */ GOTO 5
  IF ~~ THEN REPLY #57612 /* ~У меня есть привычка надеяться на лучшее, но готовиться к худшему. Я поговорю с этой служанкой для тебя.~ */ GOTO 5
  IF ~~ THEN REPLY #57613 /* ~А ты ищешь того, кто поможет тебе даром?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0 4.1
  SAY #57614 /* ~Спасибо! Думаю, она где-то внутри, обычно на первом этаже. А сейчас я должен вернуться к работе.~ */
  IF ~~ THEN DO ~AddJournalEntry(61682,QUEST)
SetGlobal("BD_DRY_CRIER","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.2 3.2 4.2
  SAY #57615 /* ~Понимаю. Тогда я не буду вас беспокоить.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2
  SAY #57616 /* ~Наслаждайтесь вашим пребыванием во Вратах Балдура!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_DRY_CRIER","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #57632 /* ~Вот дьявол, горло совсем пересохло! Что там с напитком?~ */
  IF ~  Global("BD_GOTDRINK_QUICKLY","GLOBAL",1)
~ THEN REPLY #57633 /* ~Катира сейчас пришлёт его.~ */ DO ~SetGlobal("BD_DRY_CRIER","GLOBAL",2)
~ GOTO 10
  IF ~  Global("BD_GOTDRINK_SLOWLY","GLOBAL",1)
~ THEN REPLY #57634 /* ~Катира скоро пришлёт его, но это может занять какое-то время. Она очень занята.~ */ DO ~SetGlobal("BD_DRY_CRIER","GLOBAL",2)
~ GOTO 11
  IF ~~ THEN REPLY #57635 /* ~Пока ничего.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #57636 /* ~Дайте мне знать, когда вы поговорите с Катирой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0
  SAY #57637 /* ~Спасибо за помощь, я ценю это. Вот, возьми несколько монет за беспокойство.~ */
  IF ~~ THEN DO ~AddexperienceParty(300)
GiveGoldForce(30)
~ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 8.1
  SAY #57638 /* ~Хм. Возможно, я делаю свою работу слишком усердно. Спасибо за помощь, я это ценю.~ */
  IF ~~ THEN DO ~AddexperienceParty(300)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 10.0 11.0
  SAY #57639 /* ~Теперь я должен вернуться к работе. Пусть <DAYNIGHTALL> несёт удачу!~ */
  IF ~~ THEN DO ~AddJournalEntry(61685,QUEST_DONE)
~ EXIT
END

IF ~  Global("BD_DRY_CRIER","GLOBAL",2)
~ THEN BEGIN 13 // from:
  SAY #57642 /* ~Толпа прибывает! Ещё раз спасибо за то, что достали мне этот напиток.~ */
  IF ~~ THEN EXIT
END
