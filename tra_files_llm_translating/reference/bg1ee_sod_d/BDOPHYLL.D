// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDOPHYLL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDOPHYLL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 33 20 10 even though they appear after this state */
~  AreaCheck("BD0116")
~ THEN BEGIN 0 // from:
  SAY #57376 /* ~О! <CHARNAME>! Эм, привет. Что привело тебя к дворцовой казне сегодня?~ */
  IF ~~ THEN REPLY #57377 /* ~Рад встрече, Офиллис. В скором времени я отправлюсь в путь, так что я хотел бы забрать свои деньги.~ */ DO ~SetGlobal("BD_MET_OPHYLLIS","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #57378 /* ~Да ладно тебе. Ты ведь знаешь для чего обычно приходят в сокровищницу?~ */ DO ~SetGlobal("BD_MET_OPHYLLIS","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #64851 /* ~Моё золото. Отдай его. Сейчас.~ */ DO ~SetGlobal("BD_MET_OPHYLLIS","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #57380 /* ~Ничего важного. ~ */ DO ~SetGlobal("BD_MET_OPHYLLIS","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #57381 /* ~Значит, ты, эм, ты хочешь свои деньги?~ */
  IF ~~ THEN REPLY #57382 /* ~Будь так любезен. ~ */ GOTO 2
  IF ~~ THEN REPLY #57383 /* ~Я не собираюсь его забирать, просто хочу взглянуть на него, посмотреть как оно поживает, хочу убедиться что ты знаешь, что я постоянно думаю о нём.~ */ GOTO 2
  IF ~~ THEN REPLY #57384 /* ~Кажется, я только что сказал<PRO_HIMHER> об этом.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 1.1 1.2
  SAY #57389 /* ~Да, ну видишь ли, дело вот в чём. Есть, эм, касательно твоего золота есть небольшая проблемка... Я, э-э, на данный момент у меня его нет.~ */
  IF ~~ THEN REPLY #57390 /* ~Меня это... беспокоит. Немало усилий ушло, чтобы обзавестись этим золотом. И это неоднократно чуть не стоило мне жизни, Офиллис.~ */ GOTO 4
  IF ~~ THEN REPLY #57391 /* ~Понятно. И когда же оно у тебя будет?~ */ GOTO 6
  IF ~~ THEN REPLY #57392 /* ~Что? Я оторву твою сопливую башку, мерзавец!~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #57393 /* ~Ох. Прекрасно, просто прекрасно. Что ж, тогда я ухожу. Наслаждайся оставшимся своим днём. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #57394 /* ~Я всё еще не понимаю как такое могло случиться. Пёс выигрывал каждый забег за... за последние пять десятидневок. Он должен был победить и на этот раз, с лёгкостью, но... кто же приносит своего домашнего кролика на собачий забег? Ну серьезно!~ */
  IF ~~ THEN REPLY #57395 /* ~Ты поставил ВСЁ моё золото на собачьи бега? ~ */ GOTO 5
  IF ~~ THEN REPLY #57396 /* ~Какой кошмар! Ты должен вернуть мои деньги. Немедленно!~ */ GOTO 6
  IF ~~ THEN REPLY #57397 /* ~Знаешь, сейчас я начну тебя убивать. Ты ведь понимаешь это, верно? ~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #57398 /* ~Честно говоря, я тоже поставил и всё своё золото на забег и проиграл.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.1 4.1 5.0
  SAY #57399 /* ~Скоро я достану твоё золото, очень скоро, клянусь. Пожалуйста не рассказывай об этом герцогу Белту. Я лишусь своей должности. ~ */
  IF ~~ THEN REPLY #57400 /* ~Я ничего не скажу Белту. Это сделаешь ты, сейчас же. Он должен знать о том, чем ты здесь занимаешься.~ */ GOTO 8
  IF ~~ THEN REPLY #57401 /* ~Ты можешь достать моё золото? И сколько тебе нужно времени на это? ~ */ GOTO 7
  IF ~~ THEN REPLY #57402 /* ~Глупец, сейчас ты лишишься чего-то большего, чем своей должности! ~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 2.2 4.2 6.1 6.2 8.0 8.2
  SAY #57403 /* ~Прошу, просто дай мне немножечко времени. Я всё тебе верну. Клянусь. Я... я прямо сейчас пойду и принесу тебе его, ладно? Да. Я пошёл. Я буду ждать тебя у дворца вместе с твоим золотом, раньше чем ты уйдёшь.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
