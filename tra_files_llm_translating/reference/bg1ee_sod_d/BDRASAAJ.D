// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDRASAAJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDRASAAJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #45935 /* ~Это вряд ли бессмысленно. Это заслуженное признание добра <CHARNAME> спасшей от город от гибели железного кризиса Саревока.~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 14
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46066 /* ~Имеет ли значение, как она здесь оказалась, <CHARNAME>? Важно то, что её надо вызволить из этого места.~ */
  IF ~~ THEN EXTERN ~BDCHILD~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46124 /* ~Позволь мне пройти мимо тебя, почтенный отец, и я восстановлю покой в твоем месте сна. Клянусь тебе в этом именем Селуны.~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 13
END

IF ~~ THEN BEGIN 3 // from:
  SAY #46141 /* ~Зло порождает зло. Нельзя убивать без последствий.~ */
  IF ~  IsValidForPartyDialogue("MONTARON")
~ THEN REPLY #46142 /* ~Зло порождает зло. Корлаз служила Саревоку. Она была злой, и как и его - её следовало уничтожить.~ */ EXTERN ~BDMONTAJ~ 3
  IF ~  !IsValidForPartyDialogue("MONTARON")
~ THEN REPLY #46142 /* ~Зло порождает зло. Корлаз служила Саревоку. Она была злой, и как и его - её следовало уничтожить.~ */ EXTERN ~BDAJANTJ~ 4
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #46143 /* ~Дало то, что враг мёртв. Я смогу это пережить.~ */ EXTERN ~BDMINSCJ~ 6
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #46143 /* ~Дало то, что враг мёртв. Я смогу это пережить.~ */ EXTERN ~BDAJANTJ~ 4
  IF ~~ THEN REPLY #46144 /* ~Я вот тоже думаю, зачем я это сделал?~ */ EXTERN ~BDAJANTJ~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #46196 /* ~Это не Имоен - это допельгангер!~ */
  IF ~~ THEN DO ~AddJournalEntry(59574,QUEST_DONE)
ActionOverride("bdimoedo",ChangeAnimation("bddoppgr"))
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #58175 /* ~Население Побережья Меча - по большей части, доброе и богобоязненное. Как такое возможно, что Каэлар отворачивает их от истины?~ [BD58175] */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 19
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 1
END

IF ~~ THEN BEGIN 6 // from:
  SAY #58178 /* ~Миледи, пожалуйста. У нас здесь одно общее дело.~ [BD58178] */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 24
END

IF ~~ THEN BEGIN 7 // from:
  SAY #42216 /* ~Хефернаан. Я много раз слышал это имя от тех, кто нашел убежище в залах Железного Трона.~ [BD42216] */
  IF ~~ THEN EXTERN ~BDEDWIN~ 48
END

IF ~~ THEN BEGIN 8 // from:
  SAY #42268 /* ~Не думаю, что это месть движет Красным Волшебником. Разве что вопрос не касается его выживания.~ [BD42268] */
  IF ~~ THEN EXTERN ~BDEDWINJ~ 55
END

IF ~~ THEN BEGIN 9 // from:
  SAY #60742 /* ~Ты слишком зачерствел, друг мой. Я не понаслышке знаю о страданиях города. Не стоит так легкомысленно растрачивать человеческие жизни.~ [BD60742] */
  IF ~~ THEN EXTERN ~BDFSCOUT~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #35693 /* ~Будь начеку, <PRO_BROTHERSISTER>. Это может быть ловушка.~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 30
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~BDEDWINJ~ 4
END

IF ~~ THEN BEGIN 11 // from:
  SAY #35712 /* ~Твой враг очень близко, <CHARNAME>... но в то же время она может быть в тысяче миль отсюда.~ [BD35712] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 6
END

IF ~~ THEN BEGIN 12 // from:
  SAY #35755 /* ~Не воспринимай это так легкомысленно, <CHARNAME>. Каэлар, кажется, верит в праведность своего дела. Она не остановится пока не умрет. А, может, не остановится вообще.~ [BD35755] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 38
END

IF ~~ THEN BEGIN 13 // from:
  SAY #42694 /* ~Не знаю, хорошая ли это идея, <PRO_BROTHERSISTER>...~ [BD42694] */
  IF ~~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",2)
Unlock("Cages_Left")
OpenDoor("Cages_Left")
ActionOverride("dorn",StartDialogNoSet(Player1))
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #42533 /* ~Лучше оставить полуорка там, где он есть. У освободителей могли быть веские причины держать его в клетке.~ [BD42533] */
  IF ~~ THEN EXTERN ~BDDORN~ 20
END

IF ~~ THEN BEGIN 15 // from:
  SAY #42754 /* ~Они считают, что исполняют волю богов. ВСЕХ богов.~ [BD42754] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 20
END

IF ~~ THEN BEGIN 16 // from:
  SAY #64260 /* ~Это не очень благородный поступок - убить беспомощных заключённых.~ [BD64260] */
  IF ~~ THEN EXTERN ~BDKHARMY~ 7
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN EXTERN ~BDDORNJ~ 4
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT6","BD0114",1)
~ THEN BEGIN 17 // from:
  SAY #47212 /* ~Этот звук... Это не паук.~ [BD47212] */
  IF ~~ THEN DO ~SetGlobal("BD_POINT6","BD0114",2)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #47318 /* ~Что бы ни убило этих гоблинов, мало что оставило, чтобы использовать.~ [BD47318] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 21
END

IF ~~ THEN BEGIN 19 // from:
  SAY #50819 /* ~В монастыре мы шутили. «Зачем цыплёнок пересёк дорогу? Чтобы искупаться в свете Селуны, который светил на той стороне дороги!» Возможно, тебе стоило быть там.~ [BD50819] */
  IF ~~ THEN EXTERN ~BDDOGW01~ 6
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 59
END

IF ~~ THEN BEGIN 20 // from:
  SAY #57960 /* ~Всегда сначала стоит поискать мирное решение.~ [BD57960] */
  IF ~~ THEN EXTERN ~BDKHALID~ 42
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 76
END

IF ~~ THEN BEGIN 21 // from:
  SAY #56271 /* ~Ах, если бы я мог отрастить крылья и подняться в мир Лунной Девы. Возможно, когда-нибудь...~ [BD56271] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #37254 /* ~Ты не можешь бороться против зла злом, <CHARNAME>.~ [BD37254] */
  IF ~~ THEN EXTERN ~BDKHALIJ~ 34
END

IF ~~ THEN BEGIN 23 // from:
  SAY #46596 /* ~Вы не хотите этого делать, миледи. Освободительный поход Каэлар - это глупость. Она приведёт своих последователей к гибели. И ещё вопрос в том, сколько других они заберут с собой.~ [BD46596] */
  IF ~~ THEN EXTERN ~BDELANDR~ 8
END

IF ~~ THEN BEGIN 24 // from:
  SAY #46687 /* ~Это достойный совет, применимый практически во всех обстоятельствах.~ [BD46687] */
  IF ~  TimeOfDay(DAY)
~ THEN EXTERN ~BDELANDR~ 19
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc208a",FALSE)
~ EXIT
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 6
END

