// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDEDWINJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDEDWINJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #46065 /* ~Чудесно. Ещё одно шимпанзе добавлено в зверинец.~ */
  IF ~~ THEN EXTERN ~BDCHILD~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46199 /* ~Другой доппенгангер. Я один ненавижу эти вещи?~ */
  IF ~~ THEN DO ~AddJournalEntry(59574,QUEST_DONE)
ActionOverride("bdimoedo",ChangeAnimation("bddoppgr"))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43178 /* ~Тупица! Разве это не очевидно? Ветер, завывающий рядом с журчащим ручьем, колышет листья дерева неподалеку.~ [BD43178] */
  IF ~~ THEN DO ~SetGlobal("bd_menhir_riddle_won","global",1)
~ EXTERN ~BDMENHI2~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #35652 /* ~Псы Каэлар угрожают нам в последний раз. Если кто-нибудь может разобрать их вопли — сделайте это.~ [BD35652] */
  IF ~~ THEN EXTERN ~BDIVANN~ 0
  IF ~  IsValidForPartyDialogue("MKhiin")
~ THEN EXTERN ~BDMKHIIJ~ 0
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 37
END

IF ~~ THEN BEGIN 4 // from:
  SAY #35694 /* ~Ловушка? Я не думаю. Оглянись. У Сияющей Леди много сильных сторон, но хитрость в их число не входит.~ [BD35694] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 30
END

IF ~~ THEN BEGIN 5 // from:
  SAY #69574 /* ~Лишь немногие, кто хотел бы увидеть, как погаснет свет Каэлар больше, чем я, но ты глупец, если думаешь, что это может произойти сегодня. Её советник Хефернаан и маг Олонейрос с ней. Их магия защищает от всех, кроме самых сильных заклинаний.~ [BD69574] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 33
END

IF ~~ THEN BEGIN 6 // from:
  SAY #64770 /* ~Никто не хочет больше, чем я, чтобы свет Каэлар потух, но ты дурак, если думаешь, что это случится сегодня ночью. С ней её советник Хефернаан и маг Олонейрос. Против их магии бессильно всё, кроме самых мощных заклинаний.~ [BD64770] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 33
END

IF ~~ THEN BEGIN 7 // from:
  SAY #35751 /* ~Слова не спасут ее, когда она падет передо мной на колени, умоляя о пощаде. (Но от Одессейрона она ее не получит!)~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 38
END

IF ~~ THEN BEGIN 8 // from:
  SAY #42271 /* ~Как раз наоборот. Мудрые стремятся получить поддержку от могущественных.~ [BD42271] */
  IF ~~ THEN EXTERN ~BDDYNAHJ~ 60
END

IF ~~ THEN BEGIN 9 // from:
  SAY #42273 /* ~Мудрым лучше попридержать язык, иначе его выдернут из их паскудных ртов! Что это за рашеменская падаль? Я не потерплю ее присутствия!~ */
  IF ~~ THEN REPLY #42274 /* ~И я не потерплю твоего, Эдвин. Переведи дух где-нибудь в другом месте... в лагере, если хочешь.~ */ GOTO 10
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #42275 /* ~Эдвин остается. Если у кого-то с этим проблемы, то пусть подождет меня в лагере.~ */ EXTERN ~BDMINSCJ~ 48
  IF ~  !IsValidForPartyDialogue("MINSC")
!Global("chapter","global",8)
~ THEN REPLY #42275 /* ~Эдвин остается. Если у кого-то с этим проблемы, то пусть подождет меня в лагере.~ */ EXTERN ~BDDYNAHJ~ 61
  IF ~  !IsValidForPartyDialogue("MINSC")
Global("chapter","global",8)
~ THEN REPLY #42275 /* ~Эдвин остается. Если у кого-то с этим проблемы, то пусть подождет меня в лагере.~ */ DO ~AddJournalEntry(59651,INFO)
EraseJournalEntry(59652)
~ EXTERN ~BDDYNAHJ~ 61
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #42276 /* ~Ты отказываешься от благородного Эдвина Одессейрона из-за этой... этой ВЕДЬМЫ? Быть по сему. Когда к тебе вернется здравый смысл, ты найдешь меня в своем лагере, наслаждающегося более цивилизованным обществом.~ [BD42276] */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
  IF ~  Global("chapter","global",8)
~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
AddJournalEntry(59652,INFO)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #42280 /* ~Интересно, а что получают те, кто лежит с грызунами?~ [BD42280] */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 50
END

IF ~~ THEN BEGIN 12 // from:
  SAY #42282 /* ~Хм. Мне кажется, грызун может поделиться некоторой мудростью с рашеменской дикаркой.~ */
  IF ~~ THEN REPLY #42283 /* ~Замолчите оба. Нам есть о чём тревожиться и без драк среди своих. Эдвин, покинь нас.~ */ GOTO 13
  IF ~~ THEN REPLY #42284 /* ~Если у кого-то проблемы с Эдвином, может подождать в лагере.~ */ EXTERN ~BDMINSCJ~ 51
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #42285 /* ~Ты променяешь выдающегося Эдвина Одессейрона на это... это... ЭТО? Быть по сему. Когда к тебе вернется здравый смысл, ты найдешь меня в своем лагере, наслаждающегося более цивилизованным обществом.~ [BD42285] */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
  IF ~  Global("chapter","global",8)
~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
AddJournalEntry(59652,INFO)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~  Global("bd_edwin_join","global",2)
OR(2)
IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("MINSC")
~ THEN BEGIN 14 // from:
  SAY #42287 /* ~Что это значит? Ты не можешь всерьез просить тэйца моего ранга, Красного Волшебника высшего порядка, работать рядом с рашеменским мусором!~ [BD42287] */
  IF ~~ THEN REPLY #42288 /* ~Как и я. Покинь нас, Эдвин, и отправляйся в лагерь.~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
