// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDEINER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDEINER~

IF ~  GlobalLT("bd_ogres_plot","bd5200",4)
IsValidForPartyDialogue("GLINT")
See("bdrhonda")
~ THEN BEGIN 0 // from:
  SAY #37738 /* ~Ронда! Рад видеть тебя.~ [BD37738] */
  IF ~~ THEN DO ~SetGlobal("bd_ogres_plot","bd5200",4)
SetGlobal("bd_activate_pulley","bd5200",1)
~ EXTERN ~BDRHONDA~ 20
END

IF ~~ THEN BEGIN 1 // from:
  SAY #37740 /* ~Конечно, без проблем. Пусть он запрыгнет на своих друзей.~ [BD37740] */
  IF ~~ THEN EXTERN ~BDBETROR~ 18
END

IF ~~ THEN BEGIN 2 // from:
  SAY #37741 /* ~Конечно, без проблем. Пусть он запрыгнет на своего друга.~ [BD37741] */
  IF ~~ THEN EXTERN ~BDBETROR~ 18
END

IF ~~ THEN BEGIN 3 // from:
  SAY #37743 /* ~Ой, Белбен говорит много чего. Залезай, так мы быстрее тебя поднимем.~ [BD37743] */
  IF ~~ THEN REPLY #37744 /* ~Спасибо. Так и сделаю.~ */ EXTERN ~BDGLINTJ~ 97
  IF ~~ THEN REPLY #37745 /* ~Я хочу вначале получше рассмотреть это место, если можно.~ */ EXTERN ~BDBETROR~ 19
END

IF ~~ THEN BEGIN 4 // from:
  SAY #37750 /* ~Всё, что угодно, Ронда.~ [BD37750] */
  IF ~~ THEN DO ~AddJournalEntry(59793,QUEST)
~ EXIT
END

IF ~  Global("bd_ogres_plot","bd5200",0)
~ THEN BEGIN 5 // from:
  SAY #38554 /* ~Что?! Что это там?~ [BD38554] */
  IF ~~ THEN EXTERN ~BDBETROR~ 0
END

IF ~~ THEN BEGIN 6 // from:
  SAY #38562 /* ~Ты не пахнешь как освободители.~ [BD38562] */
  IF ~~ THEN EXTERN ~BDBETROR~ 2
END

IF ~~ THEN BEGIN 7 // from: 8.0 9.0
  SAY #38563 /* ~Кто ты? Ты не пахнешь как освободители.~ [BD38563] */
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #38564 /* ~Уверяю тебя, я из их числа.~ */ EXTERN ~BDBETROR~ 3
  IF ~  CheckStatLT(Player1,18,CHR)
~ THEN REPLY #38564 /* ~Уверяю тебя, я из их числа.~ */ EXTERN ~BDBETROR~ 5
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #38565 /* ~Запахи могут быть обманчивы, мой обильно волосатый друг. Вот, у меня есть печать Каэлар.~ */ EXTERN ~BDBETROR~ 2
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #38566 /* ~Ты думаешь, что твой нос более надежен, чем толпа тренированных солдат? Зачем мне вообще здесь находиться, если я не следую свету Каэлар?~ */ EXTERN ~BDBETROR~ 3
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #38566 /* ~Ты думаешь, что твой нос более надежен, чем толпа тренированных солдат? Зачем мне вообще здесь находиться, если я не следую свету Каэлар?~ */ EXTERN ~BDBETROR~ 5
  IF ~~ THEN REPLY #38567 /* ~Предположим это так, и что тогда сделает верный слуга Каэлар, чтобы прославиться?~ */ GOTO 24
END

IF ~~ THEN BEGIN 8 // from:
  SAY #38571 /* ~Так я и сказал, только длиннее.~ [BD38571] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 9 // from:
  SAY #38572 /* ~Каждый из вашего рода этого хочет, разве не так? Погоди...~ [BD38572] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 10 // from: 15.0 18.2 19.0
  SAY #38579 /* ~Я, пожалуй, выпью.~ [BD38579] */
  IF ~~ THEN EXTERN ~BDBETROR~ 7
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 32
END