IF ~~ THEN BEGIN 25 // from:
  SAY #46689 /* ~Поистине, самое сильное использование этой силы - в служении другим.~ [BD46689] */
  IF ~~ THEN EXTERN ~BDDORNJ~ 7
END

IF ~~ THEN BEGIN 26 // from:
  SAY #49509 /* ~Не стоит быть таким бессердечным, <CHARNAME>. Мальчик голоден. Мне знакомо это больше, чем слишком хорошо.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 4
END

IF ~~ THEN BEGIN 27 // from:
  SAY #49666 /* ~Рендимонк? Вот это... имя.~ [BD49666] */
  IF ~~ THEN DO ~SetGlobal("BD_RANDYMONK_NAME","GLOBAL",1)
~ EXTERN ~BDGLINTJ~ 11
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN DO ~SetGlobal("BD_RANDYMONK_NAME","GLOBAL",1)
~ EXTERN ~BDVICONJ~ 13
END

IF ~~ THEN BEGIN 28 // from:
  SAY #49669 /* ~Нет. Совсем нисколько. Это просто... странное имя. Вот и всё.~ [BD49669] */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 11
END

IF ~~ THEN BEGIN 29 // from:
  SAY #49775 /* ~Это имя, мне от него становится... неудобно.~ [BD49775] */
  IF ~~ THEN EXTERN ~BDHOACH~ 31
END

IF ~~ THEN BEGIN 30 // from:
  SAY #47529 /* ~Мы узнаем правду, не бойся.~ [BD47529] */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 18
END

IF ~~ THEN BEGIN 31 // from:
  SAY #47691 /* ~Он имеет в виду следопыта, обвиняемого в предательстве Освободительного похода. Их командир, Леопас, поручил тебе определить обоснованность этих обвинений, помнишь?~ [BD47691] */
  IF ~~ THEN EXTERN ~BDDELTON~ 3
END

IF ~~ THEN BEGIN 32 // from:
  SAY #62129 /* ~Не так трудно найти воздух посвежее, чем этот.~ [BD62132] */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 34
END

IF ~~ THEN BEGIN 33 // from:
  SAY #51193 /* ~Тебе не следует давать слово, если не намерен его сдержать.~ [BD51193] */
  IF ~~ THEN EXTERN ~BDDREON~ 2
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 80
END

IF ~~ THEN BEGIN 34 // from:
  SAY #37530 /* ~Руководитель должен поддерживать свои войска, если он хочет, чтобы войска поддерживали его.~ [BD37530] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 26
END

IF ~~ THEN BEGIN 35 // from:
  SAY #37569 /* ~Милосердие — не слабость, друг Дорн.~ */
  IF ~~ THEN EXTERN ~BDDORNJ~ 43
END

IF ~~ THEN BEGIN 36 // from:
  SAY #60941 /* ~Хорошо сказано, мой друг. Если мы опустимся так же низко, чем мы лучше нашего врага?~ [BD60941] */
  IF ~~ THEN EXTERN ~BDDELANC~ 25
END

IF ~~ THEN BEGIN 37 // from:
  SAY #43977 /* ~Осторожно, <CHARNAME>. Ски Сильвершилд, может быть... сложный человек, но она не сделала ничего такого, чтобы заслужить такое неуважение.~ [BD43977] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 36
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN EXTERN ~BDDORNJ~ 45
END

IF ~~ THEN BEGIN 38 // from:
  SAY #37619 /* ~У тебя совсем нет чувств, <CHARNAME>. Молодая леди явно сбита с толку.~ [BD37619] */
  IF ~~ THEN EXTERN ~BDBENCE~ 41
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 90
END

IF ~~ THEN BEGIN 39 // from:
  SAY #58600 /* ~Поверьте нам, мы здесь, чтобы спасти жизни.~ [BD58600] */
  IF ~~ THEN EXTERN ~BDDSSEN~ 5
  IF ~  OR(2)
CheckStatGT(Player1,15,STR)
CheckStatGT(Player1,15,CON)
~ THEN EXTERN ~BDDSSEN~ 12
END

IF ~~ THEN BEGIN 40 // from:
  SAY #37853 /* ~Если ты жаждешь крови, то приготовься пролить свою.~ [BD37853] */
  IF ~~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
ActionOverride("bdhepher",GlobalShout(125))
~ EXIT
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 51
END

IF ~~ THEN BEGIN 41 // from:
  SAY #44209 /* ~Мы найдём Сияющую Леди и свершим правосудие.~ [BD44209] */
  IF ~~ THEN EXIT
  IF ~  Global("bd_mdd1247_journal","bd4000",0)
~ THEN DO ~SetGlobal("bd_mdd1247_journal","bd4000",1)
AddJournalEntry(66147,QUEST)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 175
END

IF ~~ THEN BEGIN 42 // from:
  SAY #38517 /* ~Мудро ли шутить над подобными вещами, <PRO_BROTHERSISTER>?~ [BD38517] */
  IF ~~ THEN EXTERN ~BDDELANC~ 73
END

IF ~~ THEN BEGIN 43 // from:
  SAY #38754 /* ~Селуне... Пусть твой свет не покинет меня даже в этом мрачном месте...~ [BD38754] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 44 // from:
  SAY #39813 /* ~Я рад, что ты так думаешь, <PRO_BROTHERSISTER>. Признаюсь, у меня есть опасения насчет игры с дьяволом...~ [BD39813] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 30
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 31
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 32
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 33
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 45 // from:
  SAY #38998 /* ~Берегись, <PRO_BROTHERSISTER>. Те, кто вступают в сделку с дьяволами, сами таковыми становятся.~ [BD38998] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~~ THEN BEGIN 46 // from:
  SAY #39015 /* ~Это ужасно, <PRO_BROTHERSISTER>. Не позволяй дьяволу забрать его.~ [BD39015] */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 38
END

