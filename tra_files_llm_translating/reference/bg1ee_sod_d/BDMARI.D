// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMARI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMARI~

IF ~  Global("bd_mari_plot","global",0)
GlobalLT("bd_plot","global",240)
GlobalLT("bdridgefort_plot","global",9)
~ THEN BEGIN 0 // from:
  SAY #37147 /* ~Я не знаю тебя. Откуда и зачем ты здесь?~ */
  IF ~  !Dead("bdesteba")
See("bdesteba")
~ THEN REPLY #37148 /* ~Меня зовут <CHARNAME>. Я часть контингента Пламенного Кулака из Врат Балдура, здесь чтобы помочь вам удержать Бриджфорт.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ GOTO 1
  IF ~  OR(2)
Dead("bdesteba")
!See("bdesteba")
~ THEN REPLY #37148 /* ~Меня зовут <CHARNAME>. Я часть контингента Пламенного Кулака из Врат Балдура, здесь чтобы помочь вам удержать Бриджфорт.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ GOTO 2
  IF ~~ THEN REPLY #37149 /* ~Я здесь, чтобы договориться о капитуляции.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ GOTO 7
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #37150 /* ~Тебя должно волновать, то, как я собираюсь отсюда выйти. Опустите подъемный мост, сейчас же.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #37151 /* ~Спасите<PRO_SONDAUGHTER> Врат Балдура тут, чтобы помочь нам? Я так рада тебя видеть. Я — Мари. А эта глыба — Эстебарр.~ */
  IF ~~ THEN EXTERN ~BDESTEBA~ 0
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #58013 /* ~Герой Врат Балдура пришёл нам на помощь? Я очнь рада. Я Мари.~ */
  IF ~~ THEN REPLY #37154 /* ~Надеюсь, что смогу договориться о капитуляции Бриджфорта, чтобы вы покинули это место не в цепях или по частям.~ */ GOTO 7
  IF ~~ THEN REPLY #37155 /* ~Ты охраняешь подъемный мост?~ */ GOTO 3
  IF ~~ THEN REPLY #37153 /* ~Крепитесь, друзья мои. Это всё скоро закончится.~ */ GOTO 14
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #56100 /* ~Да, единственный ключ находится у меня. Это самый безопасный вариант. Половина народу, скрывающихся в форте, - незнакомцы. Не могу им доверять. Ни одному.~ */
  IF ~  !Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56101 /* ~Вижу, что он в хороших руках. Береги его, Мари. Если боги будут благосклонны к нам, то очень скоро мост можно будет снова опустить.~ */ GOTO 14
  IF ~  !Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56102 /* ~Это, вероятно, предотвратило много дезертирства.~ */ GOTO 4
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56101 /* ~Вижу, что он в хороших руках. Береги его, Мари. Если боги будут благосклонны к нам, то очень скоро мост можно будет снова опустить.~ */ DO ~AddJournalEntry(58036,QUEST)
~ GOTO 14
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56102 /* ~Это, вероятно, предотвратило много дезертирства.~ */ DO ~AddJournalEntry(58036,QUEST)
~ GOTO 4
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56103 /* ~Я хочу, чтобы ты отпустила мост сейчас же, Мари.~ */ DO ~AddJournalEntry(58036,QUEST)
~ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.3
  SAY #56105 /* ~Думаю, ты прав в этом, <CHARNAME>. Есть и другие выходы из форта, но большинство народу знают только об этом. И этот не откроется.~ */
  IF ~~ THEN REPLY #56106 /* ~Откроется, когда придёт время. Освободительный поход заплатит за то, что он здесь натворил, я вам это обещаю.~ */ GOTO 14
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56107 /* ~М-м-м, не думал<PRO_HIMHER>, что ты это скажешь, потому что мне бы хотелось, чтобы разводной мост был опущен.~ */ GOTO 8
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56108 /* ~На самом деле, откроется. Сейчас.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 7.2
  SAY #37156 /* ~Нет. Полагаю, что нет. Но и ты тоже. Если хочешь договариваться о капитуляции, поговори с Кхалидом. Он здесь отвечает за всё. Надеюсь, что он скажет тебе, что мы скорее умрем, чем сложим оружие перед врагом. А теперь у меня дела. Прошу прощения.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 7.1
  SAY #37161 /* ~Тогда тебе стоит поговорить с Кхалидом о том, как вести переговоры. У меня есть дела поважнее, чем общаться с врагом. Прошу прощения.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2 2.0
  SAY #56136 /* ~Сдаться? Освободительному походу? Только через мой труп.~ */
  IF ~~ THEN REPLY #56137 /* ~По крайней мере, не вижу ничего плохого, чтобы поговорить с ними.~ */ GOTO 12
  IF ~~ THEN REPLY #58014 /* ~Кхалид попросил меня этим заняться.~ */ GOTO 6
  IF ~~ THEN REPLY #37164 /* ~Ты что, говоришь за всех в этом форте?~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 0.3 3.4 4.1 4.2 15.2 17.4
  SAY #56142 /* ~Разум совсем покинул тебя? Я не опущу мост! Нас перебьют!~ */
  IF ~~ THEN REPLY #56143 /* ~Я не убеждён в том, что это правда, но я не склонен спорить по этому вопросу.~ */ GOTO 10
  IF ~  CheckStatGT(Player1,15,CHR)
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56145 /* ~Мы должны атаковать сейчас, если мы хотим покончить с этой осадой. Вы хотите остаться здесь взаперти до конца того, что, я обещаю, будет с вашей прискорбно сокращённой жизнью?~ */ GOTO 11
  IF ~  CheckStatLT(Player1,16,CHR)
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56145 /* ~Мы должны атаковать сейчас, если мы хотим покончить с этой осадой. Вы хотите остаться здесь взаперти до конца того, что, я обещаю, будет с вашей прискорбно сокращённой жизнью?~ */ GOTO 9
  IF ~  CheckStatGT(Player1,15,STR)
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56146 /* ~Я герой Врат Балдура. Ты сделаешь так, как я говорю, или умрёшь от моей руки. Опусти проклятый мост.~ */ GOTO 11
  IF ~  CheckStatLT(Player1,16,STR)
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56146 /* ~Я герой Врат Балдура. Ты сделаешь так, как я говорю, или умрёшь от моей руки. Опусти проклятый мост.~ */ GOTO 13
END

