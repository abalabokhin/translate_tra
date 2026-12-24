// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTSOLAK.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTSOLAK~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #43025 /* ~Ах, охотники. На этот раз вас больше.~ */
  IF ~~ THEN DO ~SetGlobal("bd_123_status","global",2)
EndCutSceneMode()
~ EXTERN ~BDISABEL~ 37
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43027 /* ~И вот <PRO_HESHE> желает убить меня, даже не зная моего имени?~ */
  IF ~~ THEN REPLY #43028 /* ~Ты вампир. Это всё, что мне нужно знать. Ты должен умереть.~ */ GOTO 2
  IF ~~ THEN REPLY #43029 /* ~Разумеется, давай представимся перед тем, как начнется битва.~ */ GOTO 3
  IF ~~ THEN REPLY #43030 /* ~Твое имя ничего не значит для меня... единственное, что меня волнует, так это награда, которую я получу, когда уничтожу тебя.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2
  SAY #43031 /* ~Жестокая философия. Я не причинил ни тебе, ни этим фанатикам никакого вреда, <PRO_RACE>, тем не менее, они хотят уничтожить меня. Ты считаешь это справедливо?~ [BD43031] */
  IF ~~ THEN EXTERN ~BDISABEL~ 38
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #43032 /* ~Меня зовут Цолак, хотя это и не имеет большого значения. Важно то, что я не причинил никакого вреда этим фанатикам, которые жаждут меня уничтожить. Ты считаешь это справедливо?~ [BD43032] */
  IF ~~ THEN EXTERN ~BDISABEL~ 38
END

IF ~~ THEN BEGIN 4 // from: 6.4 7.1 8.0 11.1 11.2 12.0
  SAY #43041 /* ~Я высосу вас досуха и использую ваши тела как дрова!~ */
  IF ~~ THEN DO ~SetGlobal("bd_123_summon_wolves","bd7000",1)
ChangeSpecifics("bdikros",ALLIES_NEUTRAL)
ChangeEnemyAlly("bdikros",GOODBUTBLUE)
ChangeSpecifics("bdisabel",ALLIES_NEUTRAL)
ChangeEnemyAlly("bdisabel",GOODBUTBLUE)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #43050 /* ~Меня зовут Цолак, я ничего не сделал этим охотникам. Я выполняю крайне важное задание, которое не потерпит задержки.~ */
  IF ~~ THEN REPLY #43051 /* ~Что за задание?~ */ GOTO 6
  IF ~~ THEN REPLY #57246 /* ~Критически важная миссия, говоришь? Ну ладно, я подыграю тебе. Расскажи мне об этой «критически важной миссии».~ */ GOTO 6
  IF ~  !Kit(Player1,Blackguard)
~ THEN REPLY #43052 /* ~Возможно, ты не причинял вред Изабелле и Икросу, но ты же не думаешь, что я поверю, что ты никого не убивал ради пропитания.~ */ GOTO 7
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #43052 /* ~Возможно, ты не причинял вред Изабелле и Икросу, но ты же не думаешь, что я поверю, что ты никого не убивал ради пропитания.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #43053 /* ~Мне запрещено раскрывать детали, но я довольно долго в пути. Мне нужно добраться до Амна.~ */
  IF ~  !Kit(Player1,Blackguard)
~ THEN REPLY #43054 /* ~Даже если ты не причинял вреда этим охотникам, ты, должно быть, многих убил ради пропитания.~ */ GOTO 7
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #43054 /* ~Даже если ты не причинял вреда этим охотникам, ты, должно быть, многих убил ради пропитания.~ */ GOTO 10
  IF ~  !Kit(Player1,Blackguard)