IF ~~ THEN BEGIN 11 // from:
  SAY #38582 /* ~Белбен много чего говорит, а я хочу выпить. У тебя есть что-нибудь, что утолит мою жажду, <PRO_RACE>?~ [BD38582] */
  IF ~  PartyHasItem("BDliquor")
~ THEN REPLY #38583 /* ~Вообще-то да. Тут недалеко завалялись несколько бутылей вина.~ */ GOTO 12
  IF ~~ THEN REPLY #38584 /* ~Пока нет. Вы знаете, где мне найти эль или вино?~ */ GOTO 21
  IF ~  OR(2)
CheckStatGT(Player1,16,CON)
CheckStatGT(Player1,16,STR)
~ THEN REPLY #38585 /* ~Я раздавлю тебя в кровавое месиво, если ты не выполнишь свою работу и не доставишь меня в замок.~ */ EXTERN ~BDBETROR~ 4
  IF ~  CheckStatLT(Player1,17,CON)
CheckStatLT(Player1,17,STR)
~ THEN REPLY #38585 /* ~Я раздавлю тебя в кровавое месиво, если ты не выполнишь свою работу и не доставишь меня в замок.~ */ EXTERN ~BDBETROR~ 16
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #38586 /* ~Неси их сюда!~ [BD38586] */
  IF ~~ THEN DO ~TakePartyItem("bdliquor")
DestroyItem("bdliquor")
PlaySound("gulp")
AddJournalEntry(59794,QUEST)
~ EXTERN ~BDBETROR~ 8
END

IF ~~ THEN BEGIN 13 // from: 29.1
  SAY #38587 /* ~О, да, это то, что Эйнер любит. Хорошо. Прыгай на платформу, <PRO_GIRLBOY>. Я подниму тебя.~ [BD38587] */
  IF ~~ THEN EXTERN ~BDBETROR~ 8
END

IF ~~ THEN BEGIN 14 // from:
  SAY #38589 /* ~А что сделает Белбен? ЕЩЕ РАЗ побьет нас? Давай на платформу, <PRO_RACE>.~ [BD38589] */
  IF ~~ THEN DO ~SetGlobal("bd_ogres_plot","bd5200",5)
