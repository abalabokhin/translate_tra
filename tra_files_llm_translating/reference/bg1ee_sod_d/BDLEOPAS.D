// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDLEOPAS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDLEOPAS~

IF ~  Global("bd_trial_plot","bd4000",0)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 0 // from:
  SAY #47458 /* ~Ладно, слушайте сюда. Все в курсе, что у нас тут проблема. А я не люблю проблем, и не позволю этому помешать нашим делам так, как это уже было раньше. Валис обвиняет Коринта в преступлениях против Леди.~ [BD47458] */
  IF ~~ THEN EXTERN ~BDCORINT~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47468 /* ~Кто ты, дьявол тебя побери?~ */
  IF ~~ THEN REPLY #47469 /* ~Скромный слуга Каэлар, как и все мы. Мне показалось, что тебе, возможно, требуется небольшая помощь в решении имеющиеся проблемы.~ */ GOTO 5
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #47470 /* ~Я <CHARNAME>, герой Врат Балдура.~ */ EXTERN ~BDSAFANJ~ 66
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #47470 /* ~Я <CHARNAME>, герой Врат Балдура.~ */ GOTO 7
  IF ~~ THEN REPLY #47471 /* ~Нейтральная сторона. Которая могла бы, похоже, тебе пригодиться.~ */ GOTO 5
  IF ~  IsValidForPartyDialogue("Glint")
Gender(Player1,MALE)
CheckStatLT(Player1,10,INT)
~ THEN REPLY #47472 /* ~Ты не узнаёшь Хефернаана, советника Каэлар? Неужели наши солдаты настолько глупы?~ */ EXTERN ~BDGLINTJ~ 60
  IF ~  IsValidForPartyDialogue("Glint")
Gender(Player1,FEMALE)
CheckStatLT(Player1,8,INT)
~ THEN REPLY #47472 /* ~Ты не узнаёшь Хефернаана, советника Каэлар? Неужели наши солдаты настолько глупы?~ */ EXTERN ~BDGLINTJ~ 60
  IF ~  !IsValidForPartyDialogue("Glint")
Gender(Player1,MALE)
CheckStatLT(Player1,10,INT)
~ THEN REPLY #47472 /* ~Ты не узнаёшь Хефернаана, советника Каэлар? Неужели наши солдаты настолько глупы?~ */ GOTO 6
  IF ~  !IsValidForPartyDialogue("Glint")
Gender(Player1,FEMALE)
CheckStatLT(Player1,8,INT)
~ THEN REPLY #47472 /* ~Ты не узнаёшь Хефернаана, советника Каэлар? Неужели наши солдаты настолько глупы?~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47473 /* ~Кто я? Я ближе к Каэлар, чем ты, это всё, что я тебе скажу. Следи за языком.~ */ EXTERN ~BDDORNJ~ 15
  IF ~  !IsValidForPartyDialogue("Dorn")
CheckStatGT(Player1,13,STR)
~ THEN REPLY #47473 /* ~Кто я? Я ближе к Каэлар, чем ты, это всё, что я тебе скажу. Следи за языком.~ */ GOTO 3
  IF ~  !IsValidForPartyDialogue("Dorn")
CheckStatLT(Player1,14,STR)
~ THEN REPLY #47473 /* ~Кто я? Я ближе к Каэлар, чем ты, это всё, что я тебе скажу. Следи за языком.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.10
  SAY #47477 /* ~Ближе к Каэлар, говоришь? Если это правда, то у тебя есть более важные дела, где присутствовать, чем незначительная ссора в нижних рядах. Я советую тебе обдумать это. Сейчас же.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.9
  SAY #47478 /* ~Простите меня, <PRO_SIRMAAM>. Я не знал.~ */
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #47479 /* ~Что здесь происходит?~ */ EXTERN ~BDSAFANJ~ 67
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #47479 /* ~Что здесь происходит?~ */ GOTO 4
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN REPLY #47480 /* ~Что было, то прошло, мой добрый человек. Не думай об этом. Так что тут происходит?~ */ EXTERN ~BDEDWINJ~ 62
  IF ~  !IsValidForPartyDialogue("Edwin")
