// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDLON.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDLON~

IF ~  Global("BD_LON_PICKPOCKET","BD0111",1)
~ THEN BEGIN 0 // from:
  SAY #60942 /* ~Почему ты один не мог это сделать? Я не хотел - ты втянул меня в это!~ */
  IF ~~ THEN DO ~ForceSpellRES("BDLON",Myself)
~ EXIT
END

IF ~  Global("BD_WEREWOLF_THIEF","BD0111",0)
~ THEN BEGIN 1 // from:
  SAY #59974 /* ~Ты сошла с ума, женщина! Я ничего не крал.~ */
  IF ~~ THEN REPLY #59975 /* ~В чём проблема? Возможно, я могу помочь.~ */ EXTERN ~BDBERTA~ 1
  IF ~~ THEN REPLY #59976 /* ~Вы мешаете окружающим. О чем вы?~ */ EXTERN ~BDBERTA~ 1
  IF ~~ THEN REPLY #59977 /* ~Замолчите, вы оба. Ваши мелкие склоки режут мне уши.~ */ EXTERN ~BDBERTA~ 6
END

IF ~~ THEN BEGIN 2 // from:
  SAY #59991 /* ~У неё их нет, потому что я не брал его! Я и так потерял свой дом и всё, что у меня было. Теперь мне быть обвиненным в воровстве ко всему прочему? Я этого не потерплю!~ */
  IF ~~ THEN REPLY #59992 /* ~У неё, должно быть, есть причина подозревать тебя.~ */ EXTERN ~BDBERTA~ 4
  IF ~~ THEN REPLY #59993 /* ~Ты жрица, Берта?~ */ EXTERN ~BDBERTA~ 2
  IF ~~ THEN REPLY #59994 /* ~Как выглядел этот священный символ?~ */ EXTERN ~BDBERTA~ 3
  IF ~~ THEN REPLY #62627 /* ~Стой на этом, сиди или виси на лодыжках - мне всё равно. Я и так потратил достаточно времени на эту ерунду. Прощай.~ */ EXTERN ~BDBERTA~ 6
END

IF ~~ THEN BEGIN 3 // from:
  SAY #59998 /* ~Нет! Ты не понимаешь. Мне нужны были деньги!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("BD_WEREWOLF_THIEF","BD0111",1)
SetGlobal("BD_THIEF_ACCUSED","BD0111",1)
ActionOverride("Rasaad",MoveToPoint([918.566]))
Wait(1)
ActionOverride("Rasaad",Face(SE))
SmallWait(5)
EndCutSceneMode()
ActionOverride("Rasaad",StartDialogNoSet([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #60007 /* ~Я заметил разрез на сумке Берты. Я проверял, было ли что-то взято.~ */
  IF ~  CheckStatGT(Player1,13,INT)
~ THEN REPLY #60008 /* ~Как бы ты это определил, если не знал, что содержалось в её сумке раньше?~ */ EXTERN ~BDRASAAD~ 16
  IF ~~ THEN REPLY #60009 /* ~Тогда это всё объясняет.~ */ GOTO 7
  IF ~~ THEN REPLY #62628 /* ~Это легко проверить. Давайте его обыщем и посмотрим, есть у него амулет или нет.~ */ GOTO 8
  IF ~~ THEN REPLY #60010 /* ~Неубедительная история, Лон. Расскажи другую.~ */ EXTERN ~BDRASAAD~ 16
END

IF ~~ THEN BEGIN 5 // from: 8.0 9.2
  SAY #60013 /* ~Вы не понимаете! Раньше я жил на ферме, возле леса. Жизнь была простой и легкой - мне было ничего не нужно. Я мог... я мог охотиться. Теперь я здесь, в городе, без ничего... Мне были нужны деньги!~ */
  IF ~~ THEN REPLY #60014 /* ~Все здесь потеряли свои дома. Ты не имел права воровать у других, чтобы улучшить свою жизнь.~ */ GOTO 6
  IF ~~ THEN REPLY #60015 /* ~И ты решил помочь себе тем, что ты сможешь найти?~ */ GOTO 6
  IF ~~ THEN REPLY #60016 /* ~Ты обычный вор, и ничего больше. Вызывай власти, монах.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2
  SAY #60017 /* ~Я сделаю то, что должен сделать для выживания. Не стойте на моём пути!~ */
  IF ~~ THEN DO ~SetGlobal("BD_WEREWOLF_THIEF","BD0111",2)
ForceSpellRES("BDLON",Myself)
~ EXIT
  IF ~  Global("BD_LON_DISCOVERED","BD0111",1)
~ THEN DO ~SetGlobal("BD_WEREWOLF_THIEF","BD0111",2)
ForceSpellRES("BDLON",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #60018 /* ~Спасибо! Я рад, что мне кто-то верит.~ */
  IF ~~ THEN EXTERN ~BDBERTA~ 9
END

IF ~~ THEN BEGIN 8 // from: 4.2
  SAY #60023 /* ~Нет! В этом... нет необходимости.~ */
  IF ~~ THEN GOTO 5
END

IF ~  GlobalGT("BD_WEREWOLF_THIEF","BD0111",2)
~ THEN BEGIN 9 // from:
  SAY #60033 /* ~Спасибо ещё раз за твою помощь. Я очень её ценю.~ */
  IF ~~ THEN REPLY #60216 /* ~Пожалуйста. ~ */ GOTO 10
  IF ~~ THEN REPLY #60217 /* ~Это был самый быстрый способ, чтобы заставить вас перестать мне надоедать.~ */ GOTO 10
  IF ~  PartyHasItem("bdamul11")
~ THEN REPLY #60218 /* ~Лон, я увидел у тебя этот амулет. Ты ведь украл его к Берты?~ */ DO ~SetGlobal("BD_LON_DISCOVERED","BD0111",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1
  SAY #60219 /* ~ Удачи в ваших путешествиях. ~ */
  IF ~~ THEN EXIT
END
