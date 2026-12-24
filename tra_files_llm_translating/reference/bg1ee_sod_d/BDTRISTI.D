// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTRISTI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTRISTI~

IF ~  GlobalLT("bd_plot","global",400)
~ THEN BEGIN 0 // from:
  SAY #51230 /* ~Командир рыцарей Тристиан, к вашим услугам. Да принесёт вам победу Леди Стратегии.~ [BD51230] */
  IF ~~ THEN REPLY #51231 /* ~И вам того же.~ */ GOTO 1
  IF ~  Global("bd_symbol_fence","global",1)
HasItem("bdmisc23",Myself)
~ THEN REPLY #51232 /* ~Леди Стратегии - Красный Рыцарь, ведь так?~ */ GOTO 8
  IF ~  Global("bd_deneld_plot","bd4000",2)
Global("bd_deneld_tristian","bd4000",0)
~ THEN REPLY #51390 /* ~Вы служите Освободительному походу в качестве священника, да?~ */ GOTO 21
  IF ~  Global("bd_halasan_story","global",2)
Global("bd_tristian_halasan","locals",0)
~ THEN REPLY #51233 /* ~Тристиан, говоришь? Знаком ли ты с дозорной из Вотердипа по имени Халасан?~ */ GOTO 2
  IF ~~ THEN REPLY #51234 /* ~Да принесёт она победу нам всем.~ */ GOTO 1
  IF ~~ THEN REPLY #51235 /* ~Я не нуждаюсь в божественном благословении, чтобы одержать победу.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.4 0.5 7.1 8.2 9.3 12.2 13.1 17.0 17.1 17.2 17.3 18.6 18.7 18.8 19.3
  SAY #51236 /* ~Прошу прощения. У меня есть обязанности, которые я должен выполнить.~ [BD51236] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #51237 /* ~Почему ты спрашиваешь? Халасан здесь?~ [BD51237] */
  IF ~~ THEN REPLY #51238 /* ~Я слышал, что кто-то под этим именем находится во вражеском лагере.~ */ GOTO 4
  IF ~~ THEN REPLY #51239 /* ~Она в моём лагере, к югу отсюда.~ */ GOTO 3
  IF ~~ THEN REPLY #51240 /* ~Так ты её знаешь?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #51241 /* ~В ТВОЁМ лагере? Это значит, что ты не... Стража! Нарушитель!~ [BD51241] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.2
  SAY #51242 /* ~Мы с Алоизой Халасан выросли вместе. Я знал, что существует возможность, что она будет здесь, но... я надеялся, что это окажется не так.~ [BD51242] */
  IF ~~ THEN REPLY #51243 /* ~Возможно, тебе стоит пойти к ней. Попробуй поговорить с ней, пока тебя не отправили в бой.~ */ GOTO 5
  IF ~~ THEN REPLY #51244 /* ~Что произойдет, если ты столкнёшься с ней в бою?~ */ GOTO 6
  IF ~~ THEN REPLY #51245 /* ~Если бы надежды были драконами, мы все бы превратились в пепел. Если ты не хочешь столкнуться с ней на поле битвы, покинь это место сейчас-же.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.2
  SAY #51246 /* ~Нет. Я не могу покинуть свой пост, да это ничего и не изменит. Дело Сияющей Леди - праведное. Остальное не важно.~ [BD51246] */
  IF ~~ THEN DO ~SetGlobal("bd_tristian_halasan","locals",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #51247 /* ~Она будет сражаться максимально, как сможет, также как и я. Мы сделали свой выбор.~ [BD51247] */
  IF ~~ THEN DO ~SetGlobal("bd_tristian_halasan","locals",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.0 6.0
  SAY #51248 /* ~Я был бы признателен, если ты бы не затрагивал эту тему снова. Я могу ещё чем-нибудь помочь?~ [BD51248] */
  IF ~  Global("bd_symbol_fence","global",1)
~ THEN REPLY #51249 /* ~Ты упомянул Леди Стратегии. Это Красный Рыцарь, не так ли?~ */ GOTO 8
  IF ~~ THEN REPLY #51250 /* ~Ничем на данный момент.~ */ GOTO 1
END

IF ~~ THEN BEGIN 8 // from: 0.1 7.0
  SAY #51251 /* ~Так и есть. Красный Рыцарь наделяет нас тактическими знаниями в битве.~ [BD51251] */
  IF ~~ THEN REPLY #51252 /* ~Пожалуйста, поправь меня, если я ошибаюсь, но я слышал, что ты носишь изящно созданный священный символ.~ */ GOTO 9
  IF ~  PartyHasItem("bdmisc22")
~ THEN REPLY #51253 /* ~Тактическими знаниями, говоришь? Тогда я вызываю тебя на игру стратегическую игру.~ */ GOTO 10
  IF ~~ THEN REPLY #51254 /* ~Это всё, что я хотел узнать.~ */ GOTO 1
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #51255 /* ~Ты слышал об этом? Да, это правда. Этот символ очень дорог мне, подарок от старого друга, который вручил его мне, когда я присоединился к церкви.~ [BD51255] */
  IF ~  PartyHasItem("bdmisc22")
~ THEN REPLY #51256 /* ~Насколько ты уверен в благосклонности Красного Рыцаря? Ты готов поставить символ в стратегической игре?~ */ GOTO 10
  IF ~  PartyHasItem("bdmisc22")
~ THEN REPLY #51257 /* ~Я вызываю тебя на битву умов и тактики!~ */ GOTO 10
  IF ~  PartyHasItem("bdmisc22")
!Kit(Player1,Blackguard)
OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #51258 /* ~Во имя гроссмейстера Ленсборда я вызываю тебя на поединок.~ */ GOTO 11
  IF ~~ THEN REPLY #51259 /* ~Это всё, что я хотел узнать. Спасибо.~ */ GOTO 1
END

IF ~~ THEN BEGIN 10 // from: 8.1 9.0 9.1
  SAY #51260 /* ~Зачем мне принимать такой вызов?~ [BD51260] */
  IF ~~ THEN REPLY #51261 /* ~У меня есть доска Корониира, одна из лучших тактических игр, когда-либо созданных. Как лучше узнать её тонкости, кроме, как поиграть против преданного Красного Рыцаря?~ */ GOTO 11
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #51262 /* ~Если ты это не сделаешь, твоё безрассудство и отсутствие веры будут раскрыто всем.~ */ GOTO 11
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #51262 /* ~Если ты это не сделаешь, твоё безрассудство и отсутствие веры будут раскрыто всем.~ */ GOTO 13
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #51263 /* ~Чтобы скоротать время? Скучно ждать битвы.~ */ GOTO 11
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #51263 /* ~Чтобы скоротать время? Скучно ждать битвы.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 9.2 10.0 10.1 10.3
  SAY #51264 /* ~И каковы ставки, должен ли я принять этот вызов?~ [BD51264] */
  IF ~  PartyGoldGT(99)
~ THEN REPLY #51265 /* ~Твой святой символ против 100 золотых монет.~ */ DO ~SetGlobal("bd_tristian_wage","locals",1)
~ GOTO 12
  IF ~  PartyGoldGT(199)
~ THEN REPLY #51266 /* ~Твой святой символ против 200 золотых монет.~ */ DO ~SetGlobal("bd_tristian_wage","locals",2)
~ GOTO 14
  IF ~~ THEN REPLY #51267 /* ~Твой святой символ против моей репутации.~ */ DO ~SetGlobal("bd_tristian_wage","locals",3)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.2
  SAY #51268 /* ~Возмутительно. Я не собираюсь рисковать своим самым ценным достоянием, хотя, я вряд ли думаю, что мне грозить проиграть тебе его..~ [BD51268] */
  IF ~  PartyGoldGT(199)
~ THEN REPLY #51269 /* ~Тогда твой святой символ против 200 золотых монет.~ */ DO ~SetGlobal("bd_tristian_wage","locals",2)
~ GOTO 14
  IF ~  CheckStatLT(Player1,13,WIS)
~ THEN REPLY #58823 /* ~Твоя вера в Красного Рыцаря слаба. Я так и подозревал.~ */ GOTO 13
  IF ~~ THEN REPLY #51270 /* ~Я вернусь, когда у меня будет больше денег, чтобы сделать ставку.~ */ GOTO 1
END

IF ~~ THEN BEGIN 13 // from: 10.2 10.4 12.1
  SAY #51271 /* ~Если бы мы не воевали, я мог бы принять твой вызов. Я не собираюсь тратить время на легкомыслие в разгар конфликта.~ [BD51271] */
  IF ~  PartyGoldGT(199)
~ THEN REPLY #70417 /* ~Отлично. Твой святой символ против 200 золотых монет.~ */ DO ~SetGlobal("bd_tristian_wage","locals",2)
~ GOTO 14
  IF ~~ THEN REPLY #51270 /* ~Я вернусь, когда у меня будет больше денег, чтобы сделать ставку.~ */ GOTO 1
END

IF ~~ THEN BEGIN 14 // from: 11.1 12.0 13.0 19.0 19.1 19.2
  SAY #51272 /* ~Выкладывай доску. Против кого я буду играть?~ [BD51272] */
  IF ~  OR(2)
CheckStatGT(Player1,16,INT)
CheckStatGT(Player1,16,WIS)
~ THEN REPLY #51273 /* ~Меня.~ */ GOTO 15
  IF ~  CheckStatLT(Player1,17,INT)
CheckStatLT(Player1,17,WIS)
~ THEN REPLY #51273 /* ~Меня.~ */ GOTO 16
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #51274 /* ~Динахейр.~ */ DO ~SetGlobal("bd_tristian_vs_npc","locals",1)
~ EXTERN ~BDDYNAHJ~ 72
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN REPLY #51275 /* ~Эдвин.~ */ DO ~SetGlobal("bd_tristian_vs_npc","locals",1)
~ EXTERN ~BDEDWINJ~ 76
  IF ~  IsValidForPartyDialogue("neera")
~ THEN REPLY #51276 /* ~Нира.~ */ DO ~SetGlobal("bd_tristian_vs_npc","locals",1)
~ EXTERN ~BDNEERAJ~ 281
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #51280 /* ~Начнём.~ [BD51280] */
  IF ~~ THEN DO ~SetGlobal("bd_challenged_tristian","global",1)
FadeFromColor([10.0],0)
~ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #51280 /* ~Начнём.~ [BD51280] */
  IF ~~ THEN DO ~SetGlobal("bd_challenged_tristian","global",1)
FadeFromColor([10.0],0)
~ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 15.0
  SAY #51282 /* ~Ты превзошёл меня. В этот день Красный Рыцарь преподал мне суровый урок. Вот, святой символ теперь принадлежит тебе.~ [BD51282] */
  IF ~~ THEN REPLY #51283 /* ~Спасибо.~ */ DO ~SetGlobal("bd_symbol_fence","global",2)
GiveItem("bdmisc23",LastTalkedToBy)
AddJournalEntry(60273,QUEST)
~ GOTO 1
  IF ~  Global("bd_tristian_vs_npc","locals",0)
~ THEN REPLY #51284 /* ~Ты был довольно неплох. Я был просто лучше.~ */ DO ~SetGlobal("bd_symbol_fence","global",2)
GiveItem("bdmisc23",LastTalkedToBy)
AddJournalEntry(60273,QUEST)
~ GOTO 1
  IF ~  Global("bd_tristian_vs_npc","locals",0)
~ THEN REPLY #51285 /* ~Красный Рыцарь? Она тебя ничему не научила, глупец. Независимо какой урок ты получил от этого, получил от меня, ни от кого другого.~ */ DO ~SetGlobal("bd_symbol_fence","global",2)
GiveItem("bdmisc23",LastTalkedToBy)
AddJournalEntry(60273,QUEST)
~ GOTO 1
  IF ~  Global("bd_tristian_vs_npc","locals",1)
~ THEN REPLY #58824 /* ~Красный рыцарь? Она ничему тебя не научила, дурак. Какой бы урок ты ни извлёк из этого, ты получил его от нас, а не от кого-то другого.~ */ DO ~SetGlobal("bd_symbol_fence","global",2)
GiveItem("bdmisc23",LastTalkedToBy)
AddJournalEntry(60273,QUEST)
~ GOTO 1
END

IF ~~ THEN BEGIN 18 // from: 16.0
  SAY #51286 /* ~Ты проиграл игру. Благодарю за золото. Церковь найдёт ему хорошее применение.~ [BD51286] */
  IF ~  Global("bd_tristian_wage","locals",1)
~ THEN REPLY #51287 /* ~Красный Рыцарь нашёл достойного ученика в тебе, мой друг. Как насчёт реванша?~ */ DO ~TakePartyGold(100)
~ GOTO 19
  IF ~  Global("bd_tristian_wage","locals",2)
~ THEN REPLY #51287 /* ~Красный Рыцарь нашёл достойного ученика в тебе, мой друг. Как насчёт реванша?~ */ DO ~TakePartyGold(200)
~ GOTO 19
  IF ~  Global("bd_tristian_wage","locals",3)
~ THEN REPLY #51287 /* ~Красный Рыцарь нашёл достойного ученика в тебе, мой друг. Как насчёт реванша?~ */ GOTO 19
  IF ~  Global("bd_tristian_wage","locals",1)
~ THEN REPLY #51288 /* ~Я думаю, что ты жульничал.~ */ DO ~TakePartyGold(100)
~ GOTO 20
  IF ~  Global("bd_tristian_wage","locals",2)
~ THEN REPLY #51288 /* ~Я думаю, что ты жульничал.~ */ DO ~TakePartyGold(200)
~ GOTO 20
  IF ~  Global("bd_tristian_wage","locals",3)
~ THEN REPLY #51288 /* ~Я думаю, что ты жульничал.~ */ GOTO 20
  IF ~  Global("bd_tristian_wage","locals",1)
~ THEN REPLY #51289 /* ~Так тому и быть.~ */ DO ~TakePartyGold(100)
SetGlobal("bd_symbol_fence","global",3)
AddJournalEntry(60274,QUEST)
~ GOTO 1
  IF ~  Global("bd_tristian_wage","locals",2)
~ THEN REPLY #51289 /* ~Так тому и быть.~ */ DO ~TakePartyGold(200)
SetGlobal("bd_symbol_fence","global",3)
AddJournalEntry(60274,QUEST)
~ GOTO 1
  IF ~  Global("bd_tristian_wage","locals",3)
~ THEN REPLY #51289 /* ~Так тому и быть.~ */ DO ~SetGlobal("bd_symbol_fence","global",3)
AddJournalEntry(60274,QUEST)
~ GOTO 1
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.1 18.2
  SAY #51290 /* ~Те же ставки?~ [BD51290] */
  IF ~  Global("bd_tristian_wage","locals",1)
PartyGoldGT(99)
~ THEN REPLY #51291 /* ~Да.~ */ GOTO 14
  IF ~  Global("bd_tristian_wage","locals",2)
PartyGoldGT(199)
~ THEN REPLY #51291 /* ~Да.~ */ GOTO 14
  IF ~  Global("bd_tristian_wage","locals",3)
~ THEN REPLY #51291 /* ~Да.~ */ GOTO 14
  IF ~~ THEN REPLY #51292 /* ~Я вернусь, когда у меня появится немного денег, чтобы делать ставки.~ */ GOTO 1
END

IF ~~ THEN BEGIN 20 // from: 18.3 18.4 18.5
  SAY #51293 /* ~Я сделаю вид, что не слышал этого. А теперь убирайся. У меня есть обязанности, даже если их нет у тебя.~ [BD51293] */
  IF ~~ THEN DO ~SetGlobal("bd_symbol_fence","global",3)
AddJournalEntry(60274,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 0.2
  SAY #51394 /* ~Да. Красный Рыцарь - покровитель тактики и стратегии. Я помогаю координировать планирование и движение легионов Каэлар.~ [BD51394] */
  IF ~~ THEN REPLY #51395 /* ~Однако, вы служите ещё, как и целитель, верно?~ */ GOTO 22
  IF ~~ THEN REPLY #51396 /* ~Будут ли нужны такие вещи в Девяти Адах?~ */ GOTO 22
  IF ~~ THEN REPLY #51397 /* ~Что привело вас в Освободительный поход в первую очередь?~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1
  SAY #51398 /* ~У меня также есть целебная магия, но это не моё основное предназначение. Дьяволы Девяти Адов организованны и сильны. Потребуется всё наше мастерство, чтобы перехитрить их.~ [BD51398] */
  IF ~~ THEN REPLY #51399 /* ~Скажи мне, что привело вас на службу к Каэлар?~ */ GOTO 23
  IF ~~ THEN REPLY #51400 /* ~Вы действительно верите, что Каэлар сможет войти в Ад и как-то перехитрить дьяволов на их собственной территории?~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 21.2 22.0
  SAY #51401 /* ~Освободительный поход прошёл сквозь мою деревню и призвал меня. Сначала я сопротивлялся, но когда Каэлар объяснила свою миссию, я понял, что судьба свела меня с ней.~ [BD51401] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 22.1 23.0
  SAY #51402 /* ~Без эксперта в тактике, у нас не было бы и шанса в Аду. Каэлар доверилась мне, и я отвечу верой десятикратно. Она приведёт нас к победе.~ [BD51402] */
  IF ~~ THEN REPLY #51403 /* ~Более того, твоя вера вдохновляет меня.~ */ GOTO 26
  IF ~~ THEN REPLY #51404 /* ~Не похоже на то, что мы выживем.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.1
  SAY #51406 /* ~Имей веру, друг мой. Я верю, что Каэлар сможет созвать священный огонь с самого неба, чтобы сжечь извергов в прах. Каэлар позволит нам достичь успеха в этом. Теперь прошу извинить меня. Я должен вернуться к своим обязанностям.~ [BD51406] */
  IF ~~ THEN DO ~SetGlobal("bd_deneld_tristian","bd4000",1)
~ UNSOLVED_JOURNAL #58822 /* ~Понимание Освободительного похода

После того, как я поговорю с несколькими людьми в лагере об Освободительном походе, я могу вернуться к офицеру по морали Денелду.

Я поговорил с Тристианом, священником Красного Рыцаря. Призванный не по своей воле, когда Освободительный поход проходил через его деревню, теперь он, кажется, рад служить Каэлар. Он считает, что Красный Рыцарь направила его на путь Каэлар, так как Освободительный поход нуждается в планировании и стратегических умах.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.0
  SAY #51407 /* ~Я рад слышать это. Теперь прошу извинить меня. Я должен вернуться к своим обязанностям.~ [BD51407] */
  IF ~~ THEN DO ~SetGlobal("bd_deneld_tristian","bd4000",1)
~ UNSOLVED_JOURNAL #58822 /* ~Понимание Освободительного похода

После того, как я поговорю с несколькими людьми в лагере об Освободительном походе, я могу вернуться к офицеру по морали Денелду.

Я поговорил с Тристианом, священником Красного Рыцаря. Призванный не по своей воле, когда Освободительный поход проходил через его деревню, теперь он, кажется, рад служить Каэлар. Он считает, что Красный Рыцарь направила его на путь Каэлар, так как Освободительный поход нуждается в планировании и стратегических умах.~ */ EXIT
END