~ THEN REPLY #47480 /* ~Что было, то прошло, мой добрый человек. Не думай об этом. Так что тут происходит?~ */ GOTO 4
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN REPLY #47481 /* ~Ты не думал. Теперь скажи мне: Что во, имя Девяти Адов, тут происходит?~ */ EXTERN ~BDVICONJ~ 15
  IF ~  !IsValidForPartyDialogue("Viconia")
~ THEN REPLY #47481 /* ~Ты не думал. Теперь скажи мне: Что во, имя Девяти Адов, тут происходит?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.3 3.5
  SAY #47485 /* ~Я позволю этим причастным говорить самим за себя. Валис. Расскажи нам историю.~ */
  IF ~~ THEN EXTERN ~BDVALIS~ 1
END

IF ~~ THEN BEGIN 5 // from: 1.0 1.3
  SAY #47486 /* ~Возможно, так и есть. Я позволю этим причастным говорить самим за себя. Валис. Расскажи нам историю.~ */
  IF ~~ THEN EXTERN ~BDVALIS~ 1
END

IF ~~ THEN BEGIN 6 // from: 1.6 1.7
  SAY #47487 /* ~Я бы узнал Достопочтенного Брата Хефернаана очень легко, незнакомец. Ты не он. Кто-нибудь, пожалуйста, убейте этого идиота.~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",6)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.2
  SAY #47489 /* ~Ну, конечно, герой Врат Балдура забрёл в наш лагерь. Почему бы и нет? Кто-нибудь, пожалуйста, убейте этого идиота.~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",6)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #47500 /* ~Стой, Валис! Независимо от того, виноват Коринт или нет, я не позволю, чтобы мои люди убивали друг друга.~ */
  IF ~~ THEN REPLY #47501 /* ~Мне кажется, что я смогу помочь вам. Позвольте мне поговорить с вашими товарищами. Я докопаюсь до правды.~ */ GOTO 10
  IF ~~ THEN REPLY #47502 /* ~Это сложная ситуация, безусловно. Возможно, я смогу помочь. Позволь мне поговорить с ними индивидуально и попробовать определить истинное положение вещей.~ */ GOTO 10
  IF ~~ THEN REPLY #47503 /* ~Один из твоих солдат обвиняет другого в предательстве. Пусть они сами разберуться в этом, как это делают солдаты. Испытание поединком.~ */ GOTO 9
  IF ~~ THEN REPLY #62573 /* ~Я не знаю, чем я могу тут помочь. Удачи в разрешении ситуации.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 8.2 11.2
  SAY #47504 /* ~Отвратительная практика, но, возможно, самый эффективный вариант, который доступен нам. Так тому и быть. Валис, Коринт - уладьте это.~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",7)
ActionOverride("bdcorint",DialogueInterrupt(FALSE))
ActionOverride("bdvalis",DialogueInterrupt(FALSE))
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0 8.1 11.0
  SAY #47508 /* ~Я рад, что не мне потребуется разбираться в этой чуши. Поговори с Валис и Коринтом, и с их товарищами в лагере. Равок, Делтон и Дамарр - у всех найдётся своё мнение. Как только ты соберёшь доказательства, сообщи мне о своих выводах.~ [BD47508] */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",1)
ActionOverride("bdvalis",SaveLocation("LOCALS","bd_default_loc",[1455.2420]))
ActionOverride("bddelton",SaveLocation("LOCALS","bd_default_loc",[1340.2205]))
ActionOverride("bdravoc",SaveLocation("LOCALS","bd_default_loc",[1145.1965]))
ActionOverride("bdcorint",SaveLocation("LOCALS","bd_default_loc",[950.1950]))
ActionOverride("bdvalis",SetGlobal("bd_retreat","locals",1))
ActionOverride("bddelton",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdravoc",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdcorint",SetGlobal("bd_retreat","locals",1))
~ UNSOLVED_JOURNAL #58714 /* ~Суд

Я должен поговорить с Валис, Коринтом и другими освободителями в лагере, чтобы определить, предал ли Коринт Освободительный поход.