~ THEN REPLY #57247 /* ~Ты не предоставил мне никакой информации, и всерьез полагаешь, что я поверю тебе, вампиру, на слово?~ */ GOTO 7
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #57247 /* ~Ты не предоставил мне никакой информации, и всерьез полагаешь, что я поверю тебе, вампиру, на слово?~ */ GOTO 10
  IF ~~ THEN REPLY #57248 /* ~Этому не бывать. Твой путь закончится здесь.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 5.2 6.0 6.2
  SAY #43055 /* ~Я тот, кто есть, но даже существо вроде меня может быть полезно в этом мире. Позволь мне пройти, и мой господин щедро вознаградит тебя.~ [BD43055] */
  IF ~~ THEN REPLY #43056 /* ~Кто твой господин?~ */ GOTO 8
  IF ~~ THEN REPLY #43057 /* ~Я не могу позволить тебе продолжать убивать народ.~ */ GOTO 4
  IF ~~ THEN REPLY #43058 /* ~Хорошо, но награда должна того стоить.~ */ DO ~SetGlobal("bd_123_sided_with_tsolak","global",1)
~ EXTERN ~BDISABEL~ 40
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #43059 /* ~Опять же, я не могу сказать, но, уверяю тебя, он очень богат.~ [BD43059] */
  IF ~~ THEN REPLY #43060 /* ~Прости, но я не могу тебя отпустить. Не хочу, чтобы твои убийства были на моей совести.~ */ GOTO 4
  IF ~~ THEN REPLY #43061 /* ~Настолько, что окупит твою жизнь? Ему придется.~ */ DO ~SetGlobal("bd_123_sided_with_tsolak","global",1)
~ EXTERN ~BDISABEL~ 40
END

IF ~~ THEN BEGIN 9 // from:
  SAY #43062 /* ~Ты спрашиваешь так, как будто это что-то изменит. Я вижу тебя насквозь. Твоя святость сияет так ярко, что почти ослепляет. Мои слова не остановят твою руку, занесенную над моей головой... поэтому я опережу тебя. Умри!~ */
  IF ~~ THEN DO ~SetGlobal("bd_123_summon_wolves","bd7000",1)
ChangeSpecifics("bdikros",ALLIES_NEUTRAL)
ChangeEnemyAlly("bdikros",GOODBUTBLUE)
ChangeSpecifics("bdisabel",ALLIES_NEUTRAL)
ChangeEnemyAlly("bdisabel",GOODBUTBLUE)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.3 6.1 6.3
  SAY #43063 /* ~Мы оба служим высшей... и темной... цели, <PRO_RACE>. Мы не должны быть врагами.~ */
  IF ~~ THEN REPLY #43064 /* ~Я служу своей собственной цели, вампир. Выше не бывает.~ */ GOTO 11
  IF ~~ THEN REPLY #43065 /* ~У существ, вроде нас, нет друзей.~ */ GOTO 11
  IF ~~ THEN REPLY #43066 /* ~Не указывай, что мне следует делать, а чего не следует, кровопийца.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2
  SAY #43067 /* ~Я имею в виду только то, что мы оба обладаем силой, данной темной стороной. Вместе мы могли бы уничтожить этих самоуверенных охотников.~ */
  IF ~~ THEN REPLY #43068 /* ~Да. В этом смысле мы похожи.~ */ EXTERN ~BDISABEL~ 40
  IF ~~ THEN REPLY #57249 /* ~Вполне очевидно, что у тебя конфликт с твоими преследователями. Но не со мной. ~ */ GOTO 4
  IF ~~ THEN REPLY #43069 /* ~Мне нужно кое-что от них и ничего от тебя.~ */ GOTO 4
END

IF ~~ THEN BEGIN 12 // from:
  SAY #57250 /* ~Видимо мне не достучаться до твоего разума, значит у меня нет другого выбора, кроме как прибегнуть к кровопролитию.~ */
  IF ~~ THEN GOTO 4
END

IF ~  Global("bd_123_tsolak_thanks","locals",1)
~ THEN BEGIN 13 // from:
  SAY #43070 /* ~Благодарю тебя, <PRO_RACE>. Жди моего посланника!~ [BD43070] */
  IF ~~ THEN DO ~SetGlobal("bd_123_tsolak_thanks","locals",2)
SetGlobalTimer("bd_123_messenger_timer","global",ONE_DAY)
AddJournalEntry(61710,QUEST)
EscapeArea()
~ EXIT
END