!IsValidForPartyDialogue("MINSC")
!Global("chapter","global",8)
~ THEN REPLY #42289 /* ~Прости меня, Динахейр. Нам нужна любая помощь в сражении с тем, что ждет нас впереди.~ */ EXTERN ~BDDYNAHJ~ 62
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
!IsValidForPartyDialogue("MINSC")
Global("chapter","global",8)
~ THEN REPLY #42289 /* ~Прости меня, Динахейр. Нам нужна любая помощь в сражении с тем, что ждет нас впереди.~ */ DO ~AddJournalEntry(59651,INFO)
EraseJournalEntry(59652)
~ EXTERN ~BDDYNAHJ~ 62
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("MINSC")
~ THEN REPLY #42290 /* ~Прости меня, Минск... и Бу. Нам нужна любая помощь в сражении с тем, что ждет нас впереди.~ */ EXTERN ~BDMINSCJ~ 52
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("MINSC")
!Global("chapter","global",8)
~ THEN REPLY #42291 /* ~Простите меня, Динахейр, Минск... и Бу. Нам нужна любая помощь в сражении с тем, что ждет нас впереди.~ */ EXTERN ~BDDYNAHJ~ 62
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
IsValidForPartyDialogue("MINSC")
Global("chapter","global",8)
~ THEN REPLY #42291 /* ~Простите меня, Динахейр, Минск... и Бу. Нам нужна любая помощь в сражении с тем, что ждет нас впереди.~ */ DO ~AddJournalEntry(59651,INFO)
EraseJournalEntry(59652)
~ EXTERN ~BDDYNAHJ~ 62
  IF ~~ THEN REPLY #42292 /* ~Я отдаю приказы. Если ты их не будешь выполнять, тогда уходи и сам о себе позаботься.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.6
  SAY #42293 /* ~Ты променяешь Эдвина Одессейрона на эту... эту ВЕДЬМУ? Быть по сему. Когда к тебе вернется здравый смысл, ты найдешь меня в лагере, наслаждающегося более цивилизованным обществом.~ [BD42293] */
  IF ~~ THEN DO ~SetGlobal("bd_edwin_join","global",1)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
  IF ~  Global("chapter","global",8)
~ THEN DO ~SetGlobal("bd_edwin_join","global",1)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
AddJournalEntry(59652,INFO)
EraseJournalEntry(59651)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #43508 /* ~Мы снова встретились, Вичанд.~ [BD43508] */
  IF ~~ THEN EXTERN ~BDVICHAN~ 6
END

IF ~~ THEN BEGIN 17 // from:
  SAY #43516 /* ~Д-да... освободители. (На данный момент, этого хватит. Этот кретин никогда не узнает правды.)~ */
  IF ~~ THEN EXTERN ~BDVICHAN~ 7
END

IF ~~ THEN BEGIN 18 // from:
  SAY #43547 /* ~Твой конец близок, предатель!~ [BD43547] */
  IF ~~ THEN DO ~ChangeSpecifics("bdvichan",HOSTILES3)
