// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDJAMVEN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDJAMVEN~

IF ~  NumTimesTalkedTo(0)
HasItem("BDENTANG",Myself)
~ THEN BEGIN 0 // from:
  SAY #40118 /* ~Ме... пас... ме.~ */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40119 /* ~Эй, тут кто-то есть?~ */ EXTERN ~BDJAHEIJ~ 78
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40119 /* ~Эй, тут кто-то есть?~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40120 /* ~Мне кажется, или это растение разговаривает?~ */ EXTERN ~BDMKHIIJ~ 122
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40120 /* ~Мне кажется, или это растение разговаривает?~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40121 /* ~Объяснись.~ */ EXTERN ~BDMKHIIJ~ 122
  IF ~  !IsValidForPartyDialogue("MKHIIN")
IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40121 /* ~Объяснись.~ */ EXTERN ~BDJAHEIJ~ 78
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40121 /* ~Объяснись.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.3 0.6
  SAY #40124 /* ~...сите нас... мен...~ */
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #40125 /* ~«Спасите нас»? Ты это пытаешься сказать?~ */ EXTERN ~BDGLINTJ~ 123
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #40125 /* ~«Спасите нас»? Ты это пытаешься сказать?~ */ EXTERN ~BDCHORST~ 0
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #40126 /* ~Похоже, лоза оказалось ловушкой. Не удивительно. В этих лесах нужно обязательно смотреть под ноги. Опасность повсюду.~ */ EXTERN ~BDCORWIJ~ 207
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #40126 /* ~Похоже, лоза оказалось ловушкой. Не удивительно. В этих лесах нужно обязательно смотреть под ноги. Опасность повсюду.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #40127 /* ~Либо ты невинная жертва, попавшая в ловушку, либо кто-то оставил тебя здесь не просто так.~ */ EXTERN ~BDVICONJ~ 64
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #40127 /* ~Либо ты невинная жертва, попавшая в ловушку, либо кто-то оставил тебя здесь не просто так.~ */ EXTERN ~BDCHORST~ 0
END

IF ~~ THEN BEGIN 2 // from: 1.3
  SAY #40132 /* ~Помогите... мн... умираю! Освободите... или развейте!~ */
  IF ~~ THEN REPLY #40133 /* ~Не двигайся. Посмотрим, смогу ли я помочь.~ */ GOTO 3
  IF ~~ THEN REPLY #40134 /* ~Хорошо, хорошо. Я позабочусь о больших, плохих, запутанных лозах.~ */ GOTO 3
  IF ~~ THEN REPLY #40135 /* ~Перестань ныть. Я освобожу тебя.~ */ GOTO 3
  IF ~~ THEN REPLY #40136 /* ~Я не доверяю тебе. Тебе лучше пока остаться на месте.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2 2.3
  SAY #40137 /* ~М-М-М-Н-Н!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #47436 /* ~Хорошие друиды

Я мог бы избавить пару друидов от корней.

Пара друидов, похоже, попала в ловушку живых корней. Должно быть, не трудно будет освободить их.~ */ EXIT
END

IF ~  HasItem("BDENTANG",Myself)
~ THEN BEGIN 4 // from:
  SAY #47445 /* ~Мммм!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_SDD307","GLOBAL",0)
!HasItem("BDENTANG",Myself)
~ THEN BEGIN 5 // from:
  SAY #40917 /* ~Акх... сп... спасибо. Прошу прощения за беспорядок. Мы несколько дней были в ловушке этой дрянной лозы.~ */
  IF ~~ THEN REPLY #40918 /* ~Не стоит благодарности. Тебе повезло, что я проходил<PRO_HIMHER> мимо.~ */ GOTO 7
  IF ~~ THEN REPLY #40919 /* ~У тебя еще остался лист на лице. В углу твоего рта. В другом углу. Вот.~ */ GOTO 7
  IF ~~ THEN REPLY #40920 /* ~Рад<PRO_HIMHER> помочь. А теперь, извините, мне нужно идти.~ */ GOTO 6
  IF ~~ THEN REPLY #40921 /* ~Как же ты застрял?~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #40923 /* ~Подожди минутку. Я хотел сказать тебе кое-что важное.~ */
  IF ~~ THEN REPLY #40924 /* ~Продолжай.~ */ GOTO 7
  IF ~~ THEN REPLY #40925 /* ~У меня нет времени на длинную историю. Ближе к делу и побыстрее.~ */ GOTO 8
  IF ~~ THEN REPLY #40926 /* ~Этот разговор меня уже утомил. Я пойду. Возможно, наши пути снова пересекутся.~ */ GOTO 16