Кажется, я влез в разбирательство в лагере освободителей. Одна из следопытов, Валис, обвиняет другого, Коринфа, в предательстве. Я взялся выяснить правду в этом вопросе. Мне надо поговорить с Валис и Коринтом, а также с освободителями Равоком, Дамарр и Делтоном.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #47509 /* ~У тебя есть идеи, как мне с этим разобраться?~ */
  IF ~~ THEN REPLY #47510 /* ~Это сложная ситуация, безусловно. Возможно, я смогу помочь. Позволь мне поговорить с ними индивидуально и попробовать определить истинное положение вещей.~ */ GOTO 10
  IF ~~ THEN REPLY #47511 /* ~Жаль, но нет. Я не завидую тебе, друг мой. Желаю удачи в твоём расследовании.~ */ GOTO 12
  IF ~~ THEN REPLY #47512 /* ~Один из твоих солдат обвиняет другого в предательстве. Пусть они решат разногласия, как подобает солдатам - в поединке.~ */ GOTO 9
END

IF ~~ THEN BEGIN 12 // from: 8.3 11.1
  SAY #47513 /* ~Должен признаться, что я надеялся на большее от тебя, хотя и не знаю, почему. Ладно, это моя проблема и мне её решать. Да пребудет с тобой свет.~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",1)
ActionOverride("bdvalis",SaveLocation("LOCALS","bd_default_loc",[1455.2420]))
ActionOverride("bddelton",SaveLocation("LOCALS","bd_default_loc",[1340.2205]))
ActionOverride("bdravoc",SaveLocation("LOCALS","bd_default_loc",[1145.1965]))
ActionOverride("bdcorint",SaveLocation("LOCALS","bd_default_loc",[950.1950]))
ActionOverride("bdvalis",SetGlobal("bd_retreat","locals",1))
ActionOverride("bddelton",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdravoc",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdcorint",SetGlobal("bd_retreat","locals",1))
~ UNSOLVED_JOURNAL #58714 /* ~Суд

Я должен поговорить с Валис, Коринтом и другими освободителями в лагере, чтобы определить, предал ли Коринт Освободительный поход.

Кажется, я влез в разбирательство в лагере освободителей. Одна из следопытов, Валис, обвиняет другого, Коринфа, в предательстве. Я взялся выяснить правду в этом вопросе. Мне надо поговорить с Валис и Коринтом, а также с освободителями Равоком, Дамарр и Делтоном.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #47514 /* ~Ладно, шоу закончилось. Вернитесь к работе, все до единого.~ */
  IF ~~ THEN DO ~ActionOverride("bdvalis",EscapeAreaObject("courtyard"))
ActionOverride("bdcorint",EscapeAreaObject("crusader_camp"))
~ SOLVED_JOURNAL #58715 /* ~Суд 

Я решил проблему с этой компанией освободителей и их судом.

Я оказался втянут в какое-то разбирательство в лагере освободителей. Один следопыт обвинил другого в предательстве. Я убедил их командира рассудить их при помощи дуэли. Теперь между мной и Сияющей Леди на одного освободителя меньше.~ */ EXIT
END

IF ~  Global("bd_trial_plot","bd4000",8)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 14 // from:
  SAY #47514 /* ~Ладно, шоу закончилось. Вернитесь к работе, все до единого.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_trial_plot","bd4000",0)
GlobalLT("bd_trial_plot","bd4000",5)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 15 // from:
  SAY #47517 /* ~Ах, это ты. Ты пришёл к какому-нибудь заключению относительно моих поссорившихся солдат?~ */
  IF ~  Global("bd_trial_plot","bd4000",2)