AddJournalEntry(61580,QUEST)
SetGlobal("BD_OPHYLLIS_LEAVES","GLOBAL",1)
~ EXIT
  IF ~  !Alignment(Player1,MASK_GOOD)
~ THEN DO ~DialogueInterrupt(FALSE)
AddJournalEntry(61581,QUEST)
SetGlobal("BD_OPHYLlIS_LEAVES","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #57404 /* ~Ох нет, пожалуйста... не вынуждай меня делать это.~ */
  IF ~~ THEN REPLY #57405 /* ~Сколько тебе нужно времени, чтобы вернуть утраченное? ~ */ GOTO 7
  IF ~~ THEN REPLY #57406 /* ~Я рассчитываю, что так ты и сделаешь, это будет справедливо. ~ */ GOTO 9
  IF ~~ THEN REPLY #57407 /* ~Мне нужны мои деньги, Офиллис. Иди ищи их. ЖИВО. ~ */ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #57408 /* ~Ладно. Я расскажу герцогу Белту о том, что я наделал. Да, так будет правильно... очень правильно. Спасибо тебе, <CHARNAME>. Твоё милосердие не уступает твоей доброте. После разговора с ним, я схожу за твоими деньгами и буду ждать тебя у дворца. До свидания.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
AddJournalEntry(61582,QUEST)
SetGlobal("BD_OPHYLlIS_LEAVES","GLOBAL",1)
SetGlobal("BD_OPHYLLIS_BELT","GLOBAL",1)
~ EXIT
END

IF WEIGHT #0 ~  AreaCheck("BD0116")
Global("BD_ATTACKED_OPHYLLIS","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #57409 /* ~А-а! Нет, нет, прошу! Сжалься! ~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,GOODBUTRED)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 33 20 even though they appear after this state */
~  AreaCheck("BD0010")
~ THEN BEGIN 11 // from:
  SAY #57410 /* ~<CHARNAME>. А вот и ты. Я... рад встрече...~ */
  IF ~~ THEN REPLY #57411 /* ~Офиллис? Ты истекаешь кровью... что случилось?~ */ GOTO 13
  IF ~  Global("BD_OPHYLLIS_BELT","GLOBAL",1)
~ THEN REPLY #57412 /* ~Что с тобой, Офиллис? Я понимаю, ты пренебрёг своими обязанностями, но мне сложно поверить, что великий герцог Белт так жесток в своих мерах наказания. ~ */ GOTO 12
  IF ~~ THEN REPLY #57413 /* ~И я рад встрече. Мои деньги с тобой, и я могу забрать их?~ */ GOTO 15
  IF ~~ THEN REPLY #57414 /* ~Это может быстро измениться, если ты не принес мне мои деньги. ~ */ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #57415 /* ~Я... я еще не ходил к Белту.... Я хотел поскорее вернуть твоё золото...~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 11.0 12.0
  SAY #57416 /* ~Они были у меня, <CHARNAME>... У меня были твои деньги. ~ */
  IF ~~ THEN REPLY #57417 /* ~Забудь про деньги, Офиллис. Кто это сделал с тобой? ~ */ GOTO 16
  IF ~~ THEN REPLY #57418 /* ~«Были»? Не нравится мне это слово. ~ */ GOTO 14
  IF ~~ THEN REPLY #57419 /* ~Прекрасно. Отдай их мне. ~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #57420 /* ~Мои страдания заставляют тебя страдать? Хе-хе, ох, не смейся... лучше сейчас не смеяться. Рёбра... кажется у меня сломаны рёбра...~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 11.2 11.3 13.2 14.0
  SAY #57421 /* ~У меня было... было твоё золото. Я сказал, что добуду его, и *кашляет* я сделал это. Но п-прежде, чем я смог донести его тебе, на меня напали... напали бандиты.~ */
  IF ~~ THEN REPLY #57422 /* ~Где это случилось? Можешь что-нибудь сказать про этих бандитов? ~ */ GOTO 16
  IF ~~ THEN REPLY #57423 /* ~Да, да, конечно. По-другому и не могло быть.~ */ GOTO 16
  IF ~~ THEN REPLY #57424 /* ~Ты ошибся, когда не умер там, Офиллис. От моих рук ты пострадаешь намного больше, чем от их. ~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 13.0 15.0 15.1 15.2
  SAY #57425 /* ~Они беженцы, бежавшие от освободительного похода. Я слышал как одна из них... сказала, что они собираются вернуться в «Три старых бочонка», чтобы... о боги, как же больно, очень, очень больно... чтобы потратить это золото.~ */
  IF ~~ THEN REPLY #57426 /* ~«Три старых бочонка»? Тогда начну поиски оттуда. А ты иди во дворец и разыщи лекаря. На улицах небезопасно, особенно в твоём состоянии.~ */ DO ~SetGlobal("BD_OPHYLLIS_KEGS","GLOBAL",1)
~ GOTO 18
  IF ~~ THEN REPLY #57427 /* ~Похоже, придётся нанести визит в «Три старых бочонка». ~ */ DO ~SetGlobal("BD_OPHYLLIS_KEGS","GLOBAL",1)
~ GOTO 19
  IF ~~ THEN REPLY #57428 /* ~Ты думаешь, это боль? Я покажу тебе, что такое настоящая боль, которую ты и представить себе не можешь, жалкий вор! ~ */ DO ~SetGlobal("BD_OPHYLLIS_KEGS","GLOBAL",1)
~ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.2
  SAY #57429 /* ~Пощади... прощу тебя, <CHARNAME>, сжалься. Я всё верну. Клянусь. Просто... просто нужно ещё немного... немножечко больше времени... Пожалуйста...~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
AddJournalEntry(61584,QUEST)
SetGlobal("BD_OPHYLlIS_LEAVES","GLOBAL",2)
Wait(4)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.0
  SAY #57430 /* ~У тебя доброе сердце. Б-благодарю тебя. Я всё верну. К-клянусь. Просто... просто нужно ещё немного... немножечко больше времени... И выздоровления. Прошу прощения.~ */
  IF ~~ THEN DO ~AddJournalEntry(61583,QUEST)
DialogueInterrupt(FALSE)
SetGlobal("BD_OPHYLlIS_LEAVES","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.1
  SAY #57431 /* ~<CHARNAME>, ты... *гх-х!*... знай, что я всё верну. К-клянусь. Просто... просто нужно ещё немного... немножечко больше времени... И здоровья. Пожалуйста, прости меня...~ */
  IF ~~ THEN DO ~AddJournalEntry(61583,QUEST)
DialogueInterrupt(FALSE)
SetGlobal("BD_OPHYLlIS_LEAVES","GLOBAL",2)
~ EXIT
END

IF WEIGHT #1 ~  AreaCheck("BD0010")
Global("BD_ATTACKED_OPHYLLIS","GLOBAL",1)
~ THEN BEGIN 20 // from:
  SAY #57432 /* ~Нет! Пощади, прошу тебя! Это не моя вина! Не моя! ~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,GOODBUTRED)
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 33 even though they appear after this state */
~  OR(2)
AreaCheck("BD1000")
AreaCheck("BD7100")
~ THEN BEGIN 21 // from:
  SAY #57498 /* ~Эй, там! Слава богам, я думал, что никогда вас не догоню.~ */
  IF ~~ THEN REPLY #57499 /* ~Офиллис? Что ты тут делаешь?~ */ GOTO 22
  IF ~~ THEN REPLY #57500 /* ~И был не прав. Просто шокирующий поворот событий.~ */ GOTO 25
  IF ~~ THEN REPLY #57501 /* ~Я никогда не считал тебя самоубийцей. Я полагаю, ты здесь с моими деньгами.~ */ GOTO 25
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #57502 /* ~Выполняю мой долг перед вами.~ */
  IF ~~ THEN REPLY #57503 /* ~Я ценю это, друг мой, но не стоило этого делать. Я пока неплохо обхожусь без золота, которое ты потерял.~ */ GOTO 23
  IF ~~ THEN REPLY #57504 /* ~Ты принёс моё золото?~ */ GOTO 25
  IF ~~ THEN REPLY #57505 /* ~Ты, возможно, только что спас свою жизнь, Офиллис. Давай сюда золото.~ */ GOTO 26
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #57506 /* ~Но я потерял его, и это меня преследует, <CHARNAME>. Это преследует меня. Я погашу свой долг, я клянусь. И сегодня будет первый шаг на этом пути, чтобы вернуть то, что ваше по праву.~ */
  IF ~~ THEN GOTO 27
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 327
END

IF ~~ THEN BEGIN 24 // from:
  SAY #57508 /* ~Ну, так сказать, я нашёл золото, и довольно большое его количество, но настоящие монеты трудно найти. У ремесленника по имени Фоксли всё же было вот это.~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 328
END

IF ~~ THEN BEGIN 25 // from: 21.1 21.2 22.1
  SAY #57510 /* ~Ну, я ПЫТАЮСЬ погасить свой долг перед вами. У меня есть немного золота - ещё не всё, что я вам должен, но я найду его всё, клянусь.~ */
  IF ~~ THEN REPLY #57511 /* ~Успокойся, Офиллис. Я рад получить любое возвращённое тобой золото, независимо от количества. Я ценю усилия, которые ты приложил, чтобы проделать весь этот путь. Искренне.~ */ GOTO 26
  IF ~~ THEN REPLY #57512 /* ~Каждая крупица имеет значение. Как ты раздобыл это золото? Надеюсь, ничего предосудительного. Хотя и слишком мало, чтобы заботиться о предосудительности.~ */ GOTO 27
  IF ~~ THEN REPLY #57513 /* ~Я возьму каждую золотую монету которую получу от тебя. Дай сюда прямо сейчас.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 22.2 25.0 25.2
  SAY #57514 /* ~Да, это довольно большой кусок золота. Я пытался найти кого-то, кто предложил бы мне справедливый обмен на деньги, но безуспешно. Я мог бы его расплавить, но это заняло бы, не знаю сколько времени.~ */
  IF ~~ THEN REPLY #57515 /* ~Расплавить? Что расплавить? Я не понимаю.~ */ GOTO 27
  IF ~~ THEN REPLY #57516 /* ~Ты хочешь отдать мне не деньги? А что тогда?~ */ GOTO 27
  IF ~~ THEN REPLY #57517 /* ~Доберись до сути, Офиллис, или я возьму меч, и сам до неё доберусь.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 23.0 25.1 26.0 26.1 26.2
  SAY #57518 /* ~Ну, как я уже сказал, я искал золото, и довольно большое его количество, но настоящие монеты трудно найти по понятным причинам, а ремесленник по имени Фоксли был готов предложить мне это.~ */
  IF ~~ THEN REPLY #57519 /* ~И что же именно?~ */ GOTO 28
  IF ~~ THEN REPLY #57520 /* ~Это мой бюст.~ */ GOTO 28
  IF ~~ THEN REPLY #57521 /* ~Я плохо разбираюсь в искусстве, но я знаю, что мне нравится. Как правило, мне нравится моё лицо. Но на нём нет шва облоя по всей длине носа, как на этом бюсте.~ */ GOTO 29
  IF ~~ THEN REPLY #57522 /* ~Тебе лучше уйти, Офиллис.~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 27.0 27.1
  SAY #57523 /* ~Золотой бюст вашей персоны. Хорош, а? Фоксли разбогател, продавая такие торговцам и дворянам, освобождённым от Железного Трона (между нами - подмешивая в них медь и бронзу), но этот - из чистого золота. И он ваш.~ */
  IF ~~ THEN REPLY #57524 /* ~Я ценю твои усилия, Офиллис. Считай, что твой долг мне погашен.~ */ GOTO 31
  IF ~~ THEN REPLY #57525 /* ~И что, Девять Адов, я должен делать с золотым бюстом себя?~ */ GOTO 29
  IF ~~ THEN REPLY #57526 /* ~Тебе лучше уйти сейчас, Офиллис.~ */ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 27.2 27.3 28.1
  SAY #57527 /* ~Ну, это золото, верно? И я потерял изрядное количество вашего золота, поэтому я подумал, что это, ну вроде как, каким-то образом хоть частично компенсирует это.~ */
  IF ~~ THEN REPLY #57528 /* ~Мне нравится это, Офиллис. Для меня ЭТО дороже любых золотых монет. Считай, что твой долг погашен, мой друг.~ */ GOTO 31
  IF ~~ THEN REPLY #57529 /* ~Это покроет проценты по твоему долгу. А теперь убирайся с глаз и не показывайся, пока у тебя не будет всего моего состояния в форме, более полезной, чем этот жалкий кусок металла!~ */ GOTO 30
  IF ~~ THEN REPLY #57530 /* ~УЙДИ, ОФИЛЛИС.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 28.2 29.1 29.2
  SAY #57531 /* ~Вы, кажется, расстроены. Вы расстроены? Я подумал, ну, я знаю, что это не идеально, но это золото, в конце концов, и - я ухожу. Я просто пойду. Когда вы вернётесь во Врата Балдура, у меня будут ваши деньги, клянусь. Я обещаю. Прощайте. Э-э. Да. Вот и всё.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
GiveItemCreate("bdmisc57",LastTalkedToBy,0,0,0)
AddJournalEntry(61589,QUEST)
SetGlobal("BD_BD7100_OPHYLLIS","GLOBAL",1)
SetGlobal("BD_OPHYLlIS_LEAVES","GLOBAL",3)
~ EXIT
  IF ~  AreaCheck("BD1000")
~ THEN DO ~DialogueInterrupt(FALSE)
GiveItemCreate("bdmisc57",LastTalkedToBy,0,0,0)
AddJournalEntry(61589,QUEST)
SetGlobal("BD_BD1000_OPHYLLIS","GLOBAL",1)
SetGlobal("BD_OPHYLlIS_LEAVES","GLOBAL",4)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 28.0 29.0
  SAY #57532 /* ~О, нет, нет, нет. Я не могу этого сделать. Я подвёл вас, и я подвёл Великого Герцога Белта. Я не успокоюсь до тех пор, пока не исправлю свою ошибку. Я сейчас пойду.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #57533 /* ~К тому времени, когда вы вернётесь во Врата Балдура, у меня будут ваши деньги, даже раньше. Вы можете положить это в банк, что теперь, когда я думаю об этом, кажется, было бы лучшей идеей, чем таскать это с собой... Так что да. Я ухожу. Прощайте.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
GiveItemCreate("bdmisc57",LastTalkedToBy,0,0,0)
AddJournalEntry(61588,QUEST)
SetGlobal("BD_BD7100_OPHYLLIS","GLOBAL",1)
SetGlobal("BD_OPHYLlIS_LEAVES","GLOBAL",3)
~ EXIT
  IF ~  AreaCheck("BD1000")
~ THEN DO ~DialogueInterrupt(FALSE)
GiveItemCreate("bdmisc57",LastTalkedToBy,0,0,0)
AddJournalEntry(61588,QUEST)
SetGlobal("BD_BD1000_OPHYLLIS","GLOBAL",1)
SetGlobal("BD_OPHYLlIS_LEAVES","GLOBAL",4)
~ EXIT
END

IF WEIGHT #2 ~  OR(2)
AreaCheck("BD1000")
AreaCheck("BD7100")
Global("BD_ATTACKED_OPHYLLIS","GLOBAL",1)
~ THEN BEGIN 33 // from:
  SAY #57534 /* ~A! Нет, пожалуйста, я пытаюсь расплатиться, я клянусь! Пожалуйста, просто дайте мне шанс. ПОЖАЛУЙСТА!~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,GOODBUTRED)
~ EXIT
END

IF WEIGHT #6 ~  AreaCheck("BD3000")
~ THEN BEGIN 34 // from:
  SAY #57539 /* ~О, хвала богам, я нашёл тебя. Я... я не думаю, что у меня осталось много времени в этом... этом мире...~ */
  IF ~~ THEN REPLY #57540 /* ~Не двигайся, Офиллис. Тебе нужно лечение.~ */ GOTO 36
  IF ~~ THEN REPLY #57541 /* ~Вероятно, ты прав. У тебя меч в груди.~ */ GOTO 35
  IF ~~ THEN REPLY #57542 /* ~Зачем ты здесь, Офиллис? Ты принёс моё золото?~ */ GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 34.1
  SAY #57543 /* ~Некоторые сундуки отлично себя чувствуют с мечами внутри, но... боюсь, мой не один из них. Ха-ха-ха... о... нет, нет-нет.. это больно... это совсем не хорошо... Но я здесь не поэтому...~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 34.0 34.2 35.0
  SAY #57544 /* ~Оно у меня было, <CHARNAME>. У меня были все твои деньги, но на меня напали... напали освободители. Они забрали золото, всё золото...~ */
  IF ~~ THEN DO ~SetGlobal("BD_OPHYLIS_HAD_GOLD","GLOBAL",1)
~ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #57545 /* ~Всё, что я могу тебе дать... этот меч, который я раздобыл в атаке нападавших...~ */
  IF ~  !PartyHasItem("POTN08")
!PartyHasItem("POTN17")
!PartyHasItem("POTN52")
NextTriggerObject(Player1)
!HaveSpell(CLERIC_CURE_LIGHT_WOUNDS)
NextTriggerObject(Player1)
!HaveSpell(CLERIC_CURE_MEDIUM_WOUNDS)
NextTriggerObject(Player1)
!HaveSpell(CLERIC_CURE_SERIOUS_WOUNDS)
NextTriggerObject(Player1)
!HaveSpell(CLERIC_CURE_CRITICAL_WOUNDS)
NextTriggerObject(Player1)
!HaveSpell(CLERIC_HEAL)
NextTriggerObject(Player1)
!HaveSpell(CLERIC_MASS_CURE)
NextTriggerObject(Player1)
!HaveSpell(CLERIC_NEUTRALIZE_POISON)
NextTriggerObject(Player1)
!HaveSpell(CLERIC_AID)
NextTriggerObject(Player1)
!HaveSpellRES("SPIN101")
NextTriggerObject(Player1)
!HaveSpell(PALADIN_LAY_ON_HANDS)
!IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Glint")
!IsValidForPartyDialogue("Viconia")
~ THEN REPLY #57546 /* ~Сейчас это не важно. Нам надо найти кого-то, кто бы исцелил тебя.~ */ GOTO 38
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN REPLY #57548 /* ~Не волнуйся об этом. Не двигайся. Дай мне исцелить тебя.~ */ EXTERN ~BDVICONJ~ 153
  IF ~  OR(15)
PartyHasItem("POTN08")
PartyHasItem("POTN17")
PartyHasItem("POTN52")
NextTriggerObject(Player1)
HaveSpell(CLERIC_CURE_LIGHT_WOUNDS)
NextTriggerObject(Player1)
HaveSpell(CLERIC_CURE_MEDIUM_WOUNDS)
NextTriggerObject(Player1)
HaveSpell(CLERIC_CURE_SERIOUS_WOUNDS)
NextTriggerObject(Player1)
HaveSpell(CLERIC_CURE_CRITICAL_WOUNDS)
NextTriggerObject(Player1)
HaveSpell(CLERIC_HEAL)
NextTriggerObject(Player1)
HaveSpell(CLERIC_MASS_CURE)
NextTriggerObject(Player1)
HaveSpell(CLERIC_NEUTRALIZE_POISON)
NextTriggerObject(Player1)
HaveSpell(CLERIC_AID)
NextTriggerObject(Player1)
HaveSpellRES("SPIN101")
NextTriggerObject(Player1)
HaveSpell(PALADIN_LAY_ON_HANDS)
IsValidForPartyDialogue("Jaheira")
IsValidForPartyDialogue("Glint")
!IsValidForPartyDialogue("Viconia")
~ THEN REPLY #57548 /* ~Не волнуйся об этом. Не двигайся. Дай мне исцелить тебя.~ */ GOTO 38
  IF ~~ THEN REPLY #57550 /* ~Ты о мече, что торчит в твоей груди? Я думаю, лучше оставить его там, где есть, пока мы не найдём способ тебя исцелить.~ */ GOTO 38
  IF ~~ THEN REPLY #57551 /* ~Я бы предпочёл свое золото, но я возьму то, что есть.~ */ GOTO 39
END

IF ~~ THEN BEGIN 38 // from: 37.0 37.2 37.3
  SAY #57552 /* ~Слишком... поздно для исцеления. Извини, <CHARNAME>, я пытался, но... если ты хочешь получить своё золото... Нее-ет! Тебе надо найти освободителей, которые его забрали. Здесь и сейчас...~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 37.4 38.0
  SAY #57553 /* ~А-А-Ах!~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #57554 /* ~Меч твой... П-пусть боги улыбнутся тебе, герой Врат Балдура... Э-э-эх...~ */
  IF ~~ THEN DO ~Kill(Myself)
AddJournalEntry(61591,QUEST_DONE)
~ EXIT
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN DO ~Kill(Myself)
~ EXTERN ~BDGLINTJ~ 226
END