END

IF ~~ THEN BEGIN 7 // from: 5.0 5.1 5.3 6.0
  SAY #40927 /* ~Меня зовут Ямвен. Это — Хорстер. Когда-то мы были частью круга друидов, который в итоге стал темным и развратным.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.1 7.0
  SAY #40940 /* ~Лидер нашего круга, Ферруск, был когда-то великим друидом, но он изменился. Он одержим мутацией и выпускает в мир ее отвратительные результаты. Его нужно остановить. Ты поможешь нам?~ */
  IF ~~ THEN REPLY #40941 /* ~Конечно. Что мне нужно сделать?~ */ GOTO 13
  IF ~~ THEN REPLY #40942 /* ~Давай сбавим обороты. Я хочу узнать больше, прежде чем ввязываться в войны друидов. Что именно мне нужно сделать?~ */ GOTO 13
  IF ~~ THEN REPLY #61261 /* ~Похоже, Ферруск недолюбливает вас из-за того, что вы вмешиваетесь в его планы. ~ */ GOTO 9
  IF ~  Dead("BDFERRUS")
~ THEN REPLY #40932 /* ~Внизу мне встретился друид по имени Ферруск. Он ошибся, напав на меня, и расплатился за это.~ */ EXTERN ~BDCHORST~ 2
  IF ~  Dead("BDFERRUS")
~ THEN REPLY #40933 /* ~Ферруск говоришь? Кажется, я встретил<PRO_HIMHER> и убил<PRO_HIMHER> его.~ */ EXTERN ~BDCHORST~ 2
  IF ~  CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #40943 /* ~На какое вознаграждение мне рассчитывать?~ */ GOTO 11
  IF ~  !CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #40943 /* ~На какое вознаграждение мне рассчитывать?~ */ GOTO 10
  IF ~~ THEN REPLY #40944 /* ~Я подумаю над этим.~ */ GOTO 16
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #61262 /* ~РАЗУМЕЕТСЯ, мы вмешиваемся в его планы. Он подвергает мутации невинных существ! Ты поможешь нам остановить его?~ */
  IF ~~ THEN REPLY #40941 /* ~Конечно. Что мне нужно сделать?~ */ GOTO 13
  IF ~~ THEN REPLY #40942 /* ~Давай сбавим обороты. Я хочу узнать больше, прежде чем ввязываться в войны друидов. Что именно мне нужно сделать?~ */ GOTO 13
  IF ~  Dead("BDFERRUS")
~ THEN REPLY #40932 /* ~Внизу мне встретился друид по имени Ферруск. Он ошибся, напав на меня, и расплатился за это.~ */ EXTERN ~BDCHORST~ 2
  IF ~  Dead("BDFERRUS")
~ THEN REPLY #40933 /* ~Ферруск говоришь? Кажется, я встретил<PRO_HIMHER> и убил<PRO_HIMHER> его.~ */ EXTERN ~BDCHORST~ 2
  IF ~  CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #40943 /* ~На какое вознаграждение мне рассчитывать?~ */ GOTO 11
  IF ~  !CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #40943 /* ~На какое вознаграждение мне рассчитывать?~ */ GOTO 10
  IF ~~ THEN REPLY #40944 /* ~Я подумаю над этим.~ */ GOTO 16
END

IF ~~ THEN BEGIN 10 // from: 8.6 9.5
  SAY #40945 /* ~К сожалению, мы не можем ничего предложить, кроме как благодарность нашего маленького круга.~ */
  IF ~~ THEN REPLY #40946 /* ~И что именно мне нужно сделать?~ */ GOTO 13
  IF ~~ THEN REPLY #40947 /* ~Это всё? Какая жалкая награда. Следовало бы вернуть вас обратно в лозу.~ */ GOTO 12
  IF ~~ THEN REPLY #40948 /* ~Я обдумаю твое предложение. А пока мне нужно идти.~ */ GOTO 16
