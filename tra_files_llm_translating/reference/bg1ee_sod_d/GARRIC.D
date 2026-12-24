// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GARRIC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GARRIC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~  Global("CDNoRepeat","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #547 /* ~Приветствую тебя, искате<SONDAUGHTER> приключений. У меня есть для тебя предложение. Я слышал, ты превосходно сражаешься. Моей госпоже требуется телохраните<SONDAUGHTER>, не хочешь ли взяться за эту высокооплачиваемую работу?~ */
  IF ~~ THEN REPLY #559 /* ~Извини, я не работаю по найму.~ */ DO ~SetGlobal("CDNoRepeat","LOCALS",1)
~ GOTO 3
  IF ~~ THEN REPLY #560 /* ~Никогда не откажусь от лишних денег. Расскажи подробнее.~ */ DO ~SetGlobal("CDNoRepeat","LOCALS",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #550 /* ~Меня зовут Гаррик, я работаю на Силке Розену. Она — самая талантливая актриса и исполнительница музыки на всем Побережье Меча. Собственно, до конца месяца она должна выступить во Дворце Герцогов. Однако в последнее время у нее появились некоторые проблемы. Фельдепост нанял каких-то головорезов, чтобы навредить ей, поскольку она не выступила на его постоялом дворе в оговоренное время. Нельзя винить ее за подобную неявку, ведь этим заведением управляет такой негодяй, как Фельдепост. Она хочет нанять кого-нибудь для своей защиты, пока не будет готова отправиться во Врата Балдура. Она согласна заплатить около 300 золотых. Что скажешь?~ */
  IF ~~ THEN REPLY #561 /* ~Извини, парень, мне это не интересно.~ */ GOTO 3
  IF ~  !Dead("Silke")
~ THEN REPLY #562 /* ~Звучит неплохо. Почему бы тебе не представить меня своей госпоже?~ */ GOTO 2
  IF ~  Dead("Silke")
~ THEN REPLY #32867 /* ~Силке мертва.~ */ GOTO 14
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #551 /* ~Думаю, это верное решение с твоей стороны. Теперь тебе нужно встретиться со мной около гостиницы «Красный сноп».~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Garrcut")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.0 14.1
  SAY #552 /* ~Ну что ж, прошу прощения, что отнял у тебя время.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 10 even though they appear after this state */
~  Global("TalkedToGarrick","GLOBAL",1)
Global("SilkeFightOver","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #554 /* ~Это моя госпожа, мисс Силке Розена.~ */
  IF ~~ THEN EXTERN ~SILKE~ 11
END

IF ~~ THEN BEGIN 5 // from:
  SAY #555 /* ~Что ты делаешь, Силке?! Ты с ума сошла? Ты нападаешь на ни в чём неповинных людей!~ */
  IF ~~ THEN EXTERN ~CUTSILK~ 5
END

IF WEIGHT #3 /* Triggers after states #: 10 even though they appear after this state */
~  Global("TalkedToGarrick","GLOBAL",2)
!Dead("Silke")
Global("SilkeFightOver","GLOBAL",1)
Global("AttackedMerchant","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #556 /* ~Увидев истинную натуру госпожи Силке, не думаю, что я смог бы и дальше работать на нее. Можно мне пойти с тобой? Я обладаю многими навыками и знаю, что обязательно пригожусь тебе.~ */
  IF ~~ THEN REPLY #565 /* ~Извини, но мне не нужен компаньон.~ */ DO ~EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #566 /* ~Конечно, чем больше народу, тем веселее.~ */ DO ~JoinParty()
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 10 even though they appear after this state */
~  Global("TalkedToGarrick","GLOBAL",2)
Dead("Silke")
Global("AttackedMerchant","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #557 /* ~Силке мертва! Думаю, она предполагала, что рано или поздно это произойдет, нельзя же быть такой злой, как она, и надеяться, что всё будет сходить ей с рук. Теперь я без работы. Не перегну ли я палку, если попрошусь присоединиться к тебе?~ */
  IF ~~ THEN REPLY #567 /* ~Без проблем.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #568 /* ~Сейчас мне никто не нужен.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #558 /* ~Я предложил 300 золотых, как ты и сказала мне.~ */
  IF ~~ THEN EXTERN ~SILKE~ 3
END

IF ~~ THEN BEGIN 9 // from:
  SAY #785 /* ~Я предложил 300 золотых, как ты и сказала мне.~ */
  IF ~~ THEN DO ~SetGlobal("SilkePayment","GLOBAL",300)
~ EXTERN ~SILKE~ 4
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #6941 /* ~Меня зовут Гаррик, и моя профессия — музыка. Я немного владею магией и знаю понемногу обо всём. Около трех месяцев я работал в музыкальной труппе Силке.~ */
  IF ~~ THEN DO ~SetGlobal("CDNoRepeat2","LOCALS",1)
~ SOLVED_JOURNAL #27120 /* ~Бард Гаррик
Мне повстречался парень по имени Гаррик, по его самоописанию можно предположить, что он бард.~ */ EXIT
  IF ~  Global("CDNoRepeat2","LOCALS",1)
~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #581 /* ~Нельзя позволить ей сделать это. Силке обо всём лгала! Это же невинные люди! Тебе нужно остановить Силке!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  Global("TalkedToGarrick","GLOBAL",2)
Global("SilkeFightOver","GLOBAL",1)
Global("AttackedMerchant","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #14735 /* ~Ты не лучше, чем госпожа Силке! Это тебе еще аукнется, помяни мои слова.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #14736 /* ~Что ж, полагаю, теперь у меня, наконец, появится возможность поработать над новой балладой, которую я задумал... Бьюсь об заклад, ты ни за что не догадаешься, кто будет в главных ролях!~ */
  IF ~~ THEN DO ~SetDialogue("GARRIJ")
LeaveParty()
~ EXIT
END

IF WEIGHT #6 ~  Global("TalkedToGarrick","GLOBAL",1)
Global("SilkeJob","GLOBAL",0)
Dead("Silke")
~ THEN BEGIN 14 // from: 1.2
  SAY #32868 /* ~Силке мертва! Теперь я без работы. Не перегну ли я палку, если попрошусь присоединиться к тебе?~ */
  IF ~~ THEN REPLY #567 /* ~Без проблем.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #568 /* ~Сейчас мне никто не нужен.~ */ GOTO 3
END