OR(2)
GlobalGT("bd_corinth_plot","bd4000",0)
GlobalGT("bd_valis_plot","bd4000",0)
~ THEN REPLY #47518 /* ~Я принял решение.~ */ GOTO 19
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47519 /* ~Боюсь, что ещё нет.~ */ EXTERN ~BDRASAAJ~ 30
  IF ~  !IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47519 /* ~Боюсь, что ещё нет.~ */ GOTO 16
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #47520 /* ~Заключение относительно кого?~ */ EXTERN ~BDJAHEIJ~ 21
  IF ~  !IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #47520 /* ~Заключение относительно кого?~ */ GOTO 17
  IF ~~ THEN REPLY #47521 /* ~Когда это произойдёт, я тебе сообщу.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.2 15.5 17.2 17.4
  SAY #47522 /* ~Когда у тебя будут ответы, дай мне знать. Я бы хотел с этим разобраться как можно быстрее, насколько возможно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.4
  SAY #47523 /* ~Ты хотел узнать истину о том, что Валис обвиняет в предательстве Коринта. Не говори, что ты забыл.~ */
  IF ~~ THEN REPLY #47524 /* ~Нет, совсем нет. Свет истинны нельзя отрицать.~ */ GOTO 18
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #47525 /* ~Точно. Узнать, что произошло с Коринт и Валис - уже в процессе.~ */ EXTERN ~BDGLINTJ~ 61
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #47525 /* ~Точно. Узнать, что произошло с Коринт и Валис - уже в процессе.~ */ GOTO 16
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47526 /* ~Я не забыл.~ */ EXTERN ~BDRASAAJ~ 30
  IF ~  !IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #47526 /* ~Я не забыл.~ */ GOTO 16
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #47527 /* ~Как скажешь. Когда у тебя будут ответы, дай мне знать. Я бы хотел с этим разобраться как можно быстрее, насколько возможно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 15.0
  SAY #47531 /* ~Рад слышать это. ВСЕ, ВНИМАНИЕ! ВАЛИС! КОРИНТ! Живо сюда!~ [BD47531] */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",5)
SetCutSceneLite(TRUE)
MoveViewPoint([1060.2380],INSTANT)
ClearAllActions()
PlaySound("ALARM1")
Wait(2)
ActionOverride("bdvalis",MoveToPoint([1015.2405]))
ActionOverride("bddelton",MoveToPoint([1130.2370]))
ActionOverride("bdravoc",MoveToPoint([1080.2300]))
ActionOverride("bdcorint",MoveToPoint([980.2355]))
Wait(6)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  Global("bd_trial_plot","bd4000",5)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 20 // from:
  SAY #47849 /* ~Рассказывай. Коринт предал Освободительный поход? Или Валис лжесвидетельствовала против своего товарища-следопыта?~ */
  IF ~~ THEN REPLY #47850 /* ~По правде говоря, я не могу сказать. Имеющиеся доказательства указывают на вину Коринта, но вряд ли они настолько веские для смертного приговора.~ */ GOTO 29
  IF ~  !Class(Player1,BARD_ALL)
~ THEN REPLY #47851 /* ~Коринт сделал то, что говорит Валис. Он предупредил Иннисфолл о нашем прибытии, позволив им избежать нападения Сияющей Леди.~ */ EXTERN ~BDCORINT~ 21
  IF ~  !Class(Player1,BARD_ALL)
~ THEN REPLY #47852 /* ~Я разговаривал с достаточным количеством народа, чтобы понять, что Валис нельзя доверять. Коринт невиновен.~ */ EXTERN ~BDVALIS~ 24
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #47853 /* ~Я много об этом думал. Кто кого обманывает - я потерял сон из-за этого. Но после тщательного изучения фактов мне стало ясно, что Коринт невиновен в преступлениях, в которых обвиняет его Валис.~ */ EXTERN ~BDVALIS~ 24
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #47854 /* ~Для меня это была непростая задача. Девять Кругов Ада, кто кого обманывает? Я уже похудел из-за этого. Но истина ясна. Коринт предал своих товарищей в Иннисфолле.~ */ EXTERN ~BDCORINT~ 21
  IF ~  !Class(Player1,BARD_ALL)
~ THEN REPLY #47855 /* ~Они оба виновны.~ */ GOTO 26
  IF ~  Class(Player1,BARD_ALL)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #47856 /* ~Оба виноваты. Они сговорились, чтобы позволить жителям Иннисфолла уйти. Это произошло только тогда, когда Коринт грозился разоблачить им, что Валис пошла против него, прежде чем ему представился шанс сделать то, что он собирался сделать с ней.~ */ GOTO 28
  IF ~  Class(Player1,BARD_ALL)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #47856 /* ~Оба виноваты. Они сговорились, чтобы позволить жителям Иннисфолла уйти. Это произошло только тогда, когда Коринт грозился разоблачить им, что Валис пошла против него, прежде чем ему представился шанс сделать то, что он собирался сделать с ней.~ */ GOTO 27