END

IF ~~ THEN BEGIN 11 // from: 8.5 9.4
  SAY #40949 /* ~Благодарность нашего маленького круга, само собой. Пожалуй, я также дам тебе маленький волшебный предмет в помощь.~ */
  IF ~~ THEN REPLY #40950 /* ~Хорошо. Что мне нужно сделать?~ */ DO ~SetGlobal("BD_SDD307_REWARD","GLOBAL",1)
~ GOTO 13
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40951 /* ~Я подумаю над этим.~ */ EXTERN ~BDMKHIIJ~ 123
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40951 /* ~Я подумаю над этим.~ */ GOTO 16
  IF ~~ THEN REPLY #40952 /* ~Этого недостаточно. Более того, тебе следует дать мне вознаграждение прямо сейчас за освобождение. Иначе, я запихну тебя обратно в ловушку.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 10.1 11.3
  SAY #40955 /* ~Шавка! Видимо, я ошибся, что попросил у тебя помощи. Уйди прочь.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD307","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 8.0 8.1 9.0 9.1 10.0 11.0
  SAY #40956 /* ~У Ферруска есть круг в пещерах ниже. Корни этого великого дерева проникают вниз его логова. Дерево разносит порчу, которую он направляет в местную природу.~ */
  IF ~~ THEN EXTERN ~BDCHORST~ 3
END

IF ~~ THEN BEGIN 14 // from:
  SAY #40957 /* ~Мы покажем вход в пещеру и поможем пройти мимо стражи. После этого найди темный круг и посади семя. Ты поможешь нам?~ */
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #40958 /* ~Для меня это будет честью.~ */ EXTERN ~BDDORNJ~ 75
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #40958 /* ~Для меня это будет честью.~ */ GOTO 15
  IF ~~ THEN REPLY #40959 /* ~На самом деле, очищение порчи с дерева не интересует меня, но мне не помешает помощь, чтобы попасть в пещеры. Я в деле.~ */ GOTO 15
  IF ~~ THEN REPLY #40960 /* ~Дай мне семя. Возможно, я помогу тебе, если это послужит моим интересам.~ */ GOTO 15
  IF ~~ THEN REPLY #40961 /* ~Какая стража?~ */ EXTERN ~BDCHORST~ 4
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40951 /* ~Я подумаю над этим.~ */ EXTERN ~BDMKHIIJ~ 123
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40951 /* ~Я подумаю над этим.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 14.1 14.2 14.3
  SAY #40967 /* ~Вот заколдованное семя. Как только оно коснется корней дерева, оно пустит побеги, и его магия проснется.~ */
  IF ~~ THEN EXTERN ~BDCHORST~ 5
END

IF ~~ THEN BEGIN 16 // from: 6.2 8.7 9.6 10.2 11.2 14.6
  SAY #40969 /* ~Иди же.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD307","GLOBAL",1)
~ EXIT
END

IF ~  GlobalLT("BD_SDD307","GLOBAL",3)
!HasItem("BDENTANG",Myself)
~ THEN BEGIN 17 // from:
  SAY #40138 /* ~Ты снова в нашем кругу.~ */
  IF ~~ THEN REPLY #40139 /* ~Как это происходит?~ */ GOTO 18
  IF ~  Global("BD_SDD307","GLOBAL",2)
~ THEN REPLY #40140 /* ~Все эти деревья выглядят одинаково. Еще раз: как пробраться к подземной пещере?~ */ EXTERN ~BDCHORST~ 7
  IF ~~ THEN REPLY #40141 /* ~Скажи еще раз, что мне нужно сделать.~ */ GOTO 19
  IF ~~ THEN REPLY #40142 /* ~Мне нужно уйти.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #40143 /* ~Как и прежде, мы изо всех сил пытаемся бороться с порчей, просачивающейся из этого запутанного дерева.~ */
  IF ~  !Global("BD_SDD307","GLOBAL",2)
~ THEN REPLY #40144 /* ~Как я могу помочь?~ */ GOTO 19
  IF ~  Global("BD_SDD307","GLOBAL",2)
