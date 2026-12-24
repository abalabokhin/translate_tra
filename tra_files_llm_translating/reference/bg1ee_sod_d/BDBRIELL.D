// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBRIELL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBRIELL~

IF ~  Global("finally_dead","LOCALS",2)
~ THEN BEGIN 0 // from:
  SAY #69532 /* ~Что... что произошло...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #69533 /* ~ТЫ! Ты обманул меня! Ты не герой.~ */
  IF ~~ THEN DO ~SetGlobal("finally_dead","LOCALS",3)
Enemy()
~ EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #43360 /* ~РАЗ, два, три, четыре, МАРШ, два, три, четыре...~ */
  IF ~~ THEN REPLY #43361 /* ~Держишь навыки на высоте, понимаю.~ */ GOTO 4
  IF ~~ THEN REPLY #43362 /* ~Докладывай, солдат!~ */ GOTO 3
  IF ~~ THEN REPLY #43363 /* ~Во имя Девяти Кругов Ада, что ты делаешь?~ */ GOTO 4
  IF ~  Global("BD_PET_MAIN","MYAREA",80)
~ THEN REPLY #43364 /* ~Можно тебя на пару слов, солдат? У меня есть для тебя задание.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #65186 /* ~Мост Прибрежного Пути на северо-востоке! Волки и гоблины замечены в западных лесах! Беженцы у сгоревшей гостиницы вверх по дороге!~ */
  IF ~  Global("BD_PET_MAIN","MYAREA",80)
~ THEN REPLY #65187 /* ~Отличный отчет. У меня есть для тебя задание.~ */ GOTO 7
  IF ~~ THEN REPLY #65188 /* ~Тогда продолжай.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.2
  SAY #43365 /* ~Чтобы не расслабляться, отнюдь! Битва начнется раньше, чем мы думаем. ХОП, два, три, четыре.~ */
  IF ~  Global("BD_PET_MAIN","MYAREA",80)
~ THEN REPLY #62120 /* ~Это именно та позиция, которая мне нужна. У меня есть для тебя миссия, если у тебя хватит ума взяться за неё.~ */ GOTO 7
  IF ~~ THEN REPLY #43366 /* ~Продолжай.~ */ GOTO 5
  IF ~~ THEN REPLY #62121 /* ~Думаю, если это доставляет тебе радость, продолжай свои занятия.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.1 4.1 4.2 6.1
  SAY #43372 /* ~Есть, сэр!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 7.1
  SAY #43376 /* ~Да, сэр!~ */
  IF ~~ THEN REPLY #43377 /* ~Эм... ладно, хорошо. У меня есть для тебя задание. В лесу неподалеку отсюда есть поляна. Белые цветы, растущие там, можно использовать для создания целебных мазей. Мне нужно, чтобы ты собрал несколько.~ */ GOTO 8
  IF ~~ THEN REPLY #62123 /* ~Мы здесь закончили.~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 2.3 3.0 4.0
  SAY #43378 /* ~Что я могу сделать для вас, сэр?~ */
  IF ~~ THEN REPLY #43379 /* ~В лесу на западе есть небольшая поляна. Белые цветы, растущие там, можно использовать в лечебных мазях. Мне нужно, чтобы ты собрал несколько.~ */ GOTO 8
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #43375 /* ~Я мэм, вообще-то.~ */ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 6.0 7.0
  SAY #43380 /* ~Мне приказано не покидать лагерь, сэр!~ */
  IF ~  CheckStatGT(Player1,12,INT)
~ THEN REPLY #43381 /* ~Лечебные мази необходимы, чтобы исцелять наших солдат. Ты хочешь, чтобы они умерли?~ */ GOTO 9
  IF ~  !CheckStatGT(Player1,12,INT)
~ THEN REPLY #43381 /* ~Лечебные мази необходимы, чтобы исцелять наших солдат. Ты хочешь, чтобы они умерли?~ */ GOTO 10
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #43382 /* ~Я, новый офицер из другого лагеря, приказываю тебе пойти за этими цветами.~ */ GOTO 9
  IF ~  !CheckStatGT(Player1,12,CHR)
~ THEN REPLY #43382 /* ~Я, новый офицер из другого лагеря, приказываю тебе пойти за этими цветами.~ */ GOTO 10
  IF ~  CheckStatGT(Player1,12,STR)
~ THEN REPLY #43383 /* ~Лес — опасное место, но вижу, что ты самый сильный и опытный солдат здесь. Это должен сделать ты.~ */ GOTO 9
  IF ~  !CheckStatGT(Player1,12,STR)
~ THEN REPLY #43383 /* ~Лес — опасное место, но вижу, что ты самый сильный и опытный солдат здесь. Это должен сделать ты.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.2 8.4
  SAY #43384 /* ~Сэр, да, сэр! Я вернусь так скоро, как только смогу!~ */
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 24
  IF ~  !GlobalGT("BD_MOVE_VESSAN","MYAREA",0)
!IsValidForPartyDialogue("corwin")
~ THEN DO ~AddJournalEntry(61725,QUEST)
SetGlobal("bd_move_brielle","MYAREA",1)
~ EXIT
  IF ~  GlobalGT("BD_MOVE_VESSAN","MYAREA",0)
!IsValidForPartyDialogue("corwin")
~ THEN DO ~AddJournalEntry(61726,QUEST)
SetGlobal("bd_move_brielle","MYAREA",1)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1 8.3 8.5
  SAY #43385 /* ~Извините, сэр, вам придется обсудить это с моим командиром.~ */
  IF ~~ THEN EXIT
END
