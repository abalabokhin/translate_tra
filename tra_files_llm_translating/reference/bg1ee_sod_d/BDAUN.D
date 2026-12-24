// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDAUN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDAUN~

IF ~~ THEN BEGIN 0 // from:
  SAY #39134 /* ~Я предложил ему свою душу в обмен на душу моей племянницы. Тебе не стоило возвращаться сюда, Каэлар. Я надеялся и молился, что ты сделаешь вывод из своих ошибок, что со временем ты станешь мудрее и скромнее.~ [BD39134] */
  IF ~~ THEN EXTERN ~BDHEPHER~ 20
END

IF ~~ THEN BEGIN 1 // from:
  SAY #39150 /* ~Каэлар, нет! Не делай этого!~ [BD39150] */
  IF ~~ THEN EXTERN ~BDBELHIF~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #39164 /* ~О, деточка, прошу, пожалуйста, не делай этого...~ [BD39164] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 65
END

IF ~  Global("bd_plot","global",570)
Dead("bdcaelar")
~ THEN BEGIN 3 // from:
  SAY #39176 /* ~Наконец-то я освободился из этой проклятой клетки. Скажи мне свое имя, <PRO_GIRLBOY>, чтобы я смог отблагодарить тебя.~ [BD39176] */
  IF ~~ THEN REPLY #39177 /* ~Я <CHARNAME>.~ */ DO ~SetGlobal("bd_plot","global",572)
OpenDoor("Door01")
~ GOTO 4
  IF ~~ THEN REPLY #39178 /* ~Некоторые зовут меня «спасите<PRO_SONDAUGHTER> Врат Балдура», однако мне это не нравится, но народу плевать. Меня зовут <CHARNAME>.~ */ DO ~SetGlobal("bd_plot","global",572)
OpenDoor("Door01")
~ GOTO 4
  IF ~~ THEN REPLY #39179 /* ~<CHARNAME>. Убийца Белхифета и сокрушите<PRO_SONDAUGHTER> безумного освободительного похода Каэлар Аргент.~ */ DO ~SetGlobal("bd_plot","global",572)
OpenDoor("Door01")
~ GOTO 6
  IF ~~ THEN REPLY #39180 /* ~Меня зовут <CHARNAME>. И я тебе не <PRO_GIRLBOY>.~ */ DO ~SetGlobal("bd_plot","global",572)
OpenDoor("Door01")
~ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #39181 /* ~Прости меня, но твое имя мне ни о чём не говорит. Не смотря на это, я в долгу перед тобой, <CHARNAME>. Я тебе очень благодарен.~ */
  IF ~~ THEN REPLY #39182 /* ~Как долго ты находился в этом проклятом месте?~ */ GOTO 5
  IF ~~ THEN REPLY #39183 /* ~Не нужно извинений. На твоем месте я бы не помнил<PRO_HIMHER> своего имени, не говоря уже о чужом.~ */ GOTO 8
  IF ~~ THEN REPLY #39184 /* ~Узнаешь. Со временем каждый во всех Кругах Ада будет знать, что ты — спасите<PRO_SONDAUGHTER> Врат Балдура — убил<PRO_HIMHER> Белхифета, покончил<PRO_HIMHER> с осадой Драконьего Копья и безумным крестовым походом Сияющей Леди.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #39185 /* ~Кажется, что я пробыл тут тысячу лет, но этого не могло быть. Каэлар было тогда десять, когда я её последний раз видел... Каэлар... О, боги, нет! НЕТ!~ */
  IF ~~ THEN DO ~MoveToObject("bdcaeld")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.2 8.0
  SAY #39186 /* ~Каэлар... О, боги, нет. НЕТ!~ */
  IF ~~ THEN DO ~MoveToObject("bdcaeld")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.3
  SAY #39187 /* ~Ты убил<PRO_HIMHER> Белхифет и освободил<PRO_HIMHER> меня из клетки. Называй себя, как угодно... О, боги. Каэлар... КАЭЛАР!~ */
  IF ~~ THEN DO ~MoveToObject("bdcaeld")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.1
  SAY #39188 /* ~Да. Белхифет в последние десятилетия только лишь мучил своих питомцев, больше ничего. Каждая секунда здесь была наполнена нескончаемой агонией. Моя вера в Латандера позволила пережить не сойти с ума, но должен признать, что моя вера подверглась жестокому испытанию. Где же моя племянница?..~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 4.2
  SAY #39189 /* ~Сияющая Леди... О нет. Нет. КАЭЛАР!~ */
  IF ~~ THEN DO ~MoveToObject("bdcaeld")