~ THEN REPLY #40145 /* ~Я всё еще пытаюсь решить проблему темного друида. Я вернусь, когда у меня будут новости.~ */ GOTO 20
  IF ~~ THEN REPLY #40146 /* ~Удачи тебе в борьбе со злым деревом.~ */ GOTO 20
  IF ~~ THEN REPLY #40147 /* ~Скажи еще раз, что мне нужно сделать.~ */ GOTO 19
  IF ~~ THEN REPLY #40148 /* ~Мне нужно идти.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 17.2 18.0 18.3 19.0
  SAY #40154 /* ~Тебе нужно найти круг темных друидов и посадить заколдованное семя в корни дерева.~ */
  IF ~  Global("BD_SDD307","GLOBAL",2)
~ THEN REPLY #40155 /* ~Я помню. Я вернусь, когда будут новости.~ */ GOTO 19
  IF ~  Global("BD_SDD307","GLOBAL",2)
~ THEN REPLY #40156 /* ~Волшебное семя. Корни злого дерева. Я в деле.~ */ GOTO 20
  IF ~  !Global("BD_SDD307","GLOBAL",2)
~ THEN REPLY #40157 /* ~Я всё обдумал<PRO_HIMHER>, и я найду этих темных друидов для тебя. Дай мне заколдованное семя.~ */ EXTERN ~BDCHORST~ 8
  IF ~~ THEN REPLY #40158 /* ~Где я могу найти темных друидов?~ */ EXTERN ~BDCHORST~ 7
  IF ~~ THEN REPLY #40159 /* ~Мне нужно идти.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 17.3 18.1 18.2 18.4 19.1 19.4
  SAY #40161 /* ~Доброго пути.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
Global("BD_SDD307","GLOBAL",3)
Global("BD_SDD307","GLOBAL",4)
~ THEN BEGIN 21 // from:
  SAY #40162 /* ~Приветствую, <CHARNAME>. Лес сообщил мне о твоем приближении.~ */
  IF ~  Global("BD_SDD307","GLOBAL",3)
~ THEN REPLY #40163 /* ~Приветствую еще раз, Жамвен.~ */ EXTERN ~BDCHORST~ 9
  IF ~  Global("BD_SDD307","GLOBAL",4)
~ THEN REPLY #40163 /* ~Приветствую еще раз, Жамвен.~ */ GOTO 22
  IF ~  Global("BD_SDD307","GLOBAL",3)
~ THEN REPLY #40164 /* ~Хотелось бы мне иметь охранную систему из деревьев. Очень удобно, когда разбиваешь лагерь.~ */ EXTERN ~BDCHORST~ 9
  IF ~  Global("BD_SDD307","GLOBAL",4)
~ THEN REPLY #40164 /* ~Хотелось бы мне иметь охранную систему из деревьев. Очень удобно, когда разбиваешь лагерь.~ */ GOTO 22
  IF ~  Global("BD_SDD307","GLOBAL",3)
~ THEN REPLY #40165 /* ~Правда? И что еще деревья сказали?~ */ EXTERN ~BDCHORST~ 9
  IF ~  Global("BD_SDD307","GLOBAL",4)