SetGlobal("bd_activate_pulley","bd5200",1)
SetGlobal("bd_pc_heard_of_belben","global",1)
SetGlobal("bd_belben_abuses_ogres","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #38591 /* ~Ага.~ [BD38591] */
  IF ~~ THEN REPLY #38592 /* ~Должен же быть способ уговорить вас поднять платформу.~ */ GOTO 10
  IF ~~ THEN REPLY #38596 /* ~Где мне найти этого Белбена?~ */ DO ~SetGlobal("bd_pc_heard_of_belben","global",1)
~ EXTERN ~BDBETROR~ 10
  IF ~  CheckStatGT(Player1,9,INT)
~ THEN REPLY #38593 /* ~Вы же здесь просто заключенные. Вам не может нравиться быть прикованными к этому колесу. Отправьте меня в замок, а потом я вернусь освобожу вас. Это же прекрасная возможность.~ */ GOTO 19
  IF ~~ THEN REPLY #38594 /* ~Тогда я убью его для тебя. Тот, кто служит Каэлар, не заслуживает ничего, кроме смерти.~ */ GOTO 23
END

IF ~~ THEN BEGIN 16 // from: 29.4
  SAY #38605 /* ~Грубо.~ [BD38605] */
  IF ~~ THEN DO ~ActionOverride("bdbertor",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #38611 /* ~Ну, Белбен наверху, а они внизу, так что ему будет проблематично сказать тебе пропустить их, так как спросить разрешение Белбена они смогут только попав наверх, а ты их туда не пускаешь, так как Белбен ничего про них не говорил.~ [BD38611] */
  IF ~~ THEN EXTERN ~BDBETROR~ 15
END

IF ~~ THEN BEGIN 18 // from:
  SAY #38618 /* ~А что нам с этого? Очередная взбучка от Белбена, если он узнает, что мы пропустили тебя внутрь?~ [BD38618] */
  IF ~~ THEN REPLY #38619 /* ~Когда я закончу все свои дела в замке, я вернусь и освобожу вас.~ */ GOTO 19
  IF ~~ THEN REPLY #38620 /* ~У меня есть деньги.~ */ GOTO 20
  IF ~~ THEN REPLY #61097 /* ~Что тебе нужно?~ */ GOTO 10
  IF ~~ THEN REPLY #38621 /* ~Делайте, как я говорю, и по крайней мере доживете до побоев от Белбена, жалкое отребье!~ */ EXTERN ~BDBETROR~ 9
END

IF ~~ THEN BEGIN 19 // from: 15.2 18.0
  SAY #38622 /* ~Ну, конечно, а что мы получим, если ты умрешь там наверху? Сейчас нас хотя бы не ждет ничего хуже побоев. Нет, так не пойдет, ты дашь нам что-нибудь прямо сейчас. Принеси-ка мне вина. Тогда и поговорим.~ [BD38622] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #38624 /* ~Деньги здесь ничего не значат. А вот есть ли у тебя выпивка?~ [BD38624] */
  IF ~~ THEN EXTERN ~BDBETROR~ 7
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 32
END

IF ~~ THEN BEGIN 21 // from: 11.1
  SAY #38625 /* ~Ага. Кажется, видел вино у солдат. Они строят из себя бравых ребят, но выпить любят не меньше огра. Даю намек.~ [BD38625] */
  IF ~~ THEN REPLY #38626 /* ~Я достану вам вина и скоро вернусь.~ */ DO ~SetGlobal("bd_ogres_plot","bd5200",2)
~ GOTO 22
  IF ~~ THEN REPLY #38627 /* ~Вращай колесо и доставь меня в Драконье Копье, или я снесу ваши трижды проклятые головы. Даю намек.~ */ EXTERN ~BDBETROR~ 16
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #38628 /* ~Не торопись. Мы никуда не уйдем...~ [BD38628] */
  IF ~~ THEN DO ~AddJournalEntry(59792,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 15.3
  SAY #38629 /* ~Ой! Бетрор может заступаться за сами-знаете-кого, но он всё же мой друг. А это значит ты... как это называется? Мне... вгар! РВАГР-Р-Р!~ [BD38629] */
  IF ~~ THEN DO ~ActionOverride("bdbertor",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 7.5
  SAY #38632 /* ~Не говори «сейчас мы убьем тебя», Бетрор. Мы и так застряли тут с этим колесом. Я не хочу еще и сражаться в их крестовом походе.~ [BD38632] */
  IF ~~ THEN EXTERN ~BDBETROR~ 5
END

IF ~  Global("bd_ogres_plot","bd5200",4)
~ THEN BEGIN 25 // from:
  SAY #37752 /* ~О, это опять ты. Готов<PRO_HIMHER> подняться наверх?~ [BD37752] */
  IF ~~ THEN REPLY #37753 /* ~Думаю, да.~ */ EXTERN ~BDBETROR~ 24
  IF ~~ THEN REPLY #37754 /* ~Нет, пока нет.~ */ EXTERN ~BDBETROR~ 25
  IF ~~ THEN REPLY #37755 /* ~Когда буду готов<PRO_HIMHER>, я тебе сообщу.~ */ EXTERN ~BDBETROR~ 25
END

IF ~~ THEN BEGIN 26 // from:
  SAY #37758 /* ~Ох, успокойся, Бетрор. Ты слишком много волнуешься.~ [BD37758] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_ogres_plot","bd5200",1)
~ THEN BEGIN 27 // from:
  SAY #37759 /* ~Привет, кроха.~ [BD37759] */
  IF ~~ THEN EXTERN ~BDBETROR~ 26
END

IF ~~ THEN BEGIN 28 // from:
  SAY #37761 /* ~Это не правда. Мыслей нет. Ух-ух.~ [BD37761] */
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #37762 /* ~У меня печать Каэлар. Поднимешь меня?~ */ EXTERN ~BDBETROR~ 27
  IF ~~ THEN REPLY #37763 /* ~Позволь сказать прямо: мне нужно попасть в замок. Что мне нужно сделать, чтобы ты повернул это колесо на один-два оборота ради меня?~ */ EXTERN ~BDBETROR~ 29
  IF ~  OR(2)
CheckStatGT(Player1,16,STR)
CheckStatGT(Player1,14,CHR)
~ THEN REPLY #37764 /* ~Изложу это коротко: подними меня наверх на твоей платформе или клянусь каждый богом, которые когда-либо жили, что смеясь убью вас обоих.~ */ EXTERN ~BDBETROR~ 27
  IF ~  CheckStatLT(Player1,17,STR)
CheckStatLT(Player1,15,CHR)
~ THEN REPLY #37764 /* ~Изложу это коротко: подними меня наверх на твоей платформе или клянусь каждый богом, которые когда-либо жили, что смеясь убью вас обоих.~ */ EXTERN ~BDBETROR~ 29
END

IF ~  Global("bd_ogres_plot","bd5200",2)
~ THEN BEGIN 29 // from:
  SAY #37768 /* ~Принес мне сумминну?~ [BD37768] */
  IF ~  IsValidForPartyDialogue("VOGHILN")
PartyHasItem("BDliquor")
~ THEN REPLY #37769 /* ~Да. Вот, наслаждайся.~ */ EXTERN ~BDVOGHIJ~ 33
  IF ~  !IsValidForPartyDialogue("VOGHILN")
PartyHasItem("BDliquor")
~ THEN REPLY #37769 /* ~Да. Вот, наслаждайся.~ */ GOTO 13
  IF ~  !PartyHasItem("BDliquor")
~ THEN REPLY #37770 /* ~Боюсь, еще нет.~ */ GOTO 30
  IF ~~ THEN REPLY #37771 /* ~Точно, мне же нужно принести тебе что-то, не так ли? Я этим сейчас займусь.~ */ GOTO 30
  IF ~~ THEN REPLY #37772 /* ~Живо подними меня наверх к Драконьему Копью, огр, или пить тебе придется только собственную кровь.~ */ GOTO 16
END

IF ~~ THEN BEGIN 30 // from: 29.2 29.3
  SAY #37773 /* ~Давай уже поднимайся. Я не могу ждать целый день.~ [BD37773] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #37774 /* ~ХА! «Я не могу ждать целый день», понимаешь? Смешно, так как мы застряли тут!~ [BD37774] */
  IF ~~ THEN EXTERN ~BDBETROR~ 31
END

IF ~  Global("bd_ogres_plot","bd5200",5)
~ THEN BEGIN 32 // from:
  SAY #37777 /* ~Ох, смотри, кроха снова тут.~ [BD37777] */
  IF ~~ THEN EXTERN ~BDBETROR~ 32
END

IF ~~ THEN BEGIN 33 // from:
  SAY #37782 /* ~Хорошо.~ [BD37782] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #65478 /* ~Да, похоже на большую драку!~ [BD65478] */
  IF ~  OR(2)
Difficulty(EASIEST)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #65479 /* ~У нас с Белбеном было небольшое разногласие, но теперь всё решено. Не о чем беспокоиться.~ */ EXTERN ~BDBETROR~ 21
  IF ~  !Difficulty(EASIEST)
!CheckStatGT(Player1,13,CHR)
~ THEN REPLY #65479 /* ~У нас с Белбеном было небольшое разногласие, но теперь всё решено. Не о чем беспокоиться.~ */ EXTERN ~BDBETROR~ 22
  IF ~  OR(2)
Difficulty(EASIEST)
CheckStatGT(Player1,13,WIS)
~ THEN REPLY #65480 /* ~Я был неуклюж и опрокинул полку в кладовке, вот и всё.~ */ EXTERN ~BDBETROR~ 21
  IF ~  CheckStatLT(Player1,14,WIS)
~ THEN REPLY #70445 /* ~Что? Битва? Нет, нет, нет. Нисколько.~ */ EXTERN ~BDBETROR~ 22
  IF ~~ THEN REPLY #65481 /* ~Это была действительно большая драка. И ещё одна будет прямо сейчас.~ */ EXTERN ~BDBETROR~ 22
END

IF ~~ THEN BEGIN 35 // from:
  SAY #65484 /* ~Давай, Бетрор! Время громить!~ [BD65484] */
  IF ~~ THEN DO ~SetGlobal("bd_warrens_hostile","global",1)
ActionOverride("bdbetror",Enemy())
Enemy()
~ EXIT
END