~ EXIT
END

IF ~  Global("bd_plot","global",570)
!Dead("bdcaelar")
~ THEN BEGIN 10 // from:
  SAY #39191 /* ~Не представляю на что ты пошла, чтобы добиться этого, Каэлар. В любом случае цена была слишком велика.~ [BD39191] */
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #39192 /* ~У меня нет семьи, сэр, но я бы тоже сделал<PRO_HIMHER> для них всё, что в моих силах.~ */ DO ~SetGlobal("bd_plot","global",575)
OpenDoor("Door01")
~ EXTERN ~BDGLINTJ~ 118
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #39192 /* ~У меня нет семьи, сэр, но я бы тоже сделал<PRO_HIMHER> для них всё, что в моих силах.~ */ DO ~SetGlobal("bd_plot","global",575)
OpenDoor("Door01")
~ GOTO 11
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #39193 /* ~Ты даже не представляешь, насколько прав.~ */ DO ~SetGlobal("bd_plot","global",575)
OpenDoor("Door01")
~ EXTERN ~BDVICONJ~ 60
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #39193 /* ~Ты даже не представляешь, насколько прав.~ */ DO ~SetGlobal("bd_plot","global",575)
OpenDoor("Door01")
~ GOTO 11
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #39194 /* ~Расскажи ему, Каэлар. Расскажи ему, чем заплатило Побережье Меча за его свободу.~ */ DO ~SetGlobal("bd_plot","global",575)
OpenDoor("Door01")
~ EXTERN ~BDKHALIJ~ 46
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #39194 /* ~Расскажи ему, Каэлар. Расскажи ему, чем заплатило Побережье Меча за его свободу.~ */ DO ~SetGlobal("bd_plot","global",575)
OpenDoor("Door01")
~ EXTERN ~BDCAELAR~ 76
END

IF ~~ THEN BEGIN 11 // from: 10.1 10.3
  SAY #39195 /* ~Я пожертвовал собой, чтобы моя племянница никогда больше не увидела этого места. Ты знала, чего я хочу, Каэлар. Почему же ты пошла против моей воли?~ [BD39195] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 69
END

IF ~~ THEN BEGIN 12 // from: 16.0
  SAY #39197 /* ~Я надеялся, что моя племянница выполнит пожелания дяди. Сколько времени прошло с тех пор, как мы общались, Каэлар? Неужели ты ничему не научилась за все эти годы?~ [BD39197] */
  IF ~~ THEN REPLY #39198 /* ~Что это? Без сомнения, у Каэлар и у меня есть свои разногласия, но я в шоке от услышанного. Где твоя благодарность?~ */ EXTERN ~BDCAELAR~ 70
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #39199 /* ~Думаю, она многое осознала за последние несколько часов.~ */ EXTERN ~BDDYNAHJ~ 114
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #39199 /* ~Думаю, она многое осознала за последние несколько часов.~ */ EXTERN ~BDCAELAR~ 81
  IF ~~ THEN REPLY #39200 /* ~Она многое поняла, и тебе не помешает извлечь несколько уроков из ее опыта.~ */ EXTERN ~BDCAELAR~ 71
END

IF ~~ THEN BEGIN 13 // from:
  SAY #39215 /* ~Она пришла сюда добровольно, возможно, даже в неведении. По законам Девяти Кругов Ада она принадлежала Белхифета по праву. Невинная, аазимар, Аргент — душа запредельной ценности.~ [BD39215] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #39216 /* ~Всё, что я мог сделать, так это предложить другую душу взамен. Душу, на которой не было бы и пятна высокомерия. Душу из семьи Аргент, паладина в расцвете сил.~ [BD39216] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #39217 /* ~Я пошел на жертву в надежде, что когда-нибудь Каэлар сможет найти искупление. Но она здесь передо мной, и теперь я знаю, что она выбрала другой путь.~ [BD39217] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 76
END

