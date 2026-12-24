// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDQUAYLE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDQUAYLE~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66494 /* ~О, ради всех богов, ты хочешь оставить меня ЗДЕСЬ...?~ */
  IF ~~ THEN REPLY #66495 /* ~Да. Если ты мне понадобишься, я приду и заберу тебя.~ */ GOTO 1
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("quayle")
~ THEN REPLY #66496 /* ~Да, но я не хочу, чтобы ты оставался здесь. Возвращайся ко входу в склеп и жди меня там.~ */ GOTO 2
  IF ~~ THEN REPLY #66497 /* ~Ладно. Ты можешь остаться со мной.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #66498 /* ~О да, оставь меня в этом унылом склепе, почему бы тебе не бросить меня, так как у тебя есть светское милосердие. Так и быть, я не буду обузой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #66499 /* ~Это то, что ты хочешь, не так ли? И я полагаю, что то, чего хотел бы я, ни на что не повлияет? Нет, нет, так никогда не бывает.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #66500 /* ~Прекрасно. Я буду ждать твоего грядущего, неблагодатного возвращения у входа в этот склеп. Я прощаюсь с тобой... ТЫ забыл сказать мне «прощай», когда поспешил уйти, я бы добавил.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #66501 /* ~Ладно, <PRO_HESHE> говорит. Как будто он не был тем, кто начал его первым. Хорошо, я не буду возражать. Зачем мне? Зачем мне?~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 5 // from:
  SAY #66502 /* ~Кто это, если не <CHARNAME>? Как ты себя чувствуешь? Я тебя не видел с тех пор... ну, с тех пор, как ты бросил меня в этом мрачном месте.~ */
  IF ~~ THEN REPLY #66503 /* ~Оставлять тебя было ошибкой. Присоединяйся ко мне, пожалуйста.~ */ GOTO 7
  IF ~~ THEN REPLY #66504 /* ~Есть гораздо более мрачные места, в которых я мог бы оставить тебя, Квейл.~ */ GOTO 8
  IF ~~ THEN REPLY #66505 /* ~Это звучало правильно, но было недостаточно долго. Прощай, Квейл.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2 8.1 8.2
  SAY #66506 /* ~О, ты опять уходишь, да? Как удивительно. А когда тебе будет что-то нужно от меня, я думаю ты придешь снова... но куда снова? О да, сюда - к тому, кого ты отбросил.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0 8.0
  SAY #66507 /* ~Я пустое место, если я не милосердный человек, <CHARNAME>. Ты допустил ошибку и исправил ее. Я могу это уважать.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #66508 /* ~А сейчас угрозы? Полагаю, мне не стоит ожидать ничего лучшего. Зачем ты здесь, <CHARNAME>?~ */
  IF ~~ THEN REPLY #66509 /* ~Мне нужна твоя помощь, Квейл. Ты пойдешь со мной?~ */ GOTO 7
  IF ~~ THEN REPLY #66510 /* ~Я понятия не имею. Если мне придет что-то в голову, я вернусь.~ */ GOTO 6
  IF ~~ THEN REPLY #66511 /* ~Нет никаких причин, кроме как попрощаться с тобой.~ */ GOTO 6
END