IF ~  Global("BD_Sacrifice_Rasaad","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 47 // from:
  SAY #39030 /* ~В будущем, предупреждай заранее, что меня можно принести в жертву дьявольскому существу, <CHARNAME>.~ [BD39030] */
  IF ~  !Global("bd_thrix_mark_rasaad","global",1)
~ THEN REPLY #39031 /* ~Я действовал<PRO_HIMHER> поспешно, и при этом рисковал<PRO_HIMHER> твоей жизнью. Прости меня, Расаад.~ */ DO ~SetGlobal("BD_Sacrifice_Rasaad","bd4500",3)
~ GOTO 48
  IF ~  Global("bd_thrix_mark_rasaad","global",1)
~ THEN REPLY #39031 /* ~Я действовал<PRO_HIMHER> поспешно, и при этом рисковал<PRO_HIMHER> твоей жизнью. Прости меня, Расаад.~ */ DO ~SetGlobal("BD_Sacrifice_Rasaad","bd4500",3)
~ GOTO 51
  IF ~  !Global("bd_thrix_mark_rasaad","global",1)
~ THEN REPLY #39032 /* ~Поверь мне, Расаад, я не хотел<PRO_HIMHER> отдавать тебя этому дьяволу. Мне просто было нужно подыграть ему.~ */ DO ~SetGlobal("BD_Sacrifice_Rasaad","bd4500",3)
~ GOTO 49
  IF ~  Global("bd_thrix_mark_rasaad","global",1)
~ THEN REPLY #39032 /* ~Поверь мне, Расаад, я не хотел<PRO_HIMHER> отдавать тебя этому дьяволу. Мне просто было нужно подыграть ему.~ */ DO ~SetGlobal("BD_Sacrifice_Rasaad","bd4500",3)
~ GOTO 51
  IF ~  !Global("bd_thrix_mark_rasaad","global",1)
~ THEN REPLY #39033 /* ~Ты так быстро заскулил, что я как можно быстрее принял<PRO_HIMHER> условия Трикса.~ */ DO ~SetGlobal("BD_Sacrifice_Rasaad","bd4500",3)
~ GOTO 50
  IF ~  Global("bd_thrix_mark_rasaad","global",1)
~ THEN REPLY #39033 /* ~Ты так быстро заскулил, что я как можно быстрее принял<PRO_HIMHER> условия Трикса.~ */ DO ~SetGlobal("BD_Sacrifice_Rasaad","bd4500",3)
~ GOTO 51
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #39034 /* ~Конечно, я прощаю тебя. Ты многое сделал<PRO_HIMHER> для меня. Вряд ли я расплачусь когда-нибудь... но, пожалуйста, в следующий раз, дай мне знать заранее, что я могу быть принесен в жертву.~ [BD39034] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 49 // from: 47.2
  SAY #39035 /* ~Я доверяю тебе, <PRO_BROTHERSISTER>. Вряд ли я когда-нибудь смогу расплатиться с тобой. Просто прошу: в будущем, дай мне знать, что меня могут принести в жертву, прежде чем я подпишусь на такие приключения.~ [BD39035] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from: 47.4
  SAY #39036 /* ~То есть это моя вина, что меня предложили в качестве приза дьяволу этой ямы? Интересная точка зрения... которая мне видится довольно чудовищной.~ [BD39036] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from: 47.1 47.3 47.5
  SAY #69989 /* ~В своё время, думаю, этот дьявол всё таки заберёт своё. Ты действовал в интересах всеобщего блага, поэтому я не буду противиться своей участи, хотя и без боя не сдамся. Когда этот день наступит, надеюсь ты будешь рядом.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #39238 /* ~Зло, совершенное во благо, остается злом.~ [BD39238] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 79
END

IF ~~ THEN BEGIN 53 // from:
  SAY #39330 /* ~Портал снова закрыт, слава Селуне.~ [BD39330] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 54 // from:
  SAY #39395 /* ~Скажи, что ты не делал<PRO_HIMHER> этого, <PRO_BROTHERSISTER>. Прошу, скажи, что это не то, чем кажется.~ [BD39395] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from:
  SAY #40698 /* ~Но действительно ли они совершали зло? Эти освободители, похоже, верят в праведность своего дела.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 210
END

IF ~~ THEN BEGIN 56 // from:
  SAY #66167 /* ~Это вряд ли честный поступок, <CHARNAME>.~ [BD66167] */
  IF ~~ THEN EXTERN ~BDDAGF61~ 2
END

IF ~  Global("bd_RasaadRomance1","GLOBAL",1)
~ THEN BEGIN 57 // from:
  SAY #53307 /* ~Я должен сказать, что мне приятно путешествовать с твоей командой еще раз.~ */
  IF ~~ THEN REPLY #53308 /* ~Я рад, что такой талантливый воин, как ты, участвует в этой миссии.~ */ DO ~SetGlobal("bd_RasaadRomance1","GLOBAL",2)
~ GOTO 58
  IF ~~ THEN REPLY #53309 /* ~Это здорово, что ты рядом. Я просто указываю тебе на врага и отпускаю.~ */ DO ~SetGlobal("bd_RasaadRomance1","GLOBAL",2)
~ GOTO 58
  IF ~~ THEN REPLY #53310 /* ~Тебе действительно что-то нужно? У меня нет времени для пустого разговора.~ */ DO ~SetGlobal("bd_RasaadRomance1","GLOBAL",2)
~ GOTO 67
END

IF ~~ THEN BEGIN 58 // from: 57.0 57.1
  SAY #53311 /* ~Я думал, что нашел свое место во Вратах Балдура. Однако, когда я увидел, что ты проходишь через дверь, часть меня уже знала, что мой путь снова уведёт меня из города. ~ [BD53311] */
  IF ~~ THEN REPLY #53312 /* ~Ты, очевидно, не любишь такие действия.~ */ GOTO 59
  IF ~~ THEN REPLY #53313 /* ~И ты доволен этим?~ */ GOTO 63
  IF ~~ THEN REPLY #53314 /* ~Ты должен был немедленно присоединиться ко мне, вместо того, чтобы тратить мое время.~ */ GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.0 58.2
  SAY #53315 /* ~Я знаю. Я... Я полагаю, что стал комфортно чувствовать себя в своей жизни. Мое детство, как ты знаешь, было одним хаосом. В своей работе я нашел порядок и утешение. ~ [BD53315] */
  IF ~~ THEN REPLY #53316 /* ~Если я нарушил это утешение, мне действительно жаль. Ты знаешь, как и я, что путешествовать со мной - это хаос.~ */ GOTO 62
  IF ~~ THEN REPLY #53317 /* ~Не похоже, что тебе нравится идти легким путем. Что-то случилось?~ */ GOTO 60
  IF ~~ THEN REPLY #53318 /* ~Порядок - это еще одно скучное слово. Мой путь гораздо интереснее.~ */ GOTO 63
END

IF ~~ THEN BEGIN 60 // from: 59.1
  SAY #53319 /* ~Ничего, кроме того, что я чаще думал о Гамазе. Наблюдение столь многих нуждающихся, должно быть, вывело на поверхность воспоминания о моем детстве. ~ */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 60.0
  SAY #53320 /* ~Пульсируют старые раны. Воспоминания постепенно исчезнут.~ [BD53320] */
  IF ~~ THEN REPLY #53321 /* ~Если ты останешься со мной, у тебя вы могут сформироваться гораздо более интересные воспоминания.~ */ GOTO 63
  IF ~~ THEN REPLY #53322 /* ~В будущем нас поджидает немало опасностей, но если я могу помочь успокоить твои мысли, пожалуйста, скажи мне об этом.~ */ GOTO 63
  IF ~~ THEN REPLY #53323 /* ~Возможно, ты должен сосредоточиться на ближайших опасностях, а не утонуть в прошлом.~ */ GOTO 67
END

IF ~~ THEN BEGIN 62 // from: 59.0
  SAY #53324 /* ~Не беспокойся. Я бы предпочел пройти этот путь, а не любой другой.~ [BD53324] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 58.1 59.2 61.0 61.1 62.0
  SAY #53325 /* ~Твои шаги действительно приводят к опасности и хаосу, но мне приятно путешествовать рядом с тобой. Во нашей последней битвы, когда я смотрел, как ты двигаешься, я чувствовал, что я там, где должен быть.~ [BD53325] */
  IF ~~ THEN REPLY #53326 /* ~Ты наблюдал за мной во время боя?~ */ GOTO 64
  IF ~~ THEN REPLY #53327 /* ~Я понятия не имел, что моя форма представляет для тебя такой интерес, Расаад.~ */ GOTO 64
  IF ~~ THEN REPLY #53328 /* ~Это беспокоит. Не смотри на меня.~ */ GOTO 67
END

IF ~~ THEN BEGIN 64 // from: 63.0 63.1
  SAY #53329 /* ~Я — Я не смотрел. Если так получилось, прошу прощения. Я имел в виду, что когда я обозревал пространство, твои движения привлекли мое внимание. ~ [BD53329] */
  IF ~~ THEN REPLY #53330 /* ~Не волнуйся, Расаад. Я понял, что ты имел в виду.~ */ GOTO 66
  IF ~~ THEN REPLY #53331 /* ~Ты покраснел? ~ */ GOTO 65
  IF ~~ THEN REPLY #53332 /* ~Если ты так говоришь. Возможно, нам стоит сменить тему.~ */ GOTO 66
END

IF ~~ THEN BEGIN 65 // from: 64.1
  SAY #53333 /* ~Физическое напряжение от путешествия заставляет меня краснеть. Я привык к более сидячему образу жизни. Пожалуйста, прости меня.~ [BD53333] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 66 // from: 64.0 64.2
  SAY #53334 /* ~Спасибо. Я больше не буду говорить об этом.~ [BD53334] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from: 57.2 61.2 63.2
  SAY #53335 /* ~Мои извинения. Я хотел только... неважно. Я больше не буду говорить.~ [BD53335] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_RasaadRomance2","GLOBAL",1)
~ THEN BEGIN 68 // from:
  SAY #53336 /* ~Прошу прощения, <CHARNAME>, но можно с тобой поговорить? Я буду краток.~ [BD53336] */
  IF ~~ THEN REPLY #53337 /* ~Что такое, Расаад?~ */ DO ~SetGlobal("bd_RasaadRomance2","GLOBAL",2)
~ GOTO 69
  IF ~~ THEN REPLY #53338 /* ~Конечно. Я в твоём распоряжении.~ */ DO ~SetGlobal("bd_RasaadRomance2","GLOBAL",2)
~ GOTO 69
  IF ~~ THEN REPLY #53339 /* ~Тебе лучше постараться.~ */ DO ~SetGlobal("bd_RasaadRomance2","GLOBAL",2)
~ GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.0 68.1 68.2
  SAY #53340 /* ~Наше прежнее взаимодействие тревожит мою душу. Надеюсь, я не расстроил тебя.~ [BD53340] */
  IF ~~ THEN REPLY #53341 /* ~Вовсе нет. Больше не думай об этом.~ */ GOTO 70
  IF ~~ THEN REPLY #53342 /* ~Ты не сказал ничего ужасного, Расаад. Поэтому я ловлю твой взгляд. Это не преступление.~ */ GOTO 70
  IF ~~ THEN REPLY #53343 /* ~Тот факт, что ты смотришт на меня, когда мы в бою, не расстраивает меня. Во всяком случае, это немного лестно.~ */ GOTO 70
  IF ~~ THEN REPLY #53344 /* ~Ты перешёл полностью все линии. Я больше никогда не хочу слышать подобные разговоры.~ */ GOTO 79
  IF ~~ THEN REPLY #53345 /* ~У меня и так мыслей хватает, Расаад. Прости меня, но я не хочу беседовать на пустые темы.~ */ GOTO 78
END

IF ~~ THEN BEGIN 70 // from: 69.0 69.1 69.2
  SAY #53346 /* ~Мне приятно услышать это. Теперь я могу вернуться к своим заданиям с более легким сердцем.~ [BD53346] */
  IF ~~ THEN REPLY #53347 /* ~Не нужно так быстро убегать.~ */ GOTO 71
  IF ~~ THEN REPLY #53348 /* ~Что за спешка? Я знаю, что время не ждёт, но это не значит, что мы не можем поговорить друг с другом.~ */ GOTO 71
  IF ~~ THEN REPLY #53349 /* ~И я вернусь к скоим. Всего хорошего.~ */ GOTO 78
END

IF ~~ THEN BEGIN 71 // from: 70.0 70.1
  SAY #53350 /* ~Ты хочешь, чтобы я остался?~ [BD53350] */
  IF ~~ THEN REPLY #53351 /* ~Мне всегда нравится, когда ты рядом. Ты время от времени привлекаешь мой взгляд.~ */ GOTO 72
  IF ~~ THEN REPLY #53352 /* ~Трудно быть ответственным за такое множество жизней. Я взвинчен, а ты отвлекаешь меня.~ */ GOTO 73
  IF ~~ THEN REPLY #53353 /* ~Оставаться или уйти, тебе решать. Я должен больше сосредоточиться на своих руководящих обязанностях.~ */ GOTO 78
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #53354 /* ~Я упорно работаю, чтобы поддерживать свою физическую силу. Я рад, что ты ценишь мою дисциплину.~ [BD53354] */
  IF ~~ THEN REPLY #53355 /* ~Так и есть. Твоя преданность воодушевляет меня... В смысле, кого угодно. Всех. Ты очень вдохновляющий.~ */ GOTO 74
  IF ~~ THEN REPLY #53356 /* ~Да, ты... дисциплинированный. Вот чем я восхищаюсь в тебе.~ */ GOTO 74
  IF ~~ THEN REPLY #53357 /* ~Это важно, чтобы меня окружали компетентные люди.~ */ GOTO 78
END

IF ~~ THEN BEGIN 73 // from: 71.1
  SAY #53358 /* ~Ты сам можешь быть чем-то вроде отвлечения.~ [BD53358] */
  IF ~~ THEN REPLY #53359 /* ~Ты меня дразнишь?~ */ GOTO 75
  IF ~~ THEN REPLY #53360 /* ~Что ты под этим имеешь ввиду?~ */ GOTO 76
  IF ~~ THEN REPLY #53361 /* ~Я не хочу отвлекать своих последователей. Я должен вернуться к своим обязанностям. Мы можем поговорить позже.~ */ GOTO 78
END

IF ~~ THEN BEGIN 74 // from: 72.0 72.1
  SAY #53362 /* ~Спасибо. Сейчас я должен сосредоточиться на деле. Я уверен, мы поговорим позже.~ [BD53362] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 75 // from: 73.0
  SAY #53363 /* ~Возможно, но немного. Для монаха нет большей добродетели, чем самообладание. Мы должны научиться управлять своим телом и разумом. Твое присутствие иногда затрудняет это.~ [BD53363] */
  IF ~~ THEN REPLY #53364 /* ~Ты снова мне льстишь, Расаад.~ */ GOTO 77
  IF ~~ THEN REPLY #53365 /* ~Я не знаю, что сказать. Ты застал меня врасплох.~ */ GOTO 77
  IF ~~ THEN REPLY #53366 /* ~Давай сейчас перейдем к делу.~ */ GOTO 78
END

IF ~~ THEN BEGIN 76 // from: 73.1
  SAY #53367 /* ~Для монаха нет большей добродетели, чем самообладание. Мы должны научиться управлять своим телом и разумом. Твое присутствие иногда затрудняет это.~ [BD53367] */
  IF ~~ THEN REPLY #53368 /* ~Ты снова мне льстишь, Расаад.~ */ GOTO 77
  IF ~~ THEN REPLY #53369 /* ~Я не знаю, что сказать. Ты застал меня врасплох.~ */ GOTO 77
  IF ~~ THEN REPLY #53370 /* ~Давай сейчас займемся делом.~ */ GOTO 78
END

IF ~~ THEN BEGIN 77 // from: 75.0 75.1 76.0 76.1
  SAY #53371 /* ~Я говорил неосмотрительно. Мне нужно сосредоточиться на этом вопросе. Извини.~ [BD53371] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 78 // from: 69.4 70.2 71.2 72.2 73.2 75.2 76.2
  SAY #53372 /* ~Конечно. Я сосредоточусь на этом вопросе.~ [BD53372] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 79 // from: 69.3
  SAY #53373 /* ~И никогда не услышишь. Я снова извиняюсь. Мы больше не будем говорить об этом.~ [BD53373] */
  IF ~~ THEN DO ~SetGlobal("bd_rasaad_romanceactive","global",3)
~ EXIT
END

IF ~  Global("bd_RasaadRomance3","GLOBAL",1)
~ THEN BEGIN 80 // from:
  SAY #53374 /* ~Замыслы успешны. Я вижу очертания нашей последней битвы с Освободительным походом - мы можем одержать победу.~ [BD53374] */
  IF ~~ THEN REPLY #53375 /* ~Я согласен. Это совместное усилие обязательно увенчается успехом.~ */ DO ~SetGlobal("bd_RasaadRomance3","GLOBAL",2)
~ GOTO 83
  IF ~~ THEN REPLY #53376 /* ~Ты и я на одной стороне, как мы можем потерпеть неудачу? Мы отличная команда.~ */ DO ~SetGlobal("bd_RasaadRomance3","GLOBAL",2)
~ GOTO 83
  IF ~~ THEN REPLY #53377 /* ~Мне надоело думать об Освободительном походе. Давай поговорим о чем-то более приятном.~ */ DO ~SetGlobal("bd_RasaadRomance3","GLOBAL",2)
~ GOTO 84
  IF ~~ THEN REPLY #53378 /* ~Мне нужно сконцентрироваться на моей миссии, Расаад. Я больше не могу отвлекаться на тебя.~ */ DO ~SetGlobal("bd_RasaadRomance3","GLOBAL",2)
~ GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 80.3
  SAY #53379 /* ~Я понимаю. Если это действительно твоё желание, я больше не буду тебя беспокоить. ~ [BD53379] */
  IF ~~ THEN REPLY #53380 /* ~Я не это имел в виду. Я устал и не вижу конца этому конфликту. Оставь без внимания мои плохо подобранные слова. Я могу тебе чем-нибудь помочь?~ */ GOTO 85
  IF ~~ THEN REPLY #53381 /* ~Это именно то, чего я хочу.~ */ GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 81.1
  SAY #53382 /* ~Я постараюсь уважать твои пожелания. Считай нас союзниками в войне, не более того.~ [BD53382] */
  IF ~~ THEN DO ~SetGlobal("bd_rasaad_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 83 // from: 80.0 80.1
  SAY #53383 /* ~Я полностью согласен. Я хотел кое-что спросить, раз уж мы - соратники.~ [BD53383] */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 84 // from: 80.2
  SAY #53384 /* ~На самом деле, я пришел, чтобы отвлечь тебя, хотя и не разговором.~ [BD53384] */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 81.0 83.0 84.0
  SAY #53385 /* ~В монастыре у меня каждый день был спарринг, чтобы поддерживать свою боевую подготовку на максимуме. Пока у нас есть свободное время, я подумал, может быть ты захочешь побоксировать со мной?~ [BD53385] */
  IF ~~ THEN REPLY #53386 /* ~Ты пытаешься стать ближе ко мне физически, Расаад?~ */ GOTO 86
  IF ~~ THEN REPLY #53387 /* ~Это отличная идея. Тебе, пожалуй, стоит снять рубашку. Это поможет тебе двигаться быстрее, или что-то ещё.~ */ GOTO 87
  IF ~~ THEN REPLY #53388 /* ~К сожалению, сейчас я слишком занят.~ */ GOTO 88
END

IF ~~ THEN BEGIN 86 // from: 85.0
  SAY #53389 /* ~Нет! Постой, я не хотел, чтобы это звучало так резко. Я не пытался устроить... взрыв. Забудь про спарринг.~ [BD53389] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 87 // from: 85.1
  SAY #53390 /* ~Ты постоянно меня удивляешь, <CHARNAME>. Эта смелость тебе идет. Давайте отложим спарринг на некоторое время.~ [BD53390] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 88 // from: 85.2
  SAY #53391 /* ~Я понимаю.~ [BD53391] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 86.0 87.0 88.0
  SAY #53392 /* ~Прости меня за мою дерзость, но я должен спросить. Есть ли в твоей жизни кто-то, кто занимает место в твоем сердце?~ [BD53392] */
  IF ~  Global("bd_dorn_romanceactive","global",1)
Global("bd_DornRomance1","GLOBAL",2)
~ THEN REPLY #53394 /* ~Должен признать, что постоянно думаю о Дорне.~ */ GOTO 91
  IF ~  Global("bd_corwin_romanceactive","global",1)
Global("bd_CorwinRomance2","GLOBAL",2)
~ THEN REPLY #53395 /* ~Корвин - красивая женщина. Я часто думаю о ней.~ */ GOTO 90
  IF ~  Global("bd_voghiln_romanceactive","global",1)
Global("bd_VoghilnRomance1","GLOBAL",2)
~ THEN REPLY #53396 /* ~Вохилн и я хорошо ладим. Наша дружба может стать чем-то большим.~ */ GOTO 90
  IF ~~ THEN REPLY #53398 /* ~Нет никого, кроме тебя, Расаад.~ */ DO ~SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_voghiln_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
~ GOTO 93
  IF ~~ THEN REPLY #53399 /* ~Я считаю свою миссию более важной, чем романтические переплетения. У меня нет возлюбленного, и я не хочу его иметь.~ */ DO ~SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_voghiln_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
SetGlobal("bd_rasaad_romanceactive","global",3)
~ GOTO 92
END

IF ~~ THEN BEGIN 90 // from: 89.1 89.2
  SAY #53400 /* ~Это хорошо. Я рад, что в вашей жизни есть кто-то, кто делает вас счастливыми. Прошу прощения, у меня много дел.~ [BD53400] */
  IF ~~ THEN DO ~SetGlobal("bd_rasaad_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 91 // from: 89.0
  SAY #53401 /* ~DORN? Ты позволил бы этому неопрятному, плохо воспитанному... прости меня, мои слова бесчестны. Я желаю вам счастья в этом мире. Пожалуйста, прости меня.~ [BD53401] */
  IF ~~ THEN DO ~SetGlobal("bd_rasaad_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 92 // from: 89.4
  SAY #53402 /* ~Ты говоришь мудро. Нежным чувствам нет места в войне. Прошу прощения, у меня много дел.~ [BD53402] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 93 // from: 89.3
  SAY #53403 /* ~Я этого боялся. Твое присутствие дезорганизует меня. Мне трудно сосредоточиться, так как ты всегда в моих мыслях. К сожалению, я должен держаться от тебя подальше. Извини.~ [BD53403] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_RasaadRomance4","GLOBAL",1)
~ THEN BEGIN 94 // from:
  SAY #53404 /* ~Мне не нравится быть так глубоко под землёй. Свет Селуны не может достичь таких глубин.~ [BD53404] */
  IF ~~ THEN REPLY #53405 /* ~И это все? Ты пришёл ко мне с банальным комментарием о том, насколько здесь темно?~ */ DO ~SetGlobal("bd_RasaadRomance4","GLOBAL",2)
~ GOTO 95
  IF ~~ THEN REPLY #53406 /* ~Если это твой способ принести извинения, я принимаю их.~ */ DO ~SetGlobal("bd_RasaadRomance4","GLOBAL",2)
~ GOTO 96
  IF ~~ THEN REPLY #53407 /* ~Да, здесь довольно темно.~ */ DO ~SetGlobal("bd_RasaadRomance4","GLOBAL",2)
~ GOTO 97
END

IF ~~ THEN BEGIN 95 // from: 94.0 97.1 98.1 99.1 100.0
  SAY #53408 /* ~Я не понимаю, что ты имеешь в виду.~ [BD53408] */
  IF ~~ THEN REPLY #53409 /* ~Я думаю, что ты понимаешь. Ты заявил мне, что я слишком «разрушителен», чтобы мы подружились, и с тех пор не сказал мне и пары слов.~ */ GOTO 101
  IF ~~ THEN REPLY #53410 /* ~Мое отвлекающее присутствие видимо полностью испортило тебя, если ты можешь лгать мне с такой лёгкостью.~ */ GOTO 101
  IF ~~ THEN REPLY #53411 /* ~В таком случае, выкинь это из головы. Давай продолжим нашу миссию.~ */ GOTO 111
END

IF ~~ THEN BEGIN 96 // from: 94.1
  SAY #53412 /* ~Извинения? За что?~ [BD53412] */
  IF ~~ THEN REPLY #53413 /* ~Ну, я не знаю. Может, за то, что ты сказал мне, что я так привлекателен, а я отвлёкся, как будто это моя вина, что ты не можешь держаться от меня в стороне?~ */ GOTO 101
  IF ~~ THEN REPLY #53414 /* ~Не делай вид, что это большая тайна, Расаад. Ты дал мне понять, что заинтересовался мной, а потом сбежал.~ */ GOTO 101
  IF ~~ THEN REPLY #53415 /* ~Если ты не знаешь, то я тебе не скажу.~ */ GOTO 101
END

IF ~~ THEN BEGIN 97 // from: 94.2
  SAY #53416 /* ~Действительно. Чёрная смола.~ [BD53416] */
  IF ~~ THEN REPLY #53417 /* ~Не могу увидеть свою руку перед моим лицом.~ */ GOTO 98
  IF ~~ THEN REPLY #53418 /* ~Мы действительно собираемся сделать это?~ */ GOTO 95
  IF ~~ THEN REPLY #53419 /* ~Мне нужно сосредоточиться на миссии.~ */ GOTO 111
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #53420 /* ~Чёрный как смола. Я полагаю, что это то же самое, что и «смоляно-чёрный».~ [BD53420] */
  IF ~~ THEN REPLY #53421 /* ~Смола и деготь это синонимы, да. Но, вообще-то, смола очищена от дегтя.~ */ GOTO 99
  IF ~~ THEN REPLY #53418 /* ~Мы действительно собираемся сделать это?~ */ GOTO 95
  IF ~~ THEN REPLY #53419 /* ~Мне нужно сосредоточиться на миссии.~ */ GOTO 111
END

IF ~~ THEN BEGIN 99 // from: 98.0
  SAY #53422 /* ~Это интересно. Я думаю, вообще-то наоборот. ~ [BD53422] */
  IF ~~ THEN REPLY #53423 /* ~Один из охранников в Кендлкип кипятил дёготь, чтобы сделать смолу для стрел. Ужасный запах.~ */ GOTO 100
  IF ~~ THEN REPLY #53418 /* ~Мы действительно собираемся сделать это?~ */ GOTO 95
  IF ~~ THEN REPLY #53419 /* ~Мне нужно сосредоточиться на миссии.~ */ GOTO 111
END

IF ~~ THEN BEGIN 100 // from: 99.0
  SAY #53424 /* ~Я могу себе представить. По крайней мере, воздух здесь довольно свежий.~ [BD53424] */
  IF ~~ THEN REPLY #53425 /* ~Я не могу продолжать это. Расаад, это смешно.~ */ GOTO 95
  IF ~~ THEN REPLY #53419 /* ~Мне нужно сосредоточиться на миссии.~ */ GOTO 111
END

IF ~~ THEN BEGIN 101 // from: 95.0 95.1 96.0 96.1 96.2
  SAY #53426 /* ~Мне жаль. Я плохо разбираюсь в событиях, и в результате причинил тебе боль. Я не хотел этого делать.~ [BD53426] */
  IF ~~ THEN REPLY #53427 /* ~Ты вел себя так, будто у тебя было чувство чего-то наихудшего в мире. Иногда ты такой драматичный!~ */ GOTO 102
  IF ~~ THEN REPLY #53428 /* ~Да, твои слова причиняют мне боль. Я это я, Расаад. Если ты находишь это приятным, не отрицай этого.~ */ GOTO 102
  IF ~~ THEN REPLY #53429 /* ~Тогда давай просто оставим это позади, и сосредоточимся на нашей миссии.~ */ GOTO 111
END

IF ~~ THEN BEGIN 102 // from: 101.0 101.1
  SAY #53430 /* ~Ты не понимаешь. У тебя была другая жизнь. Хаос - это не часть твоей истории.~ [BD53430] */
  IF ~~ THEN REPLY #53431 /* ~Ты... ты только что сказал порождению Баала, что хаотическая жизнь не то, что он поймёт?~ */ GOTO 103
  IF ~~ THEN REPLY #53432 /* ~Что ты собираешься этим сказать?~ */ GOTO 104
  IF ~~ THEN REPLY #53433 /* ~А вот этим ты меня действительно ужалил. Моя жизнь не была такой гладкой и легкой.~ */ GOTO 103
END

IF ~~ THEN BEGIN 103 // from: 102.0 102.2
  SAY #53434 /* ~Я сказал - твоей истории, а не твоей жизни. У тебя был дом, место, где ты находился, даже если это было временно. Ты вырос на попечении того, кто любил тебя.~ [BD53434] */
  IF ~~ THEN GOTO 105
END

IF ~~ THEN BEGIN 104 // from: 102.1
  SAY #53435 /* ~Я скажу тебе, что я имею ввиду. У тебя был дом, место, где ты находился, даже если это было временно. Ты вырос на попечении того, кто любил тебя.~ */
  IF ~~ THEN GOTO 105
END

IF ~~ THEN BEGIN 105 // from: 103.0 104.0
  SAY #53436 /* ~После того, как умер мой отец, Гамаз и я были совершенно сами по себе. Наши жизни были дикими, опасными вещами, полными борьбы и страданий. Мы вдохнули хаос. Мы засыпали с ним за спиной.~ [BD53436] */
  IF ~~ THEN REPLY #53437 /* ~Я знаю, что жизнь тебя не баловала, Расаад, но сейчас все по-другому.~ */ GOTO 106
  IF ~~ THEN REPLY #53438 /* ~Ты взял этот хаос, сформировал его, и построил для себя что-то новое. Ты должен этим гордиться.~ */ GOTO 106
  IF ~~ THEN REPLY #53439 /* ~Я не понимаю, какое это имеет значение, если ваши судьбы так сильно изменились.~ */ GOTO 106
END

IF ~~ THEN BEGIN 106 // from: 105.0 105.1 105.2
  SAY #53440 /* ~НЕТ! Я пытаюсь тебе сказать. Явления НЕ отличаются. Хаос все еще кружит вокруг меня. Он разъедает меня. Только через медитацию и мою веру я могу его контролировать.~ [BD53440] */
  IF ~~ THEN GOTO 107
END

IF ~~ THEN BEGIN 107 // from: 106.0
  SAY #53441 /* ~Ты... ты разрываешь весь этот контроль на куски, просто находясь рядом со мной. Так много чувств одновременно приносит мне... дискомфорт.~ [BD53441] */
  IF ~~ THEN REPLY #53442 /* ~Эмоции хаотичны по своей природе, но ими нужно управлять.~ */ GOTO 109
  IF ~~ THEN REPLY #53443 /* ~Я мог бы дать тебе больше комфорта, если бы ты позволил мне. Вот... позволь мне обнять тебя...~ */ GOTO 110
  IF ~~ THEN REPLY #53444 /* ~Отлично! Если я доставляю тебе такие неудобства, то и я буду держать дистанцию.~ */ GOTO 108
END

IF ~~ THEN BEGIN 108 // from: 107.2
  SAY #53445 /* ~Прекрасно!~ [BD53445] */
  IF ~~ THEN DO ~SetGlobal("bd_RasaadRomance4Fight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 109 // from: 107.0
  SAY #53446 /* ~Ты должно быть прав. Однако сейчас не время. Давай продолжать движение.~ [BD53446] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 110 // from: 107.1
  SAY #53447 /* ~Я не смог сдержать тебя сейчас. Твой запах... Нет, я должен сосредоточиться. У нас есть более важные вещи, которые нужно сделать прямо сейчас. Давай продолжать движение.~ [BD53447] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 111 // from: 95.2 97.2 98.2 99.2 100.1 101.2
  SAY #53448 /* ~Да. Давай продолжать движение.~ [BD53448] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_RasaadRomance5","GLOBAL",1)
Global("bd_RasaadRomance4Fight","GLOBAL",1)
~ THEN BEGIN 112 // from:
  SAY #53449 /* ~Я должен перед тобой извиниться.~ [BD53449] */
  IF ~~ THEN REPLY #53450 /* ~Это, безусловно, так.~ */ GOTO 113
  IF ~~ THEN REPLY #53451 /* ~Нет, это я, кто должен извиниться.~ */ GOTO 114
  IF ~~ THEN REPLY #53452 /* ~Сейчас действительно неподходящее время, Расаад.~ */ GOTO 114
END

IF ~~ THEN BEGIN 113 // from: 112.0
  SAY #53453 /* ~Пытаясь сохранить контроль, я потерял его. Одним из первых уроков, которые мы изучаем в монастыре, состоит в том, что ива сгибается на ветру. Я слишком сильно боролся с тем, что чувствовал.~ [BD53453] */
  IF ~~ THEN GOTO 115
END

IF ~~ THEN BEGIN 114 // from: 112.1 112.2
  SAY #53454 /* ~Я должен! Пытаясь сохранить контроль, я потерял его. Один из первых уроков, которые мы изучаем в монастыре, состоит в том, что ива сгибается на ветру. Я слишком сильно боролся с тем, что чувствовал.~ [BD53454] */
  IF ~~ THEN GOTO 115
END

IF ~  Global("bd_RasaadRomance5","GLOBAL",1)
~ THEN BEGIN 115 // from: 113.0 114.0
  SAY #53455 /* ~Когда мы приближаемся к концу нашей миссии и битва надвигается на горизонте, я чувствую, что должен сказать... для меня было честью сражаться рядом с тобой.~ [BD53455] */
  IF ~~ THEN REPLY #53456 /* ~Честью? Ничего более?~ */ DO ~SetGlobal("bd_RasaadRomance5","GLOBAL",2)
~ GOTO 117
  IF ~~ THEN REPLY #53457 /* ~Ты прав, Расаад. Битва уже на пороге. Мы не должны оставлять ничего недосказанного.~ */ DO ~SetGlobal("bd_RasaadRomance5","GLOBAL",2)
~ GOTO 117
  IF ~~ THEN REPLY #53458 /* ~Это честь для меня. Но сейчас, однако, я должен сконцентрироваться. Позже у нас будет время поговорить.~ */ DO ~SetGlobal("bd_RasaadRomance5","GLOBAL",2)
~ GOTO 116
END

IF ~~ THEN BEGIN 116 // from: 115.2
  SAY #53459 /* ~Будет? Я не вполне уверен в этом.~ [BD53459] */
  IF ~~ THEN GOTO 117
END

IF ~~ THEN BEGIN 117 // from: 115.0 115.1 116.0
  SAY #53460 /* ~Теперь ты знаешь, как я себя чувствую. Я больше не могу отрицать свои чувства. Мне не следовало пытаться даже.~ [BD53460] */
  IF ~~ THEN REPLY #53461 /* ~И я не могу отрицать свои. Когда ты рядом, пламя искрится внутри меня.~ */ GOTO 118
  IF ~~ THEN REPLY #53462 /* ~Это первая разумная вещь, что я от тебя слышу. Иди ко мне.~ */ GOTO 118
  IF ~~ THEN REPLY #53463 /* ~Сейчас не время для слов.~ */ GOTO 118
END

IF ~~ THEN BEGIN 118 // from: 117.0 117.1 117.2
  SAY #53464 /* ~Да... позволь мне сейчас обнять тебя. Позволь мне почувствовать твои губы.~ [BD53464] */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 119 // from: 118.0
  SAY #53465 /* ~Если бы мы были одни на поляне под величием Селуне. Теперь я не боюсь предстоящей битвы. Зная, что ты на моей стороне... я чувствую себя непобедимым.~ [BD53465] */
  IF ~~ THEN DO ~SetGlobal("bd_rasaad_romanceactive","global",2)
~ EXIT
END

IF ~  Global("bd_RasaadRomance6","GLOBAL",1)
~ THEN BEGIN 120 // from:
  SAY #53466 /* ~Я знаю, что время бежит от нас, но я должен что-то сказать.~ [BD53466] */
  IF ~~ THEN REPLY #53467 /* ~Ты прав, у нас мало времени. Тем не менее, я бы выслушал тебя.~ */ DO ~SetGlobal("bd_RasaadRomance6","GLOBAL",2)
~ GOTO 121
  IF ~~ THEN REPLY #53468 /* ~В чём дело?~ */ DO ~SetGlobal("bd_RasaadRomance6","GLOBAL",2)
~ GOTO 121
  IF ~~ THEN REPLY #53469 /* ~Только если быстро.~ */ DO ~SetGlobal("bd_RasaadRomance6","GLOBAL",2)
~ GOTO 121
END

IF ~~ THEN BEGIN 121 // from: 120.0 120.1 120.2
  SAY #53470 /* ~Наша миссия подходит к концу. Что бы ни случилось в ближайшие несколько часов, знай, что в этот момент я уверен в нашей победе.~ [BD53470] */
  IF ~~ THEN REPLY #53471 /* ~Как и я. Мы одержим победу.~ */ GOTO 122
  IF ~~ THEN REPLY #53472 /* ~Почему ты так уверен?~ */ GOTO 122
  IF ~~ THEN REPLY #53473 /* ~Не начинай праздновать уже сейчас. Нам ещё много опасностей нужно преодолеть.~ */ GOTO 122
END

IF ~~ THEN BEGIN 122 // from: 121.0 121.1 121.2
  SAY #53474 /* ~После нашего последнего разговора, я почувствовал себя... яснее. Более сфокусированным. Каким-то образом, признав дикость в своей душе, я смог оставить её в стороне.~ [BD53474] */
  IF ~~ THEN GOTO 123
END

IF ~~ THEN BEGIN 123 // from: 122.0
  SAY #53475 /* ~Я благодарен тебе за то, что помог мне смириться с моими эмоциями.~ [BD53475] */
  IF ~~ THEN REPLY #53476 /* ~Мне было в радость. Честно.~ */ GOTO 125
  IF ~~ THEN REPLY #53477 /* ~Я рад слышать это. Нам понадобится собрать все наши силы, чтобы справиться с тем, что бы нас ни ожидало впереди.~ */ GOTO 124
  IF ~~ THEN REPLY #53478 /* ~Если бы у нас было больше времени, чтобы познать твои эмоции. Вместе. Наедине.~ */ GOTO 125
END

IF ~~ THEN BEGIN 124 // from: 123.1
  SAY #53479 /* ~Согласен. Я верну своё внимание на наше нынешнее затруднительное положение. Просто знай, что ты тоже в моих мыслях.~ [BD53479] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 125 // from: 123.0 123.2
  SAY #53480 /* ~Когда это всё закончится, и мир снова будет в безопасности, я покажу тебе, насколько глубоко моя страсть действительно кипит.~ [BD53480] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 126 // from:
  SAY #51742 /* ~Ты заходишь слишком далеко, гоблин.~ [BD51742] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 128
END

IF ~~ THEN BEGIN 127 // from:
  SAY #56472 /* ~Всегда лучше избегать кровопролития. Иногда это невозможно. То, что произошло в этом случае, следует всячески приветствовать.~ [BD56472] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 144
END

IF ~~ THEN BEGIN 128 // from:
  SAY #50205 /* ~Мы не можем стоять здесь и ничего не делать.~ [BD50205] */
  IF ~~ THEN EXTERN ~BDDM01~ 2
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN EXTERN ~BDEDWINJ~ 103
END

IF ~~ THEN BEGIN 129 // from:
  SAY #50207 /* ~Это не совмем то, о чём я думал.~ [BD50207] */
  IF ~~ THEN EXTERN ~BDDM01~ 2
END

IF ~~ THEN BEGIN 130 // from:
  SAY #50345 /* ~Многие погибли тут, <CHARNAME>. Никому бы не помешало проявить им некоторое уважение.~ [BD50345] */
  IF ~~ THEN EXTERN ~BDHALAT~ 14
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN EXTERN ~BDDORNJ~ 150
END

IF ~~ THEN BEGIN 131 // from:
  SAY #50363 /* ~Да направит тебя свет Селуны к твоей справедливой награде.~ [BD50363] */
  IF ~~ THEN EXTERN ~BDHALAT~ 15
END

IF ~~ THEN BEGIN 132 // from:
  SAY #52308 /* ~Это замечательная идея, чтобы почтить память твоих погибших друзей, Вогильн. Я одобряю.~ */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 169
END

IF ~~ THEN BEGIN 133 // from:
  SAY #48401 /* ~Существует несколько вещей, более неприятных, чем вымогательство у больных.~ [BD48401] */
  IF ~~ THEN EXTERN ~BDDOSIA~ 25
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN EXTERN ~BDEDWINJ~ 111
END

IF ~~ THEN BEGIN 134 // from:
  SAY #51025 /* ~Почему мы сражаемся так же важно, как и как мы сражаемся. Иногда это ещё более важно.~ [BD51025] */
  IF ~~ THEN EXTERN ~BDHALASA~ 27
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 235
END

IF ~  Global("bd_rasaad_reputation_warning","GLOBAL",1)
~ THEN BEGIN 135 // from:
  SAY #60540 /* ~<CHARNAME>? Можешь уделить мне минутку? Мне нужно поговорить с тобой о том, что мы делали в последнее время. Я...я чувствую себя немного не в своей тарелке из-за определённых поступков .~ [BD60540] */
  IF ~~ THEN REPLY #60541 /* ~Мне жаль слышать это. Могу я как-нибудь успокоить тебя?~ */ DO ~SetGlobal("bd_rasaad_reputation_warning","GLOBAL",2)
~ GOTO 136
  IF ~~ THEN REPLY #60542 /* ~Думаешь, я прекрасно себя чувствую после этого?~ */ DO ~SetGlobal("bd_rasaad_reputation_warning","GLOBAL",2)
~ GOTO 137
  IF ~~ THEN REPLY #60543 /* ~Советую тебе смириться с этим, монах. Я сделаю всё, что нужно, чтобы покончить с этим. И мне всё равно, что ты стоишь у меня над душой, читая мне нотации, пока я разбираюсь с этим.~ */ DO ~SetGlobal("bd_rasaad_reputation_warning","GLOBAL",2)
~ GOTO 138
  IF ~~ THEN REPLY #60544 /* ~Мы живём в мире тьмы. И если мы хотим выжить, мы должны стать темнее её самой.~ */ DO ~SetGlobal("bd_rasaad_reputation_warning","GLOBAL",2)
~ GOTO 138
END

IF ~~ THEN BEGIN 136 // from: 135.0
  SAY #60545 /* ~Так и есть. Я просто прошу, чтобы в будущем мы оба уделяли немного времени тому, чтобы подумать над тем, что мы делаем и почему. В мире достаточно зла, и я не хочу добавлять ещё. Только и всего.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 137 // from: 135.1
  SAY #60546 /* ~Должен признать, что не думал о такой возможности. Если мы думаем одинаково, то проблем в будущем не возникнет. Мы просто должны задуматься над тем, что мы делаем и почему прежде, чем делать это. В мире достаточно зла и без нас.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 138 // from: 135.2 135.3
  SAY #60547 /* ~Не знал, что ты воспримешь это так. Я не хочу судить тебя, друг мой, но я не могу просто стоять и смотреть, как ты переходишь на сторону зла. Боюсь, на этом наши пути расходятся. Прощай.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXIT
END