IF ~~ THEN BEGIN 16 // from:
  SAY #39231 /* ~Неужели ты не могла оставить меня Белхифету?~ [BD39231] */
  IF ~~ THEN GOTO 12
END

IF ~  Global("bd_plot","global",572)
Range("bdcaeld",25)
~ THEN BEGIN 17 // from:
  SAY #39242 /* ~Каэлар, дитя мое. Что случилось с тобой? Я хотел избавить тебя от этого. Я добровольно отдал себя, чтобы ты никогда снова не увидела этого места.~ [BD39242] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",573)
~ EXTERN ~BDCAELAR~ 82
END

IF ~  GlobalGT("bd_plot","global",570)
GlobalLT("bd_plot","global",575)
~ THEN BEGIN 18 // from:
  SAY #39246 /* ~Прости меня, Каэлар. Я сделал всё возможное и всё равно подвел тебя.~ [BD39246] */
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #39247 /* ~Простите за мою дерзость, сэр, но я считаю, что это абсолютно не так.~ */ DO ~SetGlobal("bd_plot","global",575)
~ EXTERN ~BDSAFANJ~ 109
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #39247 /* ~Простите за мою дерзость, сэр, но я считаю, что это абсолютно не так.~ */ DO ~SetGlobal("bd_plot","global",575)
~ GOTO 19
  IF ~~ THEN REPLY #39248 /* ~Ты подвел ее? Почему ты так думаешь?~ */ DO ~SetGlobal("bd_plot","global",575)
~ GOTO 29
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #39249 /* ~Но она не подвела тебя. Ты сбежал из клетки Белхифета и почти что из Авернуса.~ */ DO ~SetGlobal("bd_plot","global",575)
~ EXTERN ~BDDORNJ~ 70
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #39249 /* ~Но она не подвела тебя. Ты сбежал из клетки Белхифета и почти что из Авернуса.~ */ DO ~SetGlobal("bd_plot","global",575)
~ GOTO 30
END

IF ~~ THEN BEGIN 19 // from: 18.1
  SAY #39250 /* ~Мне нечего прощать. Ты не мог знать о пути, который привел меня сюда — путь, который я НАДЕЯЛАСЬ закончится в клетке Белхифета.~ [BD39250] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #39251 /* ~Божественная кровь течет в жилах Аргент, но она спала целые поколения. Наследие семьи засветилось в Каэлар ярче, чем солнце. Рыжие волосы, топазовые глаза, бронзовая кожа... Она была аазимар и создана для великих дел. Как и многих в нашей семье, как и меня, Каэлар воспитали во службу Латандеру при Ордене Астер.~ [BD39251] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #39253 /* ~Она проявляла свои очевидные таланты даже будучи ребенком. Ей было поручено следить за библиотекой Ордена в Вотердипе, за томами, в которых содержались знания, собранные Орденом на протяжении столетий своего существования. Но она была своенравной девочкой и обижалась на любого, кто пытался властвовать над ней.~ [BD39253] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0 29.0
  SAY #39254 /* ~Возможно это было чересчур поручать девятилетнему ребенку охранять такие запретные знания и ожидать смирного поведения. Эта мысль возникла у меня только сейчас, но тогда это не казалось чем-то таким...~ [BD39254] */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #39255 /* ~То, что видеться простым мудрецам, сложно уразуметь дуракам... и молодым.~ */ EXTERN ~BDMINSCJ~ 103
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #39255 /* ~То, что видеться простым мудрецам, сложно уразуметь дуракам... и молодым.~ */ GOTO 24
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #39256 /* ~Я уже понимаю, к чему ты клонишь.~ */ EXTERN ~BDGLINTJ~ 120
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #39256 /* ~Я уже понимаю, к чему ты клонишь.~ */ GOTO 25
  IF ~~ THEN REPLY #39257 /* ~Запретный плод сладок.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.4
  SAY #39258 /* ~Детское отношение, но Каэлар и была ребенком.~ [BD39258] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 22.1
  SAY #39259 /* ~Так и есть. Каэлар была ребенком. Мы частенько забывали об этом, услышав ее голос, глядя ей в глаза. Ребенком она была, а мы же — глупцами.~ [BD39259] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 22.3 23.0 24.0
  SAY #39261 /* ~Она поддалась искушению и прочитала вслух строчки из Тома Девяти, не понимая, что делает и какие силы призывает... Затем она обнаружила себя здесь, запертой в клетке, которая была мне домом последние два десятилетия или больше.~ [BD39261] */
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #39262 /* ~Тем не менее, Каэлар удалось ускользнуть. Пришлось это сделать.~ */ EXTERN ~BDMKHIIJ~ 114
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #39262 /* ~Тем не менее, Каэлар удалось ускользнуть. Пришлось это сделать.~ */ GOTO 26
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #39263 /* ~Дай угадаю: ты отказался от своей свободы, чтобы возвратить ее.~ */ EXTERN ~BDSAFANJ~ 108
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #39263 /* ~Дай угадаю: ты отказался от своей свободы, чтобы возвратить ее.~ */ GOTO 27
  IF ~~ THEN REPLY #39264 /* ~Теперь ты свободен. Порадуйся этому и давай покинем это место. Портал на Материальный План всё еще открыт.~ */ GOTO 31
