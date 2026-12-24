// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHEROD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHEROD~

IF ~  !Global("BD_PET_SAVED","MYAREA",0)
OR(2)
GlobalLT("BD_PET_MAIN","MYAREA",2)
Global("BD_PET_MAIN","MYAREA",70)
~ THEN BEGIN 0 // from:
  SAY #56791 /* ~Ты, стало быть, тот самый герой, который спас наших жителей. Я уже слышал эту историю от тех, кого ты освободил из каменного заточения. Мы просто несказанно благодарны тебе за содеянное.~ */
  IF ~  !Global("BD_PET_MAIN","MYAREA",70)
~ THEN REPLY #56792 /* ~Можешь не благодарить. Есть идеи о том как они были обращены в камень?~ */ DO ~SetGlobal("BD_PET_MAIN","MYAREA",100)
~ GOTO 1
  IF ~~ THEN REPLY #56793 /* ~Ты можешь поблагодарить меня и получше. Валяй, я жду.~ */ DO ~SetGlobal("BD_PET_MAIN","MYAREA",100)
~ GOTO 10
  IF ~~ THEN REPLY #56794 /* ~Я сделал то, что считал нужным, не более.~ */ DO ~SetGlobal("BD_PET_MAIN","MYAREA",100)
~ GOTO 10
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #56795 /* ~У нас новенькая в лагере, эльфийка по имени Телерия, похоже что она заманивала людей в лес, под предлогом показать своё искусство, и там обращала их в камень. Какие цели она преследовала я не знаю. Она сбежала в лес, когда увидела возвращение беженцев. Больше мы её не видели.~ */
  IF ~~ THEN GOTO 10
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #43235 /* ~Боюсь, мне нечего предложить. Я многое оставил, когда бежал из освободительного похода.~ */
  IF ~~ THEN REPLY #43236 /* ~Хочу посмотреть, что у тебя есть на продажу.~ */ GOTO 3
  IF ~  Global("BD_PET_MAIN","MYAREA",0)
~ THEN REPLY #43237 /* ~Расскажешь о том, что происходит в этом районе?~ */ GOTO 4
  IF ~  Global("BD_PET_MAIN","MYAREA",0)
~ THEN REPLY #43238 /* ~Твои проблемы не интересуют меня.~ */ GOTO 6
  IF ~  Dead("bdteleri")
!Global("BD_PET_SAVED","MYAREA",0)
GlobalGT("BD_PET_MAIN","MYAREA",2)
Global("BD_PET_CLOSED","MYAREA",0)
~ THEN REPLY #43239 /* ~Я снова здесь, Херод. Телерия мертва. Она превращала в камень беженцев ради искусства, но я сделал<PRO_HIMHER> всё возможное, чтобы оживить потерпевших.~ */ DO ~SetGlobal("BD_PET_CLOSED","MYAREA",1)
~ GOTO 9
  IF ~  Dead("bdteleri")