END

IF ~~ THEN BEGIN 21 // from:
  SAY #47858 /* ~Убейте её!~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",10)
SetGlobal("bd_trial_kill","bd4000",1)
ChangeSpecifics("bdvalis",HOSTILES4)
ActionOverride("bdvalis",Enemy())
~ EXIT
END

IF ~  Global("bd_trial_plot","bd4000",11)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 22 // from:
  SAY #47859 /* ~Прискорбный, но необходимый конец этому мрачному делу. Из этого нужно извлечь урок, друзья. Хорошо запомните его. Я не потерплю предателей в наших рядах. Ступайте, подумайте о том, что вы видели, и готовтесь увидеть больше. Скоро мы сразимся с нашими врагами.~ [BD47859] */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",12)
AddexperienceParty(4000)
~ SOLVED_JOURNAL #58721 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я не знаю, правильно ли я поступил. Я надеюсь, что правильно.~ */ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",12)
AddexperienceParty(4000)
~ SOLVED_JOURNAL #58722 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я правильно поступил? По правде говоря, меня это мало волнует. Хотя, я рад устранению одного из них. В конечном счёте освободители - мои враги.~ */ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",12)
AddexperienceParty(4000)
~ SOLVED_JOURNAL #58723 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я получил немалое удовольствие, пока натравливал дураков друг на друга.~ */ EXIT
  IF ~  Global("bd_trial_kill","bd4000",2)
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",12)
AddexperienceParty(4000)
~ GOTO 24
  IF ~  Global("bd_trial_kill","bd4000",1)
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",12)
AddexperienceParty(4000)
~ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.4
  SAY #47860 /* ~Ты оказал мне и Освободительному походу услугу, что раскрыл ложь Валис. Всё её имущество теперь твоё.~ */
  IF ~~ THEN SOLVED_JOURNAL #58721 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я не знаю, правильно ли я поступил. Я надеюсь, что правильно.~ */ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN SOLVED_JOURNAL #58722 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я правильно поступил? По правде говоря, меня это мало волнует. Хотя, я рад устранению одного из них. В конечном счёте освободители - мои враги.~ */ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN SOLVED_JOURNAL #58723 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я получил немалое удовольствие, пока натравливал дураков друг на друга.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.3
  SAY #47861 /* ~Ты оказал мне услугу. Спасибо. В награду всё, что принадлежало Коринту, теперь твоё.~ */
  IF ~~ THEN DO ~ActionOverride("bdvalis",EscapeAreaObject("courtyard"))
