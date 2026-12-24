// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDITHTYL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDITHTYL~

IF ~  Global("bd_ithtyl_teleport","GLOBAL",2)
AreaCheck("BD0108")
~ THEN BEGIN 0 // from:
  SAY #44674 /* ~Что здесь происходит? Что за шум?~ */
  IF ~~ THEN REPLY #44675 /* ~Недоразумение. Уже всё позади.~ */ DO ~SetGlobal("bd_ithtyl_teleport","GLOBAL",3)
~ GOTO 1
  IF ~~ THEN REPLY #44676 /* ~Ничего, о чём стоить тебе волноваться.~ */ DO ~SetGlobal("bd_ithtyl_teleport","GLOBAL",3)
~ GOTO 1
  IF ~~ THEN REPLY #44677 /* ~Я не собираюсь тебе отвечать.~ */ DO ~SetGlobal("bd_ithtyl_teleport","GLOBAL",3)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #44678 /* ~Этот мужчина МЁРТВЫЙ? Ты кого-то убил?~ */
  IF ~~ THEN REPLY #44679 /* ~Это был несчастный случай, но я беру на себя ответственность.~ */ GOTO 2
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #44680 /* ~Он напал на меня. Мне оставалось только защищатся.~ */ GOTO 3
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #44680 /* ~Он напал на меня. Мне оставалось только защищатся.~ */ GOTO 2
  IF ~~ THEN REPLY #44681 /* ~Стоит подумать дважды, прежде чем разговаривать со мной в таком тоне.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2 1.3
  SAY #44682 /* ~Тебе повезло, что ты герой Врат Балдура и тебя прикрывает Пламенный Кулак. В обычной ситуации, мы никогда не допускаем насилия.~ */
  IF ~~ THEN DO ~ReputationInc(-1)
~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #49469 /* ~Ах, ну, это совсем другое дело. Я рад, что ты не пострадал.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.0
  SAY #49470 /* ~Конечно, я должен сообщить об этом Пламенному Кулаку, но, поскольку ты пришёл с ними, я сомневаюсь, что они что-нибудь предпримут. Можешь идти.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  AreaCheck("BD0107")
CombatCounter(0)
~ THEN BEGIN 5 // from:
  SAY #49471 /* ~Боюсь, что у меня нет времени на разговоры. Если хочешь выпить, спроси одного из трактирщиков внизу.~ */
  IF ~~ THEN EXIT
END