~ THEN REPLY #40165 /* ~Правда? И что еще деревья сказали?~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.1 21.3 21.5
  SAY #40170 /* ~Лес мне многое сообщает. Он также шепнул, что ты не оправдал<PRO_HIMHER> нашего доверия. Ты встал<PRO_HIMHER> на сторону Ферруска!~ */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40171 /* ~Он представил убедительный аргумент, чтобы сохранить ему жизнь... и забрать твою.~ */ EXTERN ~BDJAHEIJ~ 80
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40171 /* ~Он представил убедительный аргумент, чтобы сохранить ему жизнь... и забрать твою.~ */ EXTERN ~BDDYNAHJ~ 125
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #40171 /* ~Он представил убедительный аргумент, чтобы сохранить ему жизнь... и забрать твою.~ */ GOTO 30
  IF ~~ THEN REPLY #40172 /* ~Я решил<PRO_HIMHER> не вмешиваться. Не хочу ввязываться в вашу друидскую войну.~ */ GOTO 28
  IF ~~ THEN REPLY #40173 /* ~Возможно деревья лгут, ты не задумывался над этим? Похоже я им не нравлюсь.~ */ GOTO 23
  IF ~~ THEN REPLY #40174 /* ~Тебя ввели в заблуждение. Я убил<PRO_HIMHER> Ферруска и очистил<PRO_HIMHER> дерево. Подожди чуть-чуть.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.4 22.5
  SAY #40175 /* ~Не пытайся обмануть меня. Ты провалил<PRO_HIMHER> это задание.~ */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40176 /* ~Ты прав. Я решил<PRO_HIMHER>, что настоящая угроза — это ты.~ */ EXTERN ~BDJAHEIJ~ 80
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40176 /* ~Ты прав. Я решил<PRO_HIMHER>, что настоящая угроза — это ты.~ */ EXTERN ~BDDYNAHJ~ 125
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #40176 /* ~Ты прав. Я решил<PRO_HIMHER>, что настоящая угроза — это ты.~ */ GOTO 30
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #40177 /* ~Я не вру. Я сделал<PRO_HIMHER> то, что ты просил сделать, а ты сам пытаешься меня обмануть.~ */ GOTO 24
  IF ~  !CheckStatGT(Player1,16,CHR)
~ THEN REPLY #40177 /* ~Я не вру. Я сделал<PRO_HIMHER> то, что ты просил сделать, а ты сам пытаешься меня обмануть.~ */ EXTERN ~BDCHORST~ 10
END

IF ~~ THEN BEGIN 24 // from: 23.3
  SAY #40178 /* ~...Возможно, я ошибался. Порча в этом месте может... затуманить наши мысли. Пожалуйста, прими мои извинения.~ */
  IF ~~ THEN REPLY #40179 /* ~Я понимаю. Давай оставим это недоразумение позади.~ */ GOTO 26
  IF ~~ THEN REPLY #40180 /* ~Меня задели твои обвинения, но я думаю, что могу простить тебя. Теперь поговорим о награде.~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from:
  SAY #40181 /* ~Независимо от твоих побуждений, твои действия принесли пользу нам и этому лесу. Пожалуйста, прими это в знак благодарности.~ */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40182 /* ~Я был<PRO_HIMHER> рад<PRO_HIMHER> помочь.~ */ EXTERN ~BDJAHEIJ~ 82
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40182 /* ~Я был<PRO_HIMHER> рад<PRO_HIMHER> помочь.~ */ GOTO 27
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #40183 /* ~Для начала сойдет.~ */ EXTERN ~BDDYNAHJ~ 127
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #40183 /* ~Для начала сойдет.~ */ GOTO 27
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40184 /* ~Я принимаю твою награду и твою благодарность. Теперь мне нужно идти.~ */ EXTERN ~BDJAHEIJ~ 82
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40184 /* ~Я принимаю твою награду и твою благодарность. Теперь мне нужно идти.~ */ GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 24.0 24.1
  SAY #40185 /* ~Твои действия принесли пользу нам и этому лесу. Пожалуйста, прими это в знак благодарности.~ */
  IF ~~ THEN REPLY #40186 /* ~Спасибо. Я был<PRO_HIMHER> рад<PRO_HIMHER> помочь.~ */ GOTO 27
  IF ~~ THEN REPLY #40187 /* ~Для начала сойдет.~ */ GOTO 27
  IF ~~ THEN REPLY #40188 /* ~Я принимаю твою награду и твою благодарность. Теперь мне нужно идти.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 25.1 25.3 25.5 26.0 26.1 26.2
  SAY #40190 /* ~Пусть твое путешествие будет быстрым.~ */
  IF ~  Global("BD_SDD307","GLOBAL",3)
~ THEN DO ~ReputationInc(1)
SetGlobal("BD_SDD307","GLOBAL",5)
GiveItem("BLUN10",LastTalkedToBy)
AddexperienceParty(12000)
~ SOLVED_JOURNAL #47439 /* ~Хорошие друиды

Круг тёмного друида уничтожен.