~ SOLVED_JOURNAL #58721 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я не знаю, правильно ли я поступил. Я надеюсь, что правильно.~ */ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN DO ~ActionOverride("bdvalis",EscapeAreaObject("courtyard"))
~ SOLVED_JOURNAL #58722 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я правильно поступил? По правде говоря, меня это мало волнует. Хотя, я рад устранению одного из них. В конечном счёте освободители - мои враги.~ */ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~ActionOverride("bdvalis",EscapeAreaObject("courtyard"))
~ SOLVED_JOURNAL #58723 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я получил немалое удовольствие, пока натравливал дураков друг на друга.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #47864 /* ~Убить предателя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",10)
SetGlobal("bd_trial_kill","bd4000",2)
ChangeSpecifics("bdcorint",HOSTILES4)
ActionOverride("bdcorint",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 20.5
  SAY #47865 /* ~Как такое возможно? Объяснись.~ */
  IF ~  CheckStatGT(Player1,13,INT)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #47866 /* ~Они сговорились, чтобы позволить жителям Иннисфолла уйти. Сразу после того, как Коринт пригрозил раскрыть приступление, которое они совершили, Валис пошла против него, прежде чем ему представился шанс сделать то, что он собирался сделать с ней.~ */ GOTO 28
  IF ~  CheckStatGT(Player1,13,INT)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #47866 /* ~Они сговорились, чтобы позволить жителям Иннисфолла уйти. Сразу после того, как Коринт пригрозил раскрыть приступление, которое они совершили, Валис пошла против него, прежде чем ему представился шанс сделать то, что он собирался сделать с ней.~ */ GOTO 27
  IF ~~ THEN REPLY #47867 /* ~Ой, ты хочешь, чтобы я объяснил своё решение? Я думал, что ты просто, ну понимаешь - примешь его.~ */ GOTO 27
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #47868 /* ~Я не обязан тебе ничего объяснять. Это мой приговор, прими его или нет.~ */ GOTO 28
  IF ~  CheckStatLT(Player1,18,CHR)
~ THEN REPLY #47868 /* ~Я не обязан тебе ничего объяснять. Это мой приговор, прими его или нет.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 20.7 26.1 26.2 26.4
  SAY #47869 /* ~Ты что, думаешь что всё это шутка? Прочь с глаз моих, вонючий тупица! И благодари Каэлар за то, что она присматривает за тобой - были бы мы где-нибудь в другом месте, ты бы дорого заплатил за то, что потратил моё время зря на такую чушь!~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",15)
~ SOLVED_JOURNAL #58721 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я не знаю, правильно ли я поступил. Я надеюсь, что правильно.~ */ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",15)
~ SOLVED_JOURNAL #58722 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я правильно поступил? По правде говоря, меня это мало волнует. Хотя, я рад устранению одного из них. В конечном счёте освободители - мои враги.~ */ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",15)
~ SOLVED_JOURNAL #58723 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я получил немалое удовольствие, пока натравливал дураков друг на друга.~ */ EXIT
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",15)
~ EXTERN ~BDCORWIJ~ 79
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",15)
~ EXTERN ~BDMKHIIJ~ 73
END

IF ~~ THEN BEGIN 28 // from: 20.6 26.0 26.3
  SAY #47872 /* ~Понятно. Хорошо. И Коринт, и Валис виновны. Убить их, во имя Каэлар!~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",10)
SetGlobal("bd_trial_kill","bd4000",3)
ChangeSpecifics("bdvalis",HOSTILES4)
ActionOverride("bdvalis",Enemy())
ChangeSpecifics("bdcorint",HOSTILES4)
ActionOverride("bdcorint",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 20.0
  SAY #47873 /* ~Ты потратил моё время. Благодари Каэлар за то, что она присматривает за тобой. В другом месте, в другое время, я бы без колебаний изрубил тебя. Иди, займись делом, если ты на это способен. Я больше не хочу тебя видеть.~ */
  IF ~~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",15)
~ SOLVED_JOURNAL #58721 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я не знаю, правильно ли я поступил. Я надеюсь, что правильно.~ */ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",15)
~ SOLVED_JOURNAL #58722 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я правильно поступил? По правде говоря, меня это мало волнует. Хотя, я рад устранению одного из них. В конечном счёте освободители - мои враги.~ */ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",15)
~ SOLVED_JOURNAL #58723 /* ~Суд

Я решил проблему с этой компанией освободителей и их судом.

Конфликт между освободителями Валис и Коринтом разрешён. Я получил немалое удовольствие, пока натравливал дураков друг на друга.~ */ EXIT
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN DO ~SetGlobal("bd_trial_plot","bd4000",15)
~ EXTERN ~BDMKHIIJ~ 73
END

IF ~  Global("bd_trial_plot","bd4000",15)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 30 // from:
  SAY #47874 /* ~Я же говорил, что больше не хочу видеть твоё лицо. Убирайся.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_trial_plot","bd4000",12)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 31 // from:
  SAY #47859 /* ~Прискорбный, но необходимый конец этому мрачному делу. Из этого нужно извлечь урок, друзья. Хорошо запомните его. Я не потерплю предателей в наших рядах. Ступайте, подумайте о том, что вы видели, и готовтесь увидеть больше. Скоро мы сразимся с нашими врагами.~ [BD47859] */
  IF ~~ THEN EXIT
END
