// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDELTON.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDELTON~

IF ~  Global("bd_delton_plot","bd4000",0)
GlobalLT("bd_plot","global",400)
IsValidForPartyDialogue("mkhiin")
Global("bd_delton_mkhiin","locals",0)
~ THEN BEGIN 0 // from:
  SAY #47683 /* ~Гоблин! Все, осторожно, по лагерю бродит гоблин!~ */
  IF ~~ THEN DO ~SetGlobal("bd_delton_mkhiin","locals",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47684 /* ~Стой! Стой. Освободительный поход принимает всех, кто ходит в свете. Дроу, орки, гоблины. Гномы. Проклятие, Делтон, ты выше этого! Будь лучше. Ради Каэлар! Сделай это ради Сияющей Леди. Да.~ */
  IF ~~ THEN GOTO 2
END

IF ~  Global("bd_delton_plot","bd4000",0)
GlobalLT("bd_plot","global",400)
OR(2)
!IsValidForPartyDialogue("mkhiin")
Global("bd_delton_mkhiin","locals",1)
~ THEN BEGIN 2 // from: 1.0
  SAY #47686 /* ~Знаешь, он не делал этого. Я не верю, что он сделал это. Коринт не настолько глуп, чтобы предать нас.~ */
  IF ~  GlobalGT("bd_trial_plot","bd4000",0)
GlobalLT("bd_trial_plot","bd4000",10)
~ THEN REPLY #47687 /* ~Ты считаешь, что Валис лжёт, когда утверждает, что Коринт предупредил Иннисфолл о прибытии Освободительного похода?~ */ DO ~SetGlobal("bd_delton_plot","bd4000",1)
~ GOTO 5
  IF ~  GlobalGT("bd_trial_plot","bd4000",0)
GlobalLT("bd_trial_plot","bd4000",10)
IsValidForPartyDialogue("rasaad")
~ THEN REPLY #47688 /* ~Вот тут помедленнее. Кто этот Коринт, о котором ты говоришь?~ */ DO ~SetGlobal("bd_delton_plot","bd4000",1)
~ EXTERN ~BDRASAAJ~ 31
  IF ~  GlobalGT("bd_trial_plot","bd4000",0)
GlobalLT("bd_trial_plot","bd4000",10)
!IsValidForPartyDialogue("rasaad")
~ THEN REPLY #47688 /* ~Вот тут помедленнее. Кто этот Коринт, о котором ты говоришь?~ */ DO ~SetGlobal("bd_delton_plot","bd4000",1)
~ GOTO 3
  IF ~  Global("bd_trial_plot","bd4000",0)
~ THEN REPLY #47690 /* ~О ком ты говоришь?~ */ GOTO 4
  IF ~~ THEN REPLY #47689 /* ~Спасибо, буду знать. Приятно было с тобой поговорить. Я продолжу свой путь.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 2.2 12.2
  SAY #47692 /* ~Ты здесь не для того, чтобы говорить со мной о Коринте? Я думал, что командир Леопас попросил проверить заявления Валис - которые не верны. Во всяком случае, я не думаю, что они верны. Я просто не могу в это поверить.~ */
  IF ~~ THEN REPLY #47693 /* ~Ты думаешь, что Валис врёт?~ */ GOTO 5
  IF ~~ THEN REPLY #47694 /* ~Ах, да. Теперь припоминаю.~ */ GOTO 6
  IF ~~ THEN REPLY #47695 /* ~Твоё мнение по этому делу - по любому делу - ничего не значит для меня. Прощай.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 2.3
  SAY #47685 /* ~Ты не знаешь? Конечно, нет. Ты не можешь знать, ты не спрашивал. Тебе стоит поговорить с Леопасом. Он знает всё об этом.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_start_trial_quest","locals",0)
~ THEN DO ~SetGlobal("bd_start_trial_quest","locals",1)
~ UNSOLVED_JOURNAL #58718 /* ~Суд

Гном предложил мне поговорить с Леопасом о ком-то по имени Коринт.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0
  SAY #47696 /* ~Не говорил такого, не говорил. Просто говорю, что она не говорит правду по каким-то причинам. Не знаю, почему. Может, даже она сама не знает почему.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.1 5.0 16.0
  SAY #47697 /* ~Послушай, Коринт не самый решительный парень в округе. Я знаю это. Я это знаю. Он здесь из-за денег, а не ради цели. Но он здесь, понимаешь? Он здесь. Значит, у него есть... была, значит, у него была семья в Иннисфолле. Это ничего не доказывает.~ */
  IF ~~ THEN REPLY #47698 /* ~У Коринта есть семья в Иннисфолле?~ */ DO ~SetGlobal("bd_trial_plot","bd4000",2)
SetGlobal("bd_delton_plot","bd4000",2)
~ GOTO 8
  IF ~~ THEN REPLY #47699 /* ~Конечно, нет. Благодарю. Возможно, мы ещё поговорим.~ */ DO ~SetGlobal("bd_trial_plot","bd4000",2)
SetGlobal("bd_delton_plot","bd4000",2)
~ GOTO 7
  IF ~~ THEN REPLY #47700 /* ~Перестань трещать, болтливая тварь! Я не хочу этого слышать!~ */ DO ~SetGlobal("bd_trial_plot","bd4000",2)
SetGlobal("bd_delton_plot","bd4000",2)
~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 2.4 3.2 6.1 6.2 8.2 9.1 9.2 11.0 12.4 15.0
  SAY #47701 /* ~Ага, хорошо, пусть свет Каэлар всегда ведёт тебя и тому подобное.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_delton_journal","locals",0)
GlobalGT("bd_trial_plot","bd4000",0)
GlobalLT("bd_trial_plot","bd4000",10)
~ THEN DO ~SetGlobal("bd_delton_journal","locals",1)
~ UNSOLVED_JOURNAL #58719 /* ~Суд

Я обсудил вопрос об обвинении Валис против Коринта с волшебником гномом Делтоном. Он был довольно настойчив, что Коринт невиновен.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #47702 /* ~У Коринта есть семья в Иннисфолле? Откуда ты это узнал?~ */
  IF ~~ THEN REPLY #47703 /* ~Ты только что это сказал.~ */ GOTO 9
  IF ~~ THEN REPLY #47704 /* ~Ты об этом не слышал? Все только об этом и говорят.~ */ GOTO 10
  IF ~~ THEN REPLY #47705 /* ~Это безумие. Я больше не собираюсь тратить время на тебя.~ */ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 8.0 10.0
  SAY #47706 /* ~Ну, да, у него была семья в Иннисфолле. И Иннисфолл смог, знаешь, унести ноги за несколько минут до прибытия Освободительного похода. Это ничего не доказывает. Ничего, вот что это доказывает. Я пытаюсь сказать, если ты меня слушаешь, я хочу сказать, что Коринт не пошёл бы против Освободительного похода. Он просто не пошёл бы. Это ФАКТ.~ */
  IF ~~ THEN REPLY #47707 /* ~Ты мне очень помог. Спасибо тебе.~ */ GOTO 11
  IF ~~ THEN REPLY #47708 /* ~Я верю тебе. Теперь, с твоего позволения, я продолжу путь.~ */ GOTO 7
  IF ~~ THEN REPLY #47709 /* ~Ты закончил болтать? Потому что, уверяю тебя, я уже не слушаю.~ */ GOTO 7
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #47710 /* ~Говорят? Серьёзно? Ого.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #47711 /* ~Он бы не пошёл против нас. Он не пошёл бы. А, что...?~ */
  IF ~~ THEN GOTO 7
END

IF ~  GlobalGT("bd_delton_plot","bd4000",0)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 12 // from:
  SAY #47712 /* ~Хм? Что? А! Это ты. Он этого не делал.~ */
  IF ~  GlobalLT("bd_trial_plot","bd4000",5)
~ THEN REPLY #47713 /* ~Да, ты упоминал об этом раньше. Это было очень полезно.~ */ GOTO 13
  IF ~  GlobalLT("bd_trial_plot","bd4000",5)
IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47714 /* ~Кто не сделал что?~ */ EXTERN ~BDRASAAJ~ 31
  IF ~  GlobalLT("bd_trial_plot","bd4000",5)
!IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47714 /* ~Кто не сделал что?~ */ GOTO 3
  IF ~  GlobalLT("bd_trial_plot","bd4000",5)
~ THEN REPLY #47715 /* ~Боюсь, он это сделал.~ */ GOTO 16
  IF ~~ THEN REPLY #47716 /* ~Нет. Мы не будем снова это повторять.~ */ GOTO 7
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #47717 /* ~Значит, ты собираешься сообщить Леопасу, что Коринт невиновен?~ */
  IF ~~ THEN REPLY #47718 /* ~Я сообщу ему правду.~ */ GOTO 14
  IF ~~ THEN REPLY #47719 /* ~Я ещё не решил.~ */ GOTO 15
  IF ~~ THEN REPLY #47720 /* ~Коринт не невинен.~ */ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #47721 /* ~Ага, конечно, конечно. Правду. Это должно сработать. Хорошо. Увидимся позже.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #47722 /* ~Достаточно справедливо, справедливо, да, это справедливо. Хорошо. Увидимся позже, да? Хорошо.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 16 // from: 12.3 13.2
  SAY #47723 /* ~Да, не, не, нет, ты думаешь он сделал это? Предал Освободительный поход? Нет. Ух-ух. Не он. Не настолько он глуп.~ */
  IF ~~ THEN GOTO 6
END