IF ~~ THEN BEGIN 9 // from: 8.2 22.2 22.3
  SAY #56162 /* ~Если ты хочешь атаковать Освободительный поход, поговори с Кхалидом. Он тот, кто отдаёт приказы здесь. Я буду готова сражаться, когда он скомандует. Теперь прошу прощения, у меня есть ещё дела.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.0 22.0
  SAY #56163 /* ~Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.1 8.3 22.1 22.4
  SAY #37170 /* ~Хорошо, я опущу его. Но то, что случится дальше, останется на твоей совести, а не на моей.~ */
  IF ~~ THEN DO ~Unlock("drawbridge")
SetGlobal("bd_open_drawbridge","bd2000",1)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 7.0
  SAY #37171 /* ~Это ты так считаешь. Я не уверена. Если ты хочешь попытаться вести переговоры, тебе придется поговорить с Кхалидом. Он здесь отвечает за всё. А теперь прошу прощения, у меня еще дела.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 8.4 22.5
  SAY #37172 /* ~Мне всё равно, кто ты — ни одна нога крестоносца не вступит в Бриджфорт, пока дышу! Умри, псина!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",9)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 2.2 3.0 3.2 4.0
  SAY #37173 /* ~Надеюсь, правда на твоей стороне.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_mari_plot","global",1)
GlobalLT("bd_plot","global",240)
GlobalLT("bdridgefort_plot","global",9)
~ THEN BEGIN 15 // from:
  SAY #56272 /* ~И снова здравствуй.~ */
  IF ~~ THEN REPLY #56273 /* ~Расскажи мне, как работает механизм моста.~ */ GOTO 17
  IF ~~ THEN REPLY #56274 /* ~Просто прохожу мимо.~ */ GOTO 16
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56275 /* ~Опусти мост. Сейчас же.~ */ GOTO 8
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #56276 /* ~Продолжай в том же духе. Мы мало что ещё можем сделать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.0
  SAY #56277 /* ~Не ДОЛЖНО быть ничего трудного, как вставить ключ и повернуть колесо, но проклятая штука настолько ржавая и старая, что цепь частенько заедает. Она капризная.~ */
  IF ~  !Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56279 /* ~Могу я получить ключ, пожалуйста?~ */ GOTO 18
  IF ~  !Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56280 /* ~В этом-то и... проблема.~ */ GOTO 19
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56279 /* ~Могу я получить ключ, пожалуйста?~ */ DO ~AddJournalEntry(58036,QUEST)
~ GOTO 18
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56280 /* ~В этом-то и... проблема.~ */ DO ~AddJournalEntry(58036,QUEST)
~ GOTO 19
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56281 /* ~Тогда понятно. В таком случае, я думаю, что будет лучше тебе опустить для меня мост. Сейчас же.~ */ DO ~AddJournalEntry(58036,QUEST)
~ GOTO 8
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.2
  SAY #56282 /* ~Когда осада закончится, может быть, ты получишь его. Однако, на данный момент, он останется там, где он есть. Прошу прощения, я должна не спускать глаз с врага, а не болтать с тобой. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.1 17.3
  SAY #56283 /* ~Ты мне это говоришь. Но такова воля богов, не так ли? Что ты собираешься делать?~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #56284 /* ~А теперь прошу извинить меня, я должна следить за врагом, а не болтать с тобой. Всего хорошего.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_mari_plot","global",2)