Global("BD_PET_SAVED","MYAREA",0)
GlobalGT("BD_PET_MAIN","MYAREA",2)
Global("BD_PET_CLOSED","MYAREA",0)
~ THEN REPLY #56622 /* ~Я вернулся, Ирод. Телерия мертва. Она превращала беженцев в камень - их статуи всё ещё стоят на северо-западе.~ */ DO ~SetGlobal("BD_PET_CLOSED","MYAREA",1)
~ GOTO 9
  IF ~~ THEN REPLY #66635 /* ~Тогда я покину тебя.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #65743 /* ~Пожалуйста.~ */
  IF ~~ THEN DO ~StartStore("BDHEROD",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #43248 /* ~Мы пережили множество неприятностей. Мы, беженцы, объединились, чтобы выжить, но некоторые из нас исчезли. На данный момент пятеро пропали без вести, оставив всё свое имущество. Вот настоящая загадка.~ */
  IF ~~ THEN REPLY #43249 /* ~У вас есть какие-нибудь предположения, что произошло?~ */ GOTO 5
  IF ~~ THEN REPLY #43250 /* ~Значит, их имущество осталось нетронуто? Интересно. Расскажи мне больше.~ */ GOTO 5
  IF ~~ THEN REPLY #43251 /* ~Они, наверное, забрели в лес и были съедены дикими зверями.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 6.0 6.1 7.0 7.1 7.2
  SAY #43252 /* ~Я действительно ничего не знаю. Но... видишь ту высокую эльфийку? Ее зовут Телерия. Она появилась перед тем, как начались исчезновения. Никто ничего не знает о ней.~ */
  IF ~~ THEN REPLY #43253 /* ~Если увижу пропавших без вести, дам тебе знать.~ */ DO ~AddJournalEntry(61721,QUEST)
SetGlobal("BD_PET_MAIN","MYAREA",1)
~ GOTO 8
  IF ~~ THEN REPLY #43262 /* ~Новоприбывшая — это первая подозреваемая. Что ж, есть с чего начать. Я поговорю с ней.~ */ DO ~AddJournalEntry(61721,QUEST)
SetGlobal("BD_PET_MAIN","MYAREA",1)
~ GOTO 8
  IF ~~ THEN REPLY #43256 /* ~Похоже на совпадение. Женщина, вероятно, совершенно не при чём, и я не собираюсь ее беспокоить. Прощай.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #43266 /* ~Извини, странн<PRO_MANWOMAN>. Боюсь, неприятности — это всё, что у нас есть. Люди стали пропадать, и никто не знает, что с этим делать. На данный момент пятеро пропали без вести, оставив всё свое имущество.~ */
  IF ~~ THEN REPLY #65744 /* ~Есть ли у тебя какие-то догадки о том, что случилось?~ */ GOTO 5
  IF ~~ THEN REPLY #65745 /* ~Значит, их имущество осталось валяться? Интересно. Расскажи мне подробнее.~ */ GOTO 5
  IF ~~ THEN REPLY #65746 /* ~Наверное, они забрели в лес и были съедены дикими зверями.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 4.2 6.2
  SAY #43270 /* ~Боги, надеюсь, что нет!~ */
  IF ~~ THEN REPLY #43271 /* ~У тебя есть какие-нибудь предположения о том, что могло произойти?~ */ GOTO 5
  IF ~~ THEN REPLY #43272 /* ~Ты считаешь, что кто-то забрал их, да? Но кто? И зачем?~ */ GOTO 5
  IF ~~ THEN REPLY #43273 /* ~Не питай надежд. Можешь ли ты рассказать мне что-нибудь еще об исчезновениях?~ */ GOTO 5
  IF ~~ THEN REPLY #62115 /* ~Я желаю тебе удачи в поиске твоих друзей, но мне пора идти. Прощай.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 2.5 5.0 5.1 5.2 7.3
  SAY #43274 /* ~Удачи тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.3 2.4
  SAY #43275 /* ~Я слышал, что ты сделал<PRO_HIMHER>. Мы все благодарны тебе за то, что это дело разрешилось.~ */
  IF ~  !Global("BD_PET_SAVED","MYAREA",0)
~ THEN REPLY #43276 /* ~Всегда пожалуйста.~ */ GOTO 10
  IF ~  Global("BD_PET_SAVED","MYAREA",0)
~ THEN REPLY #43276 /* ~Всегда пожалуйста.~ */ GOTO 13
  IF ~  !Global("BD_PET_SAVED","MYAREA",0)
~ THEN REPLY #43277 /* ~Я просто был<PRO_HIMHER> в нужном месте в нужное время, ожидая достойную награду.~ */ GOTO 10
  IF ~  Global("BD_PET_SAVED","MYAREA",0)
~ THEN REPLY #43277 /* ~Я просто был<PRO_HIMHER> в нужном месте в нужное время, ожидая достойную награду.~ */ GOTO 13
  IF ~  !Global("BD_PET_SAVED","MYAREA",0)
~ THEN REPLY #43278 /* ~Кому-то нужно было решить эту проблему. Очевидно, вы не справились с этим.~ */ GOTO 10
  IF ~  Global("BD_PET_SAVED","MYAREA",0)
~ THEN REPLY #43278 /* ~Кому-то нужно было решить эту проблему. Очевидно, вы не справились с этим.~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 0.1 0.2 1.0 9.0 9.2 9.4
  SAY #43279 /* ~Я собрал деньги у беженцев, и мы хотим отдать их тебе в качестве награды.~ */
  IF ~~ THEN REPLY #43280 /* ~Очень щедро. Спасибо.~ */ GOTO 12
  IF ~~ THEN REPLY #43281 /* ~Прошу, оставьте их себе. Вам они нужнее, чем мне... мне довольно того, что я сумел<PRO_HIMHER> помочь.~ */ GOTO 11
  IF ~~ THEN REPLY #43282 /* ~Удобно. Избавил меня от нужды трясти каждого по отдельности.~ */ GOTO 12
  IF ~~ THEN REPLY #43283 /* ~Давай их сюда.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #43284 /* ~Такое великодушие... такая самоотверженность... если в мире было бы побольше таких, как ты. Здесь тебе будут всегда рады. Удачи в путешествиях.~ */
  IF ~~ THEN DO ~ReputationInc(1)
AddJournalEntry(62422,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.0 10.2 10.3
  SAY #43285 /* ~Вот держи. Еще раз спасибо за помощь и удачи в путешествиях.~ */
  IF ~~ THEN DO ~GiveGoldForce(200)
AddJournalEntry(62421,QUEST_DONE)
~ EXIT
  IF ~  Global("BD_PET_SAVED","MYAREA",2)
~ THEN DO ~GiveGoldForce(400)
AddJournalEntry(62421,QUEST_DONE)
~ EXIT
  IF ~  Global("BD_PET_SAVED","MYAREA",3)
~ THEN DO ~GiveGoldForce(600)
AddJournalEntry(62421,QUEST_DONE)
~ EXIT
  IF ~  Global("BD_PET_SAVED","MYAREA",4)
~ THEN DO ~GiveGoldForce(800)
AddJournalEntry(62421,QUEST_DONE)
~ EXIT
  IF ~  GlobalGT("BD_PET_SAVED","MYAREA",4)
~ THEN DO ~GiveGoldForce(1000)
AddJournalEntry(62421,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.1 9.3 9.5
  SAY #43286 /* ~Очень жаль, что мы не смогли спасти остальных, но по крайне мере больше никого не превратят в камень. Еще раз спасибо. Удачи в путешествиях.~ */
  IF ~~ THEN DO ~AddJournalEntry(62482,QUEST_DONE)
~ EXIT
END