Я уничтожил круг тёмного друида, посадив зачарованное семя в корни дерева. Джамвен и Хорстер уже начинают ощущать исцеление леса.~ */ EXIT
  IF ~  !Global("BD_SDD307","GLOBAL",3)
~ THEN DO ~SetGlobal("BD_SDD307","GLOBAL",5)
GiveItem("BLUN10",LastTalkedToBy)
AddexperienceParty(12000)
~ SOLVED_JOURNAL #49364 /* ~Хорошие друиды

Друиды верят, что я уничтожил круг тёмного друида.

Я обдурил друидов, чтобы они поверили, что я уничтожил круг тёмного друида. Было на удивление легко обмануть их.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 22.3
  SAY #40191 /* ~Ты струсил<PRO_HIMHER>. Видимо, мы напрасно тебе доверились. Верни заколдованное семя и убирайся из этого места.~ */
  IF ~  PartyHasItem("BDMISC06")
IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40192 /* ~Я так не думаю. Я могу выручить за него много денег.~ */ EXTERN ~BDJAHEIJ~ 81
  IF ~  PartyHasItem("BDMISC06")
IsValidForPartyDialogue("DYNAHEIR")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40192 /* ~Я так не думаю. Я могу выручить за него много денег.~ */ EXTERN ~BDDYNAHJ~ 126
  IF ~  PartyHasItem("BDMISC06")
!IsValidForPartyDialogue("DYNAHEIR")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40192 /* ~Я так не думаю. Я могу выручить за него много денег.~ */ EXTERN ~BDCHORST~ 11
  IF ~  PartyHasItem("BDMISC06")
IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40193 /* ~Значит, ты можешь уничтожить это живое дерево? Нет. Он имеет такое же право жить, как и любое растение.~ */ EXTERN ~BDJAHEIJ~ 81
  IF ~  PartyHasItem("BDMISC06")
IsValidForPartyDialogue("DYNAHEIR")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40193 /* ~Значит, ты можешь уничтожить это живое дерево? Нет. Он имеет такое же право жить, как и любое растение.~ */ EXTERN ~BDDYNAHJ~ 126
  IF ~  PartyHasItem("BDMISC06")
!IsValidForPartyDialogue("DYNAHEIR")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #40193 /* ~Значит, ты можешь уничтожить это живое дерево? Нет. Он имеет такое же право жить, как и любое растение.~ */ EXTERN ~BDCHORST~ 11
  IF ~  PartyHasItem("BDMISC06")
~ THEN REPLY #40194 /* ~Хорошо. Держи.~ */ GOTO 29
  IF ~  !PartyHasItem("BDMISC06")
~ THEN REPLY #70114 /* ~У меня уже нет семян, но когда будут, я все равно их тебе не дам.~ */ GOTO 30
  IF ~  !PartyHasItem("BDMISC06")
~ THEN REPLY #70115 /* ~У меня уже нет семян, я к сожалению выбросил их. Теперь я вижу, что должен был сохранить их для тебя.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.6 28.8
  SAY #40202 /* ~Это отчасти мудро, но уже поздно. Ты обрекаешь лес на медленную смерть. Твоя же смерть будет намного быстрее.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD307","GLOBAL",6)
AddexperienceParty(12000)
ActionOverride("BDCHORST",Enemy())
Enemy()
~ EXIT
  IF ~  PartyHasItem("BDMISC06")
~ THEN DO ~SetGlobal("BD_SDD307","GLOBAL",6)
AddexperienceParty(12000)
TakePartyItem("BDMISC06")
DestroyItem("BDMISC06")
ActionOverride("BDCHORST",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 22.2 23.2 28.7
  SAY #40203 /* ~Ты обрекаешь лес на медленную смерть. Твоя же смерть будет намного быстрее!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD307","GLOBAL",6)
AddexperienceParty(12000)
ActionOverride("BDCHORST",Enemy())
Enemy()
~ EXIT
  IF ~  PartyHasItem("BDMISC06")
~ THEN DO ~SetGlobal("BD_SDD307","GLOBAL",6)
AddexperienceParty(12000)
ActionOverride(Player1,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player2,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player3,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player4,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player5,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player6,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride("BDCHORST",Enemy())
Enemy()
~ EXIT
END