GlobalLT("bd_plot","global",240)
GlobalLT("bdridgefort_plot","global",9)
~ THEN BEGIN 21 // from:
  SAY #56285 /* ~Во имя Девяти Адов, что ты делаешь?~ */
  IF ~~ THEN REPLY #56286 /* ~Решил узнать тут, смогу ли я управлять механизмом моста.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ GOTO 22
  IF ~~ THEN REPLY #56287 /* ~Ничего. Ничего. Я ничего не делаю.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ GOTO 23
  IF ~  Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56288 /* ~Опускаю мост.~ */ DO ~SetGlobal("bd_mari_plot","global",1)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.2
  SAY #56289 /* ~Не сможешь сделать это без ключа. Зачем тебе всё равно его опускать? Освободители убьют нас!~ */
  IF ~~ THEN REPLY #56292 /* ~Я не думаю, что это так, но я не склонен сейчас спорить по этому вопросу.~ */ GOTO 10
  IF ~  CheckStatGT(Player1,15,CHR)
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56294 /* ~Мы должны атаковать сейчас, если мы хотим покончить с этой осадой. Вы хотите остаться здесь взаперти до конца того, что, я обещаю, будет с вашей прискорбно сокращённой жизнью?~ */ GOTO 11
  IF ~  CheckStatLT(Player1,16,CHR)
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56294 /* ~Мы должны атаковать сейчас, если мы хотим покончить с этой осадой. Вы хотите остаться здесь взаперти до конца того, что, я обещаю, будет с вашей прискорбно сокращённой жизнью?~ */ GOTO 9
  IF ~  GlobalLT("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56294 /* ~Мы должны атаковать сейчас, если мы хотим покончить с этой осадой. Вы хотите остаться здесь взаперти до конца того, что, я обещаю, будет с вашей прискорбно сокращённой жизнью?~ */ GOTO 9
  IF ~  CheckStatGT(Player1,15,STR)
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56295 /* ~Я герой Врат Балдура. Ты будешь делать так, как я говорю, или умрёшь от моей руки. Опусти проклятый мост.~ */ GOTO 11
  IF ~  CheckStatLT(Player1,16,STR)
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #56295 /* ~Я герой Врат Балдура. Ты будешь делать так, как я говорю, или умрёшь от моей руки. Опусти проклятый мост.~ */ GOTO 13
END

IF ~~ THEN BEGIN 23 // from: 21.1
  SAY #56290 /* ~Отойди оттуда. Ты сломаешь проклятую вещь. Иди, отойди в сторону!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,1)
~ THEN BEGIN 24 // from:
  SAY #42534 /* ~Хуззах!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,2)
~ THEN BEGIN 25 // from:
  SAY #42535 /* ~Да здравствует спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,3)
~ THEN BEGIN 26 // from:
  SAY #42536 /* ~Спасите<PRO_SONDAUGHTER>! Спасите<PRO_SONDAUGHTER>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,4)
~ THEN BEGIN 27 // from:
  SAY #42537 /* ~Спасибо тебе за всё, что ты сделал<PRO_HIMHER> для нас.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,5)
~ THEN BEGIN 28 // from:
  SAY #42538 /* ~Отныне ты — спасите<PRO_SONDAUGHTER> Бриджфорта!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,6)
~ THEN BEGIN 29 // from:
  SAY #42539 /* ~Бриджфорт всё еще стоит! Крестовый поход будет разбит!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,7)
~ THEN BEGIN 30 // from:
  SAY #42540 /* ~Смерть Каэлар и ее прихвостням!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,8)
~ THEN BEGIN 31 // from:
  SAY #42541 /* ~Это был трудный бой, хорошо сражались.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
RandomNum(9,9)
~ THEN BEGIN 32 // from:
  SAY #42542 /* ~Отличная работа с крестовым походом. Они не даром зовут тебя «спасите<PRO_SONDAUGHTER>».~ */
  IF ~~ THEN EXIT
END