ActionOverride("bdvichan",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #43518 /* ~Никакого золота тебе, предатель... а только холодные объятия твоей заслуженной кончины!~ [BD43518] */
  IF ~~ THEN DO ~ChangeSpecifics("bdvichan",HOSTILES3)
ActionOverride("bdvichan",Enemy())
~ EXIT
END

IF ~  Global("BD_DIE_VICHAND","LOCALS",0)
AreaCheck("BD2000")
Global("bd_vichand_talk","bd2000",1)
!Dead("vichand")
Global("bd_edwin_talk","global",3)
~ THEN BEGIN 20 // from:
  SAY #43540 /* ~Он был там! Этот вероломный, предательский ШАРЛАТАН. Я мог отомстить!~ [BD43540] */
  IF ~~ THEN REPLY #40466 /* ~Если ты нападешь на Вичанда в лагере, мы все умрем. Однажды ты отомстишь, я обещаю.~ */ GOTO 21
  IF ~~ THEN REPLY #40467 /* ~Твоя месть меня не касается. Не ставь меня под удар меня и наше партнерство.~ */ GOTO 21
  IF ~~ THEN REPLY #40468 /* ~Тогда давай сделаем это. Давай убьем его сейчас.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.1
  SAY #40469 /* ~Это БОЛЬНО, но в твоих словах есть смысл. Его день еще наступит... о, да. И совсем скоро.~ [BD40469] */
  IF ~~ THEN DO ~SetGlobal("bd_vichand_talk","bd2000",2)
~ UNSOLVED_JOURNAL #43538 /* ~Печальная история Эдвина

Мы победим Вичанда, когда придёт время.

Я столкнулся с Красным Волшебником, Вичандом, в лагере освободителей. Эдвин жаждет отомстить мужчине и намеревается убить его при первой же возможности. Если я встречусь с Вичандом на поле боя, Эдвин будет весьма признателен. Или по крайней мере настолько, насколько он на это способен.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.2
  SAY #40470 /* ~ДА. Ты слышал это, Вичанд? МЫ ИДЕМ ЗА ТОБОЙ!~ [BD40470] */
  IF ~~ THEN DO ~SetGlobal("bd_vichand_talk","bd2000",2)
ChangeSpecifics("bdvichan",HOSTILES3)
ActionOverride("bdvichan",Enemy())
~ EXIT
END

IF ~  Global("BD_DIE_VICHAND","LOCALS",2)
~ THEN BEGIN 23 // from:
  SAY #65732 /* ~Не часто Одессейрон благодарит союзников, но ты помог мне совершить мою месть. (Не совершил, это ОЧЕНЬ важно. Поспособствовал, возможно.)~ [BD65732] */
  IF ~~ THEN REPLY #65735 /* ~Спасибо, Эдвин. Я был рад помочь.~ */ GOTO 24
  IF ~~ THEN REPLY #65736 /* ~Это вышло скорее случайно, но - всегда пожалуйста.~ */ GOTO 24
  IF ~~ THEN REPLY #65737 /* ~Я сделал это для себя, а не для тебя.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1 23.2
  SAY #65733 /* ~Я хотел бы отметить твою помощь, как бы то ни было. Одессейрон всегда вознаграждает за верное служение. Этот предмет напоминает мне о днях в Тэе. Я дарю его тебе.~ */
  IF ~~ THEN REPLY #65738 /* ~Я тронут. Спасибо.~ */ DO ~GiveItemCreate("BDROBE05",Player1,0,0,0)
~ GOTO 25
  IF ~~ THEN REPLY #65739 /* ~Я всегда принимаю любые ценные вещи, которые мне предлагают.~ */ DO ~GiveItemCreate("BDROBE05",Player1,0,0,0)
~ GOTO 25
  IF ~~ THEN REPLY #65740 /* ~Это мудро с твоей стороны - ценить моё пожертвование.~ */ DO ~GiveItemCreate("BDROBE05",Player1,0,0,0)
~ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0 24.1 24.2
  SAY #65734 /* ~Хватит сентиментальности! (Хватит, чтобы живот вывернуть!) Поспешим.~ [BD65734] */
  IF ~~ THEN DO ~SetGlobal("BD_DIE_VICHAND","LOCALS",3)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #43620 /* ~Что угодно станет благословением, если я пересеку дорогу Вичанду.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD200","GLOBAL",3)
SetGlobal("BD2100GL","GLOBAL",3)
SetGlobal("bd_sdd200_edwin","bd2100",1)
StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdcutgl4",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #43623 /* ~Нет! Не завершай это заклинание...~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #43624 /* ~Проклятье. Это будет очень неприятно.~ */
  IF ~  OR(3)
!Global("bd_sdd200_wynan","global",0)
!See("BDBF1")
Dead("BDBF1")
~ THEN EXTERN ~BDWYNAN~ 22
  IF ~  Global("bd_sdd200_wynan","global",0)
See("BDBF1")
!Dead("BDBF1")
~ THEN EXTERN ~BDBF1~ 2
END

IF ~~ THEN BEGIN 29 // from:
  SAY #43627 /* ~Вичанд внедрил механизм защиты в зачарованный камень для таких случаев! Уничтожение ослабляющего поля высвобождает стража из негативной энергии!~ */
  IF ~~ THEN DO ~AddXPObject(Player1,3000)
AddXPObject(Player2,3000)
AddXPObject(Player3,3000)
AddXPObject(Player4,3000)
AddXPObject(Player5,3000)
AddXPObject(Player6,3000)
AddJournalEntry(61739,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #43442 /* ~Мне уже встречались эти знаки... У Каэлар был похожий проект до того, как мы, э-э, расстались. За всей этой магией стоит — эта змея, Вичанд!~ */
  IF ~~ THEN EXTERN ~BDBF2~ 2
END

IF ~~ THEN BEGIN 31 // from:
  SAY #43451 /* ~Чем дольше оставлять его присмотра, тем хуже. Поле будет расти в размерах и интенсивности. Вскоре в этом форте все умрут или окажутся при смерти. Чтобы остановить его воздействие, нам понадобится оригинальное заклинание Вичанда для зачарования камня.~ */
  IF ~~ THEN EXTERN ~BDBF2~ 3
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALID~ 74
END

IF ~~ THEN BEGIN 32 // from:
  SAY #46583 /* ~Не стесняйтесь проверить свою теорию, но, прошу, сделайте нам любезность, подождите, пока не будет других достойных поблизости.~ [BD46583] */
  IF ~~ THEN EXTERN ~BDELANDR~ 2
END

IF ~~ THEN BEGIN 33 // from:
  SAY #46716 /* ~Не говори мне, что вы, обезьяны, никогда не видели фэйр раньше? (Конечно, они этого не видели, Эдвин. Почему ты вообще спрашиваешь?) ~ [BD46716] */
  IF ~~ THEN GOTO 34
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 54
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #46718 /* ~A фэйр является неизбежным следствием избытка магической энергии в сочетании с бесконтрольным страхом. Скажем, Форт, полный обезьян, скрывающихся в своей грязи, пытаясь избежать подавляющей силы, которая стремится уничтожить их. Это только первое. Если обстоятельства не изменятся, будут и другие.~ [BD46718] */
  IF ~~ THEN EXTERN ~BDTHARAN~ 1
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 13
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT6","BD0114",1)
~ THEN BEGIN 35 // from:
  SAY #47211 /* ~Какой идиотизм, вы обезьяны меня запутали сейчас? (Почему я спрашиваю? Они ничего не знают, по крайней мере, ничего ценного...) ~ */
  IF ~~ THEN DO ~SetGlobal("BD_POINT6","BD0114",2)
~ EXIT
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 17
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 63
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 57
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT6","BD0114",1)
~ THEN BEGIN 36 // from:
  SAY #47212 /* ~Этот звук... Это не паук.~ [BD47212] */
  IF ~~ THEN DO ~SetGlobal("BD_POINT6","BD0114",2)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 63
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 57
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT6","BD0114",1)
~ THEN BEGIN 37 // from:
  SAY #47213 /* ~Кто-нибудь еще думает, что нам пора убираться отсюда? ~ */
  IF ~~ THEN DO ~SetGlobal("BD_POINT6","BD0114",2)
~ EXIT
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 57
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT6","BD0114",1)
~ THEN BEGIN 38 // from:
  SAY #47208 /* ~Ты мне нравишься, <CHARNAME>. Ты всегда посещаешь такие интересные места.~ [BD47208] */
  IF ~~ THEN DO ~SetGlobal("BD_POINT6","BD0114",2)
~ EXIT
END

IF ~  Dead("BDYMORI")
AreaCheck("BD2000")
Global("KNOW_VELSHAROON","GLOBAL",0)
NearLocation(Myself,4089,408,10)
~ THEN BEGIN 39 // from:
  SAY #50066 /* ~О, это восхитительно. Да! Действительно восхитительно.~ [BD50066] */
  IF ~~ THEN REPLY #50067 /* ~Что такое, Эдвин?~ */ GOTO 40
  IF ~~ THEN REPLY #50068 /* ~Я не нахожу ничего восхитительного в нежити.~ */ GOTO 40
  IF ~~ THEN REPLY #50069 /* ~Объяснись, маг.~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0 39.1 39.2
  SAY #50070 /* ~Символы, вырезанные на этой жертвенной плоти - это знаки Велшаруна, Лорда Забытых! Кто-то нашёл этим телам хорошее применение. Они не могли сами восстать. Некромант здесь, среди жителей Бриджфорта. Это хорошо, слишком хорошо.~ [BD50070] */
  IF ~~ THEN DO ~SetGlobal("KNOW_VELSHAROON","GLOBAL",1)
~ UNSOLVED_JOURNAL #50534 /* ~Забота о мёртвых

Мне стоит вернуться в Бриджфорт и поговорить с Джунией.

В лесу мне посчастливилось найти тело Юмори, которое было изуродованно, как часть какого-то тёмного ритуала. Похоже на то, что священник Велшаруна, лорд покинутого склепа, устроил западню для меня и использовал тело Юмори в качестве приманки. Мне стоит снова поговорить с Джунией.~ */ EXIT
END

IF ~  Global("bd_edwin_reputation_warning","GLOBAL",1)
~ THEN BEGIN 41 // from:
  SAY #60592 /* ~Мне нужно сказать тебе одну вещь, <CHARNAME>.~ [BD60592] */
  IF ~~ THEN REPLY #60593 /* ~Конечно, Эдвин. Чем я могу помочь?~ */ DO ~SetGlobal("bd_edwin_reputation_warning","GLOBAL",2)
~ GOTO 43
  IF ~~ THEN REPLY #60594 /* ~Только одну? Пожалуй, это станет приятным разнообразием.~ */ DO ~SetGlobal("bd_edwin_reputation_warning","GLOBAL",2)
~ GOTO 42
  IF ~~ THEN REPLY #60595 /* ~Я знаю, что ты хочешь сказать, Эдвин. Мы слишком много времени тратим на то, чтобы оправдать ожидания окружающих, и слишком мало, чтобы достигать собственных целей.~ */ DO ~SetGlobal("bd_edwin_reputation_warning","GLOBAL",2)
~ GOTO 44
  IF ~~ THEN REPLY #60596 /* ~Давай, только быстро.~ */ DO ~SetGlobal("bd_edwin_reputation_warning","GLOBAL",2)
~ GOTO 43
END

IF ~~ THEN BEGIN 42 // from: 41.1
  SAY #60597 /* ~Обезьянка считает себя умной. Как мило. Можешь взять с полки пирожок. А теперь давай к делу.~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 41.0 41.3 42.0 44.0
  SAY #60598 /* ~Мне не нравится то, что мы делаем. Слава Тей и моя, то есть, НАША сила... Вот, что действительно важно. А ты пренебрегаешь этими вещами. Не думай, что я закрою на это глаза. Я не стану этого больше терпеть.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 44 // from: 41.2
  SAY #60599 /* ~А ты догадливый, <CHARNAME>. Намного более смышлёный, чем эти другие обезьяны. То, что ты говоришь - правда.~ */
  IF ~~ THEN GOTO 43
END

IF ~  GlobalLT("bd_edwin_talk","global",3)
OR(3)
AreaCheck("bd1000")
AreaCheck("bd2000")
AreaCheck("bd7100")
~ THEN BEGIN 45 // from:
  SAY #42231 /* ~Я хочу поговорить с тобой. Это важно и не может ждать. Про Каэлар и ее... предательство. Когда мы первый раз о ней заговорили, гнев извратил мои слова.~ [BD42231] */
  IF ~~ THEN REPLY #42232 /* ~Это может подождать, Эдвин? Мои мысли сейчас заняты другим.~ */ GOTO 61
  IF ~~ THEN REPLY #42233 /* ~Ты всё-таки решился противостоять ей?~ */ DO ~SetGlobal("bd_edwin_talk","global",3)
~ GOTO 48
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #42234 /* ~Как именно она предала тебя?~ */ DO ~SetGlobal("bd_edwin_talk","global",3)
~ GOTO 47
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #42234 /* ~Как именно она предала тебя?~ */ DO ~SetGlobal("bd_edwin_talk","global",3)
~ GOTO 46
  IF ~~ THEN REPLY #42235 /* ~Цепляйся за эту ярость, Эдвин. Развивай свой гнев. Он послужит нам, когда мы сразимся с Сияющей Леди.~ */ DO ~SetGlobal("bd_edwin_talk","global",3)
~ GOTO 58
END

IF ~~ THEN BEGIN 46 // from: 45.3
  SAY #42236 /* ~Это я не намерен обсуждать.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 45.2
  SAY #42237 /* ~Предательство... не было ее. Она вела себя согласно природе. Истинность истории начинается с трех других Красных Волшебников: Ровена, Ахдзекхаррина и Вичанда.~ */
  IF ~~ THEN GOTO 49
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDVICONJ~ 6
END

IF ~~ THEN BEGIN 48 // from: 45.1 46.0 53.2 55.0 56.0 57.0 58.0
  SAY #42238 /* ~Мы должны тщательно обдумать наш ход. Сила Каэлар велика, и она растет с каждым часом.~ */
  IF ~~ THEN REPLY #42239 /* ~Это еще одна причина почему нужно сразится с ней как можно скорее.~ */ GOTO 60
  IF ~~ THEN REPLY #42240 /* ~У меня сейчас правда нет времени на это, Эдвин.~ */ GOTO 61
  IF ~~ THEN REPLY #42241 /* ~Ты хочешь, чтобы мы повернули назад? Бежали во Врата Балдура, поджав хвост?~ */ GOTO 59
END

IF ~~ THEN BEGIN 49 // from: 47.0
  SAY #42242 /* ~Несколько недель назад мы получили сообщение, что Каэлар Аргент ищет волшебников для укрепления рядов освободителей. Нас мало интересовало разношерстность ее теологии, которую она проповедовала, но она была готова щедро заплатить за наши таланты.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #42243 /* ~Мы отправились в Драконье Копье и встретились с Сияющей Леди, лично узрев ее легендарную харизму. Вичанд и Ахдзекхаррин сразу присоединились к ней.~ */
  IF ~~ THEN DO ~AddJournalEntry(59646,QUEST)
~ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #42244 /* ~Меня с Ровеной не заманили так легко. Когда Ровена отказалась встать на колени перед Каэлар без надлежащего искупления за такое унижение, ее один из лейтенантов.~ */
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #42245 /* ~Полагаю, ты заступился за подругу и отомстил за нее?~ */ EXTERN ~BDVICONJ~ 7
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #42245 /* ~Полагаю, ты заступился за подругу и отомстил за нее?~ */ GOTO 52
  IF ~~ THEN REPLY #42246 /* ~И ты бежал, как побитая собака.~ */ GOTO 53
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #42247 /* ~Ты хочешь отомстить за погибшую подругу.~ */ EXTERN ~BDRASAAJ~ 8
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #42247 /* ~Ты хочешь отомстить за погибшую подругу.~ */ GOTO 55
END

IF ~~ THEN BEGIN 52 // from: 51.1
  SAY #42248 /* ~Э-э, не совсем...~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 53 // from: 51.2 54.2
  SAY #42249 /* ~Побитые собаки прижимаются к земле и остаются на месте. Умный зверь изображает преданность, когда вражеский меч приставлен к его горлу, а потом исчезает, когда враг отводит взгляд.~ */
  IF ~~ THEN REPLY #42250 /* ~Спасибо, что рассказал мне свою историю, друг мой.~ */ GOTO 57
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #42251 /* ~Почуяв опасность, ты выбрал дорогу труса. Ничего удивительного.~ */ EXTERN ~BDSAFANJ~ 36
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #42251 /* ~Почуяв опасность, ты выбрал дорогу труса. Ничего удивительного.~ */ GOTO 48
  IF ~~ THEN REPLY #42252 /* ~Мудрый человек не падает духом и продолжит бороться в другой раз.~ */ GOTO 56
END

IF ~~ THEN BEGIN 54 // from: 52.0
  SAY #42253 /* ~Точнее, я преклонил колени перед ведьмой, а затем сбежал из Драконьего Копья при первой же возможности.~ */
  IF ~~ THEN REPLY #42254 /* ~Спасибо, что рассказал мне свою историю, друг мой.~ */ GOTO 57
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #42255 /* ~Ты бежал, как побитая собака, вот что ты хочешь сказать.~ */ EXTERN ~BDSAFANJ~ 36
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #42255 /* ~Ты бежал, как побитая собака, вот что ты хочешь сказать.~ */ GOTO 53
  IF ~~ THEN REPLY #42256 /* ~Может быть ты и трус, Одессейрон, но не дурак.~ */ GOTO 56
END

IF ~~ THEN BEGIN 55 // from: 51.4
  SAY #42257 /* ~Что?.. В смысле... да, конечно, я бы хотел отомстить за Ровену. Не сомневайся в чести Одессейрона.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 56 // from: 53.3 54.3
  SAY #42258 /* ~Тэйцы — мастера выживания, а Красные Волшебники и подавно. Но то, что мы делаем сейчас, противоречит этому основному инстинкту.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 57 // from: 53.0 54.0
  SAY #42259 /* ~Я рассказал тебе ее не просто так. Мы, тэйцы, оцениваем нашего врага, проверяем его силу, отступаем, если нужно, но мы всегда, всегда готовы нанести удар.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 58 // from: 45.4
  SAY #42260 /* ~Немногие испытывают гнев, как я, <CHARNAME>. Тем не менее, только глупцы подчиняются ему.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 59 // from: 48.2
  SAY #42261 /* ~Как говорил Алвеус Малкантер: «Мудрый генерал не рвется на передовую». Подумай над этим.~ [BD42261] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 60 // from: 48.0
  SAY #42263 /* ~Так и есть. Но тебе нужно быть не падающим молотом, а тем, кто держит его — следи за тем, чтобы не сделать наиболее ценную фигуру самой уязвимой. И, хотя я не хочу это признавать, но ты у нас сильнейшая фигура на этом игровом поле.~ [BD42263] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 61 // from: 45.0 48.1
  SAY #42264 /* ~Это может подождать, но не долго.~ [BD42264] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 62 // from:
  SAY #47483 /* ~Ты собираешься тратить моё время, слушая, как эти обезьяны обмениваются своими экскрементами? (Ещё раз зачем я объединился с этим глупцом?)~ */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 4
END

IF ~~ THEN BEGIN 63 // from:
  SAY #47665 /* ~Он считает себя способным думать! Разве это не восхитительно?~ */
  IF ~~ THEN EXTERN ~BDRAVOC~ 6
END

IF ~~ THEN BEGIN 64 // from:
  SAY #62132 /* ~Выбранный тобой путь пахнет смертью или того хуже! Почему ты здесь задерживаешься? Из вредности? Тогда поступай, как хочешь - я ни минуты не буду больше терпеть это зловоние.~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 34
END

IF ~~ THEN BEGIN 65 // from:
  SAY #62133 /* ~Это гриб, тупая твоя башка.~ */
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDMYCELD~ 11
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 119
END

IF ~~ THEN BEGIN 66 // from:
  SAY #40057 /* ~Знакомую магию. Это вклад предательской свиньи, Вичанд! (Месть — не за горами...)~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from:
  SAY #40069 /* ~Теперь он «Мастер» Вичанд?~ */
  IF ~~ THEN EXTERN ~BDBSENT1~ 5
END

IF ~~ THEN BEGIN 68 // from:
  SAY #40075 /* ~Я тебе отвалю, облезлая обезьяна!~ */
  IF ~~ THEN DO ~ChangeSpecifics("BDBSENT1",HOSTILES3)
ActionOverride("BDBSENT1",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 69 // from:
  SAY #42753 /* ~Основа, на которой Сияющая Леди создала свой крестовых поход. Уверенный голос, несколько незначительных иллюзий — обезьяны проглатывают это.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 15
END

IF ~~ THEN BEGIN 70 // from:
  SAY #36017 /* ~Бесполезно для ТЕБЯ, может быть. Но не для зоркого исследовательского взгляда Красного Волшебника...~ */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 12
END

IF ~~ THEN BEGIN 71 // from:
  SAY #37015 /* ~О, да, Великие Герцоги Врат Балдура, эти безупречные источники правды и честности. (И она еще называет освободителей бездумными!)~ [BD37015] */
  IF ~~ THEN EXTERN ~BDBARGHE~ 50
END

IF ~~ THEN BEGIN 72 // from:
  SAY #34900 /* ~О да, Великие Герцоги Врат Балдура, эти все безупречные источники являются правдивыми и честными. (И он называет освободителей безмозглыми!)~ [BD34900] */
  IF ~~ THEN EXTERN ~BDBARGHE~ 50
END

IF ~~ THEN BEGIN 73 // from:
  SAY #65116 /* ~Вы, обезьяны, только бегаете туда-сюда. Умные люди игнорируют засранцев и идут к своей цели, используя все доступные средства.~ */
  IF ~~ THEN EXTERN ~BDFFMERC~ 2
END

IF ~~ THEN BEGIN 74 // from:
  SAY #45045 /* ~М-м-м, дай подумать. Конечно, это так очевидно! Ответ — ПЧЁЛЫ!~ [BD45045] */
  IF ~~ THEN EXTERN ~BDVIDYAD~ 10
END

IF ~~ THEN BEGIN 75 // from:
  SAY #50180 /* ~Очевидно, что ничего хорошего не ждёт нас за порогом. Это так трудно понять?~ [BD50180] */
  IF ~~ THEN EXTERN ~BDHALATA~ 16
END

IF ~~ THEN BEGIN 76 // from:
  SAY #51278 /* ~Должен ли я тратить время впустую на детские игры?~ */
  IF ~~ THEN EXTERN ~BDTRISTI~ 15
END

IF ~~ THEN BEGIN 77 // from:
  SAY #37896 /* ~Фу. Банальное оправдание своего эгоизма... то, что, по правде говоря, не требует рационализации. Ты говоришь как арфист.~ [BD37896] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut39",FALSE)
~ EXIT
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BDJAHEIJ~ 54
END

IF ~~ THEN BEGIN 78 // from:
  SAY #64959 /* ~Красный Волшебник...? Это Ахдзехаррин, вот коварный лис! Если у него было время, чтобы подготовить заклинание, вы, обезьяны, должны забыть про ворота и начать биться головой о стены - это даст тот же результат.~ [BD64959] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 41
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 170
END

IF ~~ THEN BEGIN 79 // from:
  SAY #38212 /* ~И что же нам надо сделать, тупая обезьяна? Освободить этих монстров? Скажи мне, почему ты до сих пор терпишь это существо, <CHARNAME>?~ */
  IF ~~ THEN EXTERN ~BDMORRUK~ 0
END

IF ~~ THEN BEGIN 80 // from:
  SAY #61336 /* ~И побыстрее, ты, нерасторопная обезьяна!~ */
  IF ~~ THEN EXTERN ~BDHELDMO~ 4
END

IF ~~ THEN BEGIN 81 // from:
  SAY #38539 /* ~Столь очевидный обман не собьет с толку даже обезьяну. Любой, обладающий хоть какой-нибудь чувствительностью, ощутит инфернальную силу Первого Круга Ада, которую излучает это место.~ */
  IF ~~ THEN EXTERN ~BDDELANC~ 76
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BDJAHEIJ~ 56
END

IF ~~ THEN BEGIN 82 // from:
  SAY #38749 /* ~Давненько я не пересекал инфернальные планы... Эх, старые, добрые времена.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 83 // from:
  SAY #39817 /* ~Мудро уважать мистическую мощь Одессейрона. А ты, дьявол — ты меня съешь? Величайший сын Тэя Эдвин Одессейрон слишком острое блюдо, даже для тебя. Может ли дьявол подавиться аж до смерти? Попробуй меня и узнаешь.~ [BD39817] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 38
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 39
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 40
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 41
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 84 // from:
  SAY #38999 /* ~Авернус — подходящий дом для такого отродья, как ты.~ [BD38999] */
  IF ~~ THEN EXTERN ~BDSAFANJ~ 102
END

IF ~~ THEN BEGIN 85 // from:
  SAY #39002 /* ~О чём ты говоришь, гнусная обезьяна? Ты серьезно полагаешь, что я соглашусь на это, это... это... ЭТО? (Где слова, когда они нужны, Одессейрон?)~ [BD39002] */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 85.0
  SAY #39003 /* ~Нет! Одессейрон не будет брошен, как банановые шкурки!~ [BD39003] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  Global("BD_Sacrifice_Edwin","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 87 // from:
  SAY #39044 /* ~Кто-нибудь мелочный, возможно, возненавидел тебя за то, что его отдали на службу дьяволу, <CHARNAME>. Но я знаю, что ты никогда не позволил<PRO_HIMHER> бы этому рогатому бабуину поглощать вкусную тэйскую плоть Одессейронов.~ [BD39044] */
  IF ~  !Global("bd_thrix_mark_edwin","global",1)
~ THEN REPLY #39045 /* ~Я рад<PRO_HIMHER>, что ты не такой.~ */ DO ~SetGlobal("BD_Sacrifice_Edwin","bd4500",3)
~ GOTO 88
  IF ~  Global("bd_thrix_mark_edwin","global",1)
~ THEN REPLY #39045 /* ~Я рад<PRO_HIMHER>, что ты не такой.~ */ DO ~SetGlobal("BD_Sacrifice_Edwin","bd4500",3)
~ GOTO 92
  IF ~  !Global("bd_thrix_mark_edwin","global",1)
~ THEN REPLY #39046 /* ~Конечно, ты прав, Эдвин. Но больше никогда не говори о вкусной тэйской плоти, пожалуйста.~ */ DO ~SetGlobal("BD_Sacrifice_Edwin","bd4500",3)
~ GOTO 89
  IF ~  Global("bd_thrix_mark_edwin","global",1)
~ THEN REPLY #39046 /* ~Конечно, ты прав, Эдвин. Но больше никогда не говори о вкусной тэйской плоти, пожалуйста.~ */ DO ~SetGlobal("BD_Sacrifice_Edwin","bd4500",3)
~ GOTO 92
  IF ~  !Global("bd_thrix_mark_edwin","global",1)
NumInPartyAliveGT(2)
~ THEN REPLY #39047 /* ~Если так хочется верить в это, продолжай. Мне всё равно.~ */ DO ~SetGlobal("BD_Sacrifice_Edwin","bd4500",3)
~ GOTO 90
  IF ~  Global("bd_thrix_mark_edwin","global",1)
NumInPartyAliveGT(2)
~ THEN REPLY #39047 /* ~Если так хочется верить в это, продолжай. Мне всё равно.~ */ DO ~SetGlobal("BD_Sacrifice_Edwin","bd4500",3)
~ GOTO 92
  IF ~  !Global("bd_thrix_mark_edwin","global",1)
NumInPartyAlive(2)
~ THEN REPLY #39047 /* ~Если так хочется верить в это, продолжай. Мне всё равно.~ */ DO ~SetGlobal("BD_Sacrifice_Edwin","bd4500",3)
~ GOTO 91
  IF ~  Global("bd_thrix_mark_edwin","global",1)
NumInPartyAlive(2)
~ THEN REPLY #39047 /* ~Если так хочется верить в это, продолжай. Мне всё равно.~ */ DO ~SetGlobal("BD_Sacrifice_Edwin","bd4500",3)
~ GOTO 92
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #39048 /* ~И правильно делаешь.~ [BD39048] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 89 // from: 87.2
  SAY #39049 /* ~Как пожелаешь. (Ты не представляешь, что теряешь.)~ [BD39049] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 90 // from: 87.4
  SAY #39050 /* ~Конечно, конечно. Ты прячешься под маской безразличия ради всех этих обезьян. Мне нравится твой изощренный ум.~ [BD39050] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 91 // from: 87.6
  SAY #39051 /* ~Мудро прятаться под маской безразличия. Никогда не знаешь, кто может наблюдать за нами издалека, но лучше всего, чтобы они не подозревали мою истинную ценность для тебя.~ [BD39051] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 92 // from: 87.1 87.3 87.5 87.7
  SAY #69991 /* ~Ни один демон не смеет вставать на пути могущества Красного Волшебника Тэйя! Если ты будешь рядом, ты увидишь как я без труда раздавлю его, когда этот безрассудный дьявол придёт за мной!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 93 // from:
  SAY #39331 /* ~И вот закончилась еще одна глава великой повести об Эдвине Одессейроне.~ [BD39331] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 94 // from:
  SAY #39400 /* ~Ты слабоумная обезьяна! Мир был готов встать на колени и поцеловать наши ноги, а ты вытворяешь такое? Ты всё испортил<PRO_HIMHER>!~ [BD39400] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 95 // from:
  SAY #53279 /* ~У этого дикого дитя есть претензии ко мне? Вот это забавно.~ */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 223
END

IF ~~ THEN BEGIN 96 // from:
  SAY #53291 /* ~Ох, прошу. Скажи, ты же не думаешь... что этот бред остроухой мартышки заслуживает твоего внимания, <CHARNAME>.~ */
  IF ~~ THEN REPLY #53292 /* ~Внимания, возможно. Но это моё решение.~ */ EXTERN ~BDNEERAJ~ 227
  IF ~~ THEN REPLY #53293 /* ~Похоже на то, что это она или ты, Эдвин. И я могу ей полностью доверять.~ */ GOTO 97
  IF ~~ THEN REPLY #53294 /* ~Я уделил<PRO_HIMHER> ей внимания, которого она заслуживает. Здесь мы расстаёмся, Нира.~ */ EXTERN ~BDNEERAJ~ 228
END

IF ~~ THEN BEGIN 97 // from: 96.1
  SAY #53295 /* ~Ты выбираешь эту необузданную простофилю вместо Красного Волшебника Тэя?~ */
  IF ~~ THEN GOTO 98
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #53296 /* ~Огромная ошибка, <CHARNAME>. О которой ты пожалеешь (О, да, <PRO_HESHE> пожалеет.)~ */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 225
END

IF ~~ THEN BEGIN 99 // from:
  SAY #53303 /* ~Ты поступил мудро, <CHARNAME>. (Фе, они точно горилла среди шимпанзе, не так ли? Да, так и есть...)~ */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 228
END

IF ~~ THEN BEGIN 100 // from:
  SAY #40250 /* ~Гном говорит о сахуагинах, о дефективной водной расе. (Однако, не настолько дефективных, как те слабоумные, что окружают красных волшебников!)~ */
  IF ~~ THEN EXTERN ~BDLADLE~ 10
END

IF ~~ THEN BEGIN 101 // from:
  SAY #41515 /* ~Ты еще спрашиваешь? Эта обезьяна безумна, это очевидно.~ */
  IF ~~ THEN EXTERN ~BDFERRUS~ 25
END

IF ~~ THEN BEGIN 102 // from:
  SAY #56477 /* ~Ещё несколько мёртвых обезьян мало что изменит.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 143
END

IF ~~ THEN BEGIN 103 // from:
  SAY #50206 /* ~Монах прав. Нам нужно найти укрытие, откуда мы сможем наблюдать за развитием событий без страха быть обнаруженными.~ */
  IF ~~ THEN EXTERN ~BDRASAAJ~ 129
END

IF ~~ THEN BEGIN 104 // from:
  SAY #56731 /* ~Очень любопытно. Хотелось бы услышать всё что ты помнишь про эту операцию.~ [BD56731] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 249
END

IF ~~ THEN BEGIN 105 // from:
  SAY #56733 /* ~Разум Красного Волшебника является мощнейшим из фортов. Стены которого настолько крепки, что способны сдерживать безграничную силу которая подвластна нам. А теперь, призрак. Расскажи мне всё о своей смерти. Не умалчивай даже о малейших деталях, особенно о кровавых.~ [BD56733] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 250
END

IF ~~ THEN BEGIN 106 // from:
  SAY #56743 /* ~Не будь таким самоуверенным. Если Красные Волшебники на самом деле что-то хотят от тебя, то ты падешь под их натиском - словно пшеница под косой.~ [BD56743] */
  IF ~~ THEN EXTERN ~BDADOY~ 7
END

IF ~~ THEN BEGIN 107 // from:
  SAY #56758 /* ~ Принесен в жертву интересам Тэйских магов. Болезненная смерть, но, может быть, его жертва не была напрасной.~ [BD56758] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 257
END

IF ~~ THEN BEGIN 108 // from:
  SAY #56767 /* ~Я не согласен с этим. Но уверен будет более лучшее время для этого аргумента.~ [BD56767] */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 259
END

IF ~~ THEN BEGIN 109 // from:
  SAY #60122 /* ~Хватит дурачиться. Они не это имеют в виду, и ты ЗНАЕШЬ это.~ [BD60122] */
  IF ~~ THEN EXTERN ~BDMURS~ 8
END

IF ~~ THEN BEGIN 110 // from:
  SAY #48044 /* ~Сразу видно, что это слабое существо не солдат. Я ел цыплят с более толстыми ногами, чем у него. Тем не менее он выглядит довольно смышлённым. Отправь его заниматься магией. Когда-то он может стать полезным.~ */
  IF ~~ THEN DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
SetGlobal("bd_sdd301_garrold_skill","global",1)
~ EXTERN ~BDGARROL~ 3
END

IF ~~ THEN BEGIN 111 // from:
  SAY #48402 /* ~Не думай о них, как о больных, а как о заинтересованных покупателях. Только дурак упустил бы такую возможность для получения прибыли.~ */
  IF ~~ THEN EXTERN ~BDDOSIA~ 25
END

IF ~~ THEN BEGIN 112 // from:
  SAY #58552 /* ~Я бы такое почитал. Мне любопытно, как мелкие мужчины и женщины удовлетворяют своих... богов.~ */
  IF ~~ THEN EXTERN ~BDHYRETH~ 15
END

IF ~~ THEN BEGIN 113 // from:
  SAY #63813 /* ~После того, как мы покинем это место, мы пойдём сражаться с Сияющей Леди, Каэлар Аргент. Возможно, вы могли бы помочь нам в этом?~ */
  IF ~~ THEN EXTERN ~BDCOLDH~ 33
END

IF ~~ THEN BEGIN 114 // from:
  SAY #66641 /* ~Ты не знаешь «Сияющую Леди», как знаю я, женщина. Мы не в состоянии отвергать союзников, какими бы неприятными ты их ни находила - если мы хотим одержать победу.~ */
  IF ~~ THEN GOTO 115
END

IF ~~ THEN BEGIN 115 // from: 114.0
  SAY #66642 /* ~Благодарю вас, Мастер Колдхерт. Мы снова встретимся, когда мой путь вновь пересечётся с «Сияющей Леди».~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 116 // from:
  SAY #63824 /* ~В самом деле? *вздох* Лич ищет пять амулетов, принадлежавших его бывшим коллегам, дварфским священникам Ордена Талхунда Тайного Света Думатойна. Если я смог вспомнить это, ты можешь справиться не хуже.~ [BD63824] */
  IF ~~ THEN EXTERN ~BDCOLDH~ 17
END
