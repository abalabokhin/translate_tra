// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAREVO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAREVO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #1643 /* ~Здравствуй! Полагаю, ты здесь совсем недавно. Меня зовут Коверас, я распространяю знания, как и ты. Я искал тебя с момента своего прибытия. У меня есть жизненно важные сведения, которыми я хотел бы поделиться с тобой наедине. Желаешь ли ты меня выслушать?~ */
  IF ~~ THEN REPLY #1648 /* ~Мне не нужны никакие сведения, я и так всё знаю.~ */ GOTO 1
  IF ~~ THEN REPLY #1649 /* ~Конечно, где мы можем поговорить?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1644 /* ~Ну и ладно. Занимайся своими делами.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1645 /* ~Просто следуй за мной.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1646 /* ~Так ты идешь?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #1647 /* ~Когда-то я работал с твоим отцом, Горионом. Я доставлял от него послания в Вотердип его друзьям Арфистам. Я опечален его смертью, но именно поэтому я здесь. Он хотел, чтобы у тебя было его старое фамильное кольцо и то небольшое количество золота, которым он располагал. Думаю, ты уже знаешь о присутствии Железного Трона здесь, в Кендлкипе. Я не могу помочь тебе справиться с ними, так как должен уведомить об этом своих покровителей на севере. Я знаю, Горион гордился бы, видя, что ты продолжаешь его дело. А теперь мне нужно идти. Может быть, вскоре мы еще встретимся.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2313 /* ~Для меня большая честь находиться здесь, в обществе столь уважаемых дам и господ. Я вступаю в свою новую должность с полным осознанием связанных с ней обязанностей, каковых у меня теперь будет немало.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #2314 /* ~Прежде всего, я хотел бы обратиться ко многим вопросам, уже прозвучавшим ранее. Слухи о проводящейся в Амне военной мобилизации полностью верны, так же как и участие в этом отрядов Зентарима. Но не стоит паниковать, мы далеко не беззащитны. Хотя недавние попытки зентийцев лишить нас железа, важнейшего военного ресурса, ослабили нас, но не сломили. После убийства моего отца, я унаследовал управление западным отделением Железного Трона. У них большой запас железа и его хватит на все наши нужды. Я передам его городу, и вы сможете распорядиться им на свое усмотрение. К сожалению, наш лучший военачальник сейчас лежит на смертном одре и это тяжелый удар для города. Дабы убедиться, что Пламенный Кулак находиться под надежным командованием, я лично возглавлю наемный полк с разрешения его нынешнего главнокомандующего Анджело.~ */
  IF ~~ THEN EXTERN ~BELT~ 5
END

IF ~~ THEN BEGIN 7 // from:
  SAY #2315 /* ~Вместо того чтобы ждать, пока война докатится до нас, мы сами начнем военные действия. С помощью Пламенного Кулака мы сможем легко захватить Нашкель, а затем быстро укрепить горный проход через Облачные Вершины. Что?! Кто смеет прерывать меня?!~ */
  IF ~~ THEN DO ~EraseJournalEntry(26843)
EraseJournalEntry(26845)
SetGlobal("NobleDopple","GLOBAL",1)
TriggerActivation("Door0200",FALSE)
TriggerActivation("Door0109a",FALSE)
TriggerActivation("Door0109b",FALSE)
TriggerActivation("Door0111",FALSE)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 13 even though they appear after this state */
~  Dead("Liia")
Dead("Belt")
AreaCheck("AR0108")
!Global("SarevokBehavior","GLOBAL",3)
~ THEN BEGIN 8 // from:
  SAY #2316 /* ~Великие Герцоги мертвы, убиты ассасинами среди нас. Смотрите туда! Вот — убийца руководителей Железного Трона! Это должно быть часть заговора. Нельзя оставлять убийцу в живых! Уничтожьте убийцу! Уничтожьте! У тебя ничего НЕ ВЫШЛО, <CHARNAME>!~ */
  IF ~~ THEN DO ~SetGlobalTimerRandom("EndGame","GLOBAL",ONE_MINUTE,THREE_MINUTES)