END

IF ~~ THEN BEGIN 26 // from: 25.1
  SAY #39265 /* ~Она пришла сюда добровольно, возможно, даже в неведении. По законам Девяти Кругов Ада она принадлежала Белхифета по праву. Невинная, аазимар, Аргент — душа запредельной ценности.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 25.3 26.0
  SAY #39267 /* ~Всё, что я мог сделать, так это предложить Белхифету другую душу взамен. Душу из семьи Аргент, паладина в расцвете сил. Душу, на которой не было бы и пятна высокомерия. Я пожертвовал собой в надежде, что когда-нибудь Каэлар сможет найти искупление. Теперь она мертва, и я понимаю, что она выбрала другой путь.~ [BD39267] */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #39268 /* ~Ты сделал всё, что мог, чтобы свернуть ее с этого пути.~ */ EXTERN ~BDMINSCJ~ 102
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #39268 /* ~Ты сделал всё, что мог, чтобы свернуть ее с этого пути.~ */ GOTO 28
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #39269 /* ~И она поплатилась, следуя этому пути, но ты снова свободен. Это ведь уже что-то, правда?~ */ EXTERN ~BDVOGHIJ~ 44
  IF ~  !IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #39269 /* ~И она поплатилась, следуя этому пути, но ты снова свободен. Это ведь уже что-то, правда?~ */ GOTO 28
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #39270 /* ~Каэлар уже не была девочкой. Она понимала, что сеет хаос и позволила ему распространиться. Она и только она ответственна за всё, что произошло за последние недели.~ */ EXTERN ~BDJAHEIJ~ 65
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #39270 /* ~Каэлар уже не была девочкой. Она понимала, что сеет хаос и позволила ему распространиться. Она и только она ответственна за всё, что произошло за последние недели.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.1 27.3 27.5
  SAY #39271 /* ~Слабое утешение. Но это всё, что у меня сейчас осталось.~ [BD39271] */
  IF ~~ THEN DO ~AddJournalEntry(59851,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN DO ~AddJournalEntry(59851,INFO)
~ EXTERN ~BDCORWIJ~ 193
END

IF ~~ THEN BEGIN 29 // from: 18.2
  SAY #39272 /* ~В детстве ей было поручено следить за библиотекой Ордена Астер в Вотердипе, за томами, в которых содержались знания, собранные Орденом на протяжении столетий своего существования.~ [BD39272] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 30 // from: 18.4
  SAY #39273 /* ~Это бездна оставила свой отпечаток на мне. Я никогда не освобожусь от него, и тем не менее нам нужно уходить.~ [BD39273] */
  IF ~~ THEN DO ~AddJournalEntry(59851,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN DO ~AddJournalEntry(59851,INFO)
~ EXTERN ~BDCORWIJ~ 192
END

IF ~~ THEN BEGIN 31 // from: 25.4
  SAY #39276 /* ~Это ненадолго.~ [BD39276] */
  IF ~~ THEN DO ~AddJournalEntry(59851,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #39278 /* ~Меня это не утешает, но отложим скорбь на потом, а сейчас давайте уйдем из этого места.~ [BD39278] */
  IF ~~ THEN DO ~AddJournalEntry(59851,INFO)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN DO ~AddJournalEntry(59851,INFO)
~ EXTERN ~BDCORWIJ~ 192
END

IF ~  !GlobalLT("bd_plot","global",575)
GlobalLT("bd_plot","global",580)
Dead("bdcaelar")
~ THEN BEGIN 33 // from:
  SAY #39288 /* ~Я не знаю, где ты сейчас, Каэлар, но мои надежды и молитвы как всегда с тобой. Пусть свет Владыки Утра всегда сияет над тобой.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #39289 /* ~Божественная кровь открыла портал в Авернус. Могучая кровь дьявола снова закроет его.~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",580)
~ GOTO 35
  IF ~  InPartyAllowDead("bdcaelar")
~ THEN DO ~SetGlobal("bd_plot","global",580)
ActionOverride("bdcaelar",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("bdcaelar",LeaveParty())
~ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0 34.1
  SAY #39290 /* ~Пошли.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdcut58",TRUE)
~ EXIT
END

IF ~  !GlobalLT("bd_plot","global",575)
GlobalLT("bd_plot","global",580)
!Dead("bdcaelar")
~ THEN BEGIN 36 // from:
  SAY #39289 /* ~Божественная кровь открыла портал в Авернус. Могучая кровь дьявола снова закроет его.~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",580)
~ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #39290 /* ~Пошли.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdcut58",TRUE)
~ EXIT
  IF ~  InParty("bdcaelar")
~ THEN DO ~StartCutSceneMode()
ClearAllActions()
ActionOverride("bdcaelar",LeaveParty())
StartCutSceneEx("bdcut58",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #39293 /* ~Кровь могучего дьявола снова закроет его.~ [BD39293] */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
StartCutSceneEx("bdcut58",TRUE)
~ EXIT
  IF ~  InParty("bdcaelar")
~ THEN DO ~StartCutSceneMode()
ClearAllActions()
ActionOverride("bdcaelar",LeaveParty())
StartCutSceneEx("bdcut58",TRUE)
~ EXIT
END

IF ~  Global("bd_plot","global",580)
AreaCheck("bd4400")
!Detect("bdcaelar")
PartyHasItem("bdkey02")
~ THEN BEGIN 39 // from:
  SAY #39294 /* ~Здесь наши пути расходятся, <PRO_BROTHERSISTER>.~ [BD39294] */
  IF ~~ THEN REPLY #39295 /* ~Не понимаю, Аун. Мы ведь еще не вернулись в Драконье Копье.~ */ DO ~SetGlobal("bd_plot","global",581)
~ GOTO 41
  IF ~~ THEN REPLY #39296 /* ~Серьезно? После всего, что ты пережил, ты останешься в Авернусе?~ */ DO ~SetGlobal("bd_plot","global",581)
~ GOTO 41
  IF ~~ THEN REPLY #39297 /* ~Если ты считаешь, что я буду тратить время на споры с тобой, уйти или нет, то лучше подумай еще раз.~ */ DO ~SetGlobal("bd_plot","global",581)
~ GOTO 44
END

IF ~  Global("bd_plot","global",580)
AreaCheck("bd4400")
!Detect("bdcaelar")
!PartyHasItem("bdkey02")
~ THEN BEGIN 40 // from:
  SAY #39298 /* ~Здесь наши пути расходятся, <PRO_BROTHERSISTER>. Вот, возьми этот ключ, который я нашел у тела Каэлар. Я не знаю, что он открывает, но наверняка что-то не в этом адском месте.~ */
  IF ~~ THEN REPLY #39299 /* ~Не понимаю, Аун. Мы ведь еще не вернулись в Драконье Копье.~ */ DO ~SetGlobal("bd_plot","global",581)
~ GOTO 41
  IF ~~ THEN REPLY #39300 /* ~Серьезно? После всего, что ты пережил, ты останешься в Авернусе?~ */ DO ~SetGlobal("bd_plot","global",581)
~ GOTO 41
  IF ~~ THEN REPLY #39301 /* ~Если ты считаешь, что я буду тратить время на споры с тобой, уйти или нет, то лучше подумай еще раз.~ */ DO ~SetGlobal("bd_plot","global",581)
~ GOTO 44
END

IF ~~ THEN BEGIN 41 // from: 39.0 39.1 40.0 40.1
  SAY #39302 /* ~Портал нельзя закрыть с Первичного Материального Плана. Кто-то должен остаться тут, чтобы запечатать проход в Ад и охранять его, сдерживая натиск орды Авернуса, которая снова может создать щель между планами.~ */
  IF ~~ THEN REPLY #39303 /* ~Тогда я сделаю это.~ */ GOTO 42
  IF ~~ THEN REPLY #39304 /* ~Понимаю. Тогда, прощай, Аун Аргент. Я позабочусь о том, чтобы весь мир узнал, чем ты пожертвовал ради Торила и Каэлар.~ */ GOTO 43
  IF ~~ THEN REPLY #39305 /* ~Тебе решать.~ */ GOTO 45
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #39306 /* ~Щедрое предложение, но мало кто не из Ордена Астер может провести ритуал закрытия. Прошу тебя, возвращайся обратно, прежде чем нападут легионы Авернуса.~ */
  IF ~~ THEN REPLY #39307 /* ~Я не оставлю тебя одного в этом месте.~ */ GOTO 46
  IF ~~ THEN REPLY #39308 /* ~Пусть Латандер смилостивится к тебе, Аун Аргент. Твоя жертва не будет забыта.~ */ GOTO 43
  IF ~~ THEN REPLY #39309 /* ~Ты собираешься встретить их в одиночку?~ */ GOTO 46
END

IF ~~ THEN BEGIN 43 // from: 41.1 42.1
  SAY #39310 /* ~Пусть это будет неким искуплением грехов семьи Аргент. Прощай.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
AddJournalEntry(59852,INFO)
StartCutSceneEx("bdcut59",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 39.2 40.2
  SAY #39311 /* ~Портал нельзя закрыть с Первичного Материального Плана. Я должен остаться в Авернусе, чтобы запечатать проход. Прощай.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
AddJournalEntry(59852,INFO)
StartCutSceneEx("bdcut59",TRUE)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 194
END

IF ~~ THEN BEGIN 45 // from: 41.2
  SAY #39312 /* ~И я уже решил. Прощай.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
AddJournalEntry(59852,INFO)
StartCutSceneEx("bdcut59",TRUE)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 194
END

IF ~~ THEN BEGIN 46 // from: 42.0 42.2
  SAY #39313 /* ~Мне не привыкать. Но теперь я сражусь с этими дьяволами без клетки, которая сдерживала мой праведный гнев. Я всё решил. Прощай.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
AddJournalEntry(59852,INFO)
StartCutSceneEx("bdcut59",TRUE)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 194
END

IF ~~ THEN BEGIN 47 // from:
  SAY #39316 /* ~Что? Нет, Каэлар. Я этого не позволю.~ [BD39316] */
  IF ~~ THEN REPLY #39317 /* ~Я тоже не позволю. Ты вернешься в Торил, госпожа Аргент. Ты должна ответить за свои преступления.~ */ EXTERN ~BDCAELAR~ 86
  IF ~~ THEN REPLY #39318 /* ~Ты хочешь остаться в этом проклятом месте лишь бы не принять правосудие Побережья Меча, Каэлар? Ты боишься Совета Четверых и лордов Вотердипа больше чем обитателей Авернуса?~ */ EXTERN ~BDCAELAR~ 86
  IF ~~ THEN REPLY #39319 /* ~Ты тут в том числе из-за нее, Аун Аргент. Это ведь она чуть не пустила орды Белхифета на Торил. Я не могу придумать более подходящего наказания для неё, чем провести остаток жизни в этой проклятой бездне.~ */ EXTERN ~BDCAELAR~ 85
END

IF ~~ THEN BEGIN 48 // from:
  SAY #39324 /* ~Я... Я... Пусть свет Латандера воссияет над тобой, дитя.~ [BD39324] */
  IF ~~ THEN DO ~StartCutSceneMode()
AddJournalEntry(59853,INFO)
StartCutSceneEx("bdcut59",TRUE)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 195
END

IF ~  AreaCheck("bd4300")
~ THEN BEGIN 49 // from:
  SAY #67488 /* ~Врата запечатаны и Каэлар... она сделала то, что должна. Странно снова быть в мире. Я должен вернуться назад к своей жизни.~ */
  IF ~~ THEN EXIT
END