SetGlobal("SarevokBehavior","GLOBAL",3)
EraseJournalEntry(31462)
EraseJournalEntry(31464)
TriggerActivation("Door0200",FALSE)
TriggerActivation("Door0109a",FALSE)
TriggerActivation("Door0109b",FALSE)
TriggerActivation("Door0111",FALSE)
CreateCreature("ANGELO",[468.665],NE)
ActionOverride("Angelo",Enemy())
CreateCreature("FLAME",[941.714],NW)
CreateCreature("FLAME",[890.756],NW)
CreateCreature("FLAME",[606.185],S)
CreateCreature("FLAME",[576.199],S)
CreateCreature("FLAME",[411.675],NE)
CreateCreature("FLAME",[454.709],NE)
Shout(2)
Enemy()
AttackOneRound(NearestEnemyOf(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #2317 /* ~Это преступн<PRO_MANWOMAN>, что разыскивается за многочисленные убийства. ПРИКОНЧИТЕ <PRO_HISHER>!~ */
  IF ~~ THEN EXTERN ~LIIA~ 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #2318 /* ~Тебе можно и не читать этот документ, но поскольку я вижу, что у тебя туго с мозгами, чтобы последовать моему совету, я просто снесу тебе голову.~ */
  IF ~~ THEN DO ~SetGlobal("SarevokBehavior","GLOBAL",4)
TriggerActivation("Door0200",FALSE)
TriggerActivation("Door0109a",FALSE)
TriggerActivation("Door0109b",FALSE)
TriggerActivation("Door0111",FALSE)
SetGlobalTimer("SarevokRun","GLOBAL",TWO_MINUTES)
Shout(2)
Enemy()
AttackOneRound(NearestEnemyOf(Myself))
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 13 even though they appear after this state */
~  GlobalTimerExpired("SarevokRun","GLOBAL")
Global("SarevokBehavior","GLOBAL",4)
~ THEN BEGIN 11 // from:
  SAY #2319 /* ~Мы с тобой еще не закончили, <CHARNAME>. Я убью тебя так же, как убил тогда Гориона. Ты не узнаешь покоя, покуда я жив.~ [SAREV02] */
  IF ~~ THEN DO ~SetGlobal("SarevokBehavior","GLOBAL",1)
ChangeAIScript("",OVERRIDE)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("EndCut01",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #2320 /* ~Твоя смерть близка, брат. Тебе не удастся спрятаться за спины друзей, этот бой будет только между тобой и мной. Такова воля нашего отца, чтобы двое его детей сошлись в смертельной схватке. Ты обладаешь большой силой, но мы с тобой одной крови. Сейчас мы выясним, кто из нас сильнее.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("SarevokBehavior","GLOBAL",2)
~ THEN BEGIN 13 // from:
  SAY #9304 /* ~Ты действительно из моей семьи. Еще никто не прожил достаточно долго, чтобы всерьез противостоять мне. Впрочем, это никак не повлияет на исход событий. В конце концов, я возьму верх, и над Королевствами взойдет заря новой эпохи.~ [SAREV01] */
  IF ~~ THEN REPLY #9305 /* ~Ты безумен! Что ты надеешься получить, возродив мертвого бога?~ */ GOTO 14
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #9306 /* ~Твой злой путь закончится здесь! Этот бог останется мертвым, и ты присоединишься к нему!~ */ GOTO 15
  IF ~~ THEN REPLY #9307 /* ~Должен быть иной путь, брат! Мы можем объединиться и противостоять этому злу вместе!~ */ GOTO 17
  IF ~~ THEN REPLY #9308 /* ~По какому праву ты претендуешь на владение новой эпохой? Что если я намереваюсь отобрать ее у тебя?~ */ GOTO 18
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #9325 /* ~Твой злой путь закончится здесь! Этот бог останется мертвым, и ты присоединишься к нему!~ */ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #9309 /* ~Отец Баал мертв, но резня, которую я устрою, докажет, что я самый достойный его наследник. Она возродит его силу из праха. Когда я закончу свой труд, по улицам потекут кровавые ручьи!~ [SAREV05] */
  IF ~~ THEN REPLY #9311 /* ~Наследник? Божества, как известно, не делятся своей силой добровольно!~ */ GOTO 20
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #9312 /* ~Ты достоин лишь смерти, и обретешь ее от моей руки.~ */ GOTO 15
  IF ~~ THEN REPLY #9313 /* ~А если я докажу, что больше заслуживаю этой силы?~ */ GOTO 18
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #9316 /* ~Ты достоин лишь смерти, и обретешь ее от моей руки.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 13.1 14.1 17.1
  SAY #9310 /* ~Да, брат! Собери ярость в кулак, и мы завершим всё это, как и подобает нашему наследию. Встань передо мной! Встреться лицом к лицу с новым ВЛАДЫКОЙ УБИЙСТВ! Анджело! Тазок! Откройтесь, и давайте покончим с этим прямо сейчас!~ [SAREV12] */
  IF ~~ THEN DO ~SetGlobal("SarevokBehavior","GLOBAL",3)
TriggerActivation("Door0123",FALSE)
ActionOverride("Galdor",Enemy())
ActionOverride("Semaj",Enemy())
ActionOverride("Tazok",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.4 14.3 17.2
  SAY #9314 /* ~Да, брат! Собери свою ярость в кулак, и мы завершим всё это, как и подобает нашему наследию.. Встань передо мной! Встреться лицом к лицу с новым ВЛАДЫКОЙ УБИЙСТВ! Анджело! Тазок! Откройтесь, и давайте покончим с этим прямо сейчас!~ [SAREV12] */
  IF ~~ THEN DO ~SetGlobal("SarevokBehavior","GLOBAL",3)
TriggerActivation("Door0123",FALSE)
ActionOverride("Galdor",Enemy())
ActionOverride("Semaj",Enemy())
ActionOverride("Tazok",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.2
  SAY #9315 /* ~Неужели тебе до сих пор не ясно? Нет никакого великого зла, с которым надо сражаться, кроме как в нас самих!~ */
  IF ~~ THEN REPLY #9317 /* ~Но мне слышались голоса! Я чувствую влияние его тени! Он там!~ */ GOTO 19
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #9318 /* ~Сейчас меня волнует лишь зло в тебе! Ты не уйдешь отсюда живым!~ */ GOTO 15
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #9319 /* ~Сейчас меня волнует лишь зло в тебе! Ты не уйдешь отсюда живым!~ */ GOTO 16
  IF ~~ THEN REPLY #9320 /* ~Но вместе мы могли бы воспротивиться этому злу, независимо от его истока. Вместе мы могли бы стать сильнее!~ */ GOTO 21
END

IF ~~ THEN BEGIN 18 // from: 13.3 14.2
  SAY #9321 /* ~Ты хочешь отнять у меня мою судьбу? Вот уж действительно божественная дерзость! У тебя нет ни умений, ни знаний, чтобы лишить меня будущего! Я строил его долгие годы, пока тебе приходилось просиживать в библиотеке! В обычных войнах проливаются бесчисленные реки крови, и никакого божественного гнева не высвобождается. Лишь моя воля способна превратить крики умирающих в ту силу, что я ищу! Ты не сможешь взять на себя мою роль, как и я, не смогу отказаться от нее! Впрочем, вполне естественно для тебя пытаться это сделать, лишнее доказательство нашей с тобой родословной. Встань передо мной! Встреться лицом к лицу с новым ВЛАДЫКОЙ УБИЙСТВ! Анджело! Тазок! Откройтесь, и давайте покончим с этим прямо сейчас!~ [SAREV12] */
  IF ~~ THEN DO ~SetGlobal("SarevokBehavior","GLOBAL",3)
TriggerActivation("Door0123",FALSE)
ActionOverride("Galdor",Enemy())
ActionOverride("Semaj",Enemy())
ActionOverride("Tazok",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.0
  SAY #9322 /* ~Ты не слышишь ничего, кроме своего жалкого ума, который пытается постичь собственные способности! Баал мертв, и его сознание давно уже унесено небесными ветрами! Мне нужна лишь его сила, а не возрождение! Ты умрешь сегодня, пытаясь остановить меня! Встань передо мной! Встреться лицом к лицу с новым ВЛАДЫКОЙ УБИЙСТВ! Анджело! Тазок! Откройтесь, и давайте покончим с этим прямо сейчас!~ [SAREV12] */
  IF ~~ THEN DO ~SetGlobal("SarevokBehavior","GLOBAL",3)
TriggerActivation("Door0123",FALSE)
ActionOverride("Galdor",Enemy())
ActionOverride("Semaj",Enemy())
ActionOverride("Tazok",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 14.0
  SAY #9323 /* ~Тупица! Я не хочу ВОЗРОЖДАТЬ его силу, мне нужно лишь ПРОБУДИТЬ ее! С божественной кровью в своих жилах я намерен обрести власть над тем, что он так глупо потерял! Я СТАНУ Баалом. ЭТО... единственный приемлемый исход. Нам остается лишь завершить всё это... как и подобает нашему наследию. Встань передо мной! Встреться лицом к лицу с новым ВЛАДЫКОЙ УБИЙСТВ! Анджело! Тазок! Откройтесь, и давайте покончим с этим прямо сейчас!~ [SAREV12] */
  IF ~~ THEN DO ~SetGlobal("SarevokBehavior","GLOBAL",3)
TriggerActivation("Door0123",FALSE)
ActionOverride("Galdor",Enemy())
ActionOverride("Semaj",Enemy())
ActionOverride("Tazok",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 17.3
  SAY #9324 /* ~Мне некуда становиться сильнее, я уже силен! Это ты ничтожество, погубившее в себе убийцу. Я же своего ПРИРУЧИЛ и использую так, как считаю нужным! Бог мертв, но его сила цела и ждет лишь чьей-то воли. И воля эта будет моей, а все остальные падут. Выступи против своего брата! Встань передо мной! Встреться лицом к лицу с новым ВЛАДЫКОЙ УБИЙСТВ! Анджело! Тазок! Откройтесь, и давайте покончим с этим прямо сейчас!~ [SAREV12] */
  IF ~~ THEN DO ~SetGlobal("SarevokBehavior","GLOBAL",3)
TriggerActivation("Door0123",FALSE)
ActionOverride("Galdor",Enemy())
ActionOverride("Semaj",Enemy())
ActionOverride("Tazok",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #2920 /* ~А ты проницателен для старика. Ты знаешь, почему я здесь. Отдай мне свое приемное дитя, и никто не пострадает. Если будешь сопротивляться, расстанешься с жизнью!~ */
  IF ~~ THEN EXTERN ~GORION~ 4
END

IF ~~ THEN BEGIN 23 // from:
  SAY #2984 /* ~Мне жаль, что ты так думаешь, старик.~ */
  IF ~~ THEN EXTERN ~GORION~ 5
END

IF ~~ THEN BEGIN 24 // from:
  SAY #17334 /* ~Это преступн<PRO_MANWOMAN>, что разыскивается за многочисленные убийства. ПРИКОНЧИТЕ <PRO_HISHER>!~ */
  IF ~~ THEN EXTERN ~BELT~ 10
END

IF ~~ THEN BEGIN 25 // from:
  SAY #11814 /* ~Обвинять меня в государственной измене! Ты умрешь за свою дерзость! Великие Герцоги, давайте не будем церемониться. Используйте для удара свою самую сильную магию!~ */
  IF ~~ THEN DO ~SetGlobal("SarevokBehavior","GLOBAL",10)
Wait(1)
ActionOverride("Belt",ForceSpell(Player1,SAREVOK_STRIKE))
ActionOverride("Liia",ForceSpell(Player1,SAREVOK_STRIKE))
Wait(2)
Kill(Player1)
~ EXIT
END
