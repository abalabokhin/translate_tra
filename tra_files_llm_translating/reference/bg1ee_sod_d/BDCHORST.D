// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCHORST.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCHORST~

IF ~~ THEN BEGIN 0 // from:
  SAY #40132 /* ~Помогите... мн... умираю! Освободите... или развейте!~ */
  IF ~~ THEN REPLY #40133 /* ~Не двигайся. Посмотрим, смогу ли я помочь.~ */ EXTERN ~BDJAMVEN~ 3
  IF ~~ THEN REPLY #40134 /* ~Хорошо, хорошо. Я позабочусь о больших, плохих, запутанных лозах.~ */ EXTERN ~BDJAMVEN~ 3
  IF ~~ THEN REPLY #40135 /* ~Перестань ныть. Я освобожу тебя.~ */ EXTERN ~BDJAMVEN~ 3
  IF ~~ THEN REPLY #40136 /* ~Я не доверяю тебе. Тебе лучше пока остаться на месте.~ */ EXTERN ~BDJAMVEN~ 3
END

IF ~  HasItem("BDENTANG",Myself)
~ THEN BEGIN 1 // from:
  SAY #49321 /* ~...ободите нас...!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #40934 /* ~Ферруск мертв? Какая чудесная новость! Ты оказал<PRO_HIMHER> этим землям огромную услугу. Возможно, ты сможешь оказать еще одну нам.~ */
  IF ~~ THEN REPLY #40935 /* ~Чем я могу помочь?~ */ EXTERN ~BDJAMVEN~ 13
  IF ~~ THEN REPLY #40936 /* ~Полагаю, мне не стоит ждать вознаграждения от земель?~ */ EXTERN ~BDJAMVEN~ 10
  IF ~~ THEN REPLY #40937 /* ~Я убил<PRO_HIMHER> одного парня, и нужно ЕЩЕ? Хорошо, я слушаю.~ */ EXTERN ~BDJAMVEN~ 13
  IF ~~ THEN REPLY #40938 /* ~Ферруск встал на моем пути и поплатился за это жизнью. Мне не интересно помогать тебе, если это не будет выгодно.~ */ EXTERN ~BDJAMVEN~ 10
END

IF ~~ THEN BEGIN 3 // from:
  SAY #49322 /* ~Мы зачаровали семя, которое нужно посадить в корнях дерева, чтобы очистить его от зла. Со временем, болезнь, распространяющаяся по земле и гниение в фауне леса исчезнет.~ */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BDJAHEIJ~ 79
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BDJAMVEN~ 14
END

IF ~~ THEN BEGIN 4 // from:
  SAY #40963 /* ~Рядом со входом в пещеру есть укрепления. Тебе, скорее всего, придется сражаться, но мы можем помочь.~ */
  IF ~~ THEN REPLY #40964 /* ~В таком случае, я помогу тебе.~ */ EXTERN ~BDJAMVEN~ 15
  IF ~~ THEN REPLY #40965 /* ~Похоже, овчинка выделки не стоит. Я воздержусь.~ */ EXTERN ~BDJAMVEN~ 12
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40966 /* ~Мне нужно подумать над этим.~ */ EXTERN ~BDMKHIIJ~ 123
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #40966 /* ~Мне нужно подумать над этим.~ */ EXTERN ~BDJAMVEN~ 16
END

IF ~~ THEN BEGIN 5 // from:
  SAY #40968 /* ~На востоке ты найдешь вход в пещеры в утесе. Если у тебя возникнут проблемы, мы поможем тебе.~ */
  IF ~  Global("BD_SDD307_REWARD","GLOBAL",1)
~ THEN DO ~GiveItemCreate("RNDMAG03",LastTalkedToBy,1,0,0)
~ GOTO 6
  IF ~  !Global("BD_SDD307_REWARD","GLOBAL",1)
~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #49323 /* ~Теперь иди, и вместе мы заставим Ферруска поплатиться!~ */
  IF ~~ THEN DO ~GiveItemCreate("BDMISC06",LastTalkedToBy,1,0,0)
SetGlobal("BD_SDD307","GLOBAL",2)
~ UNSOLVED_JOURNAL #47437 /* ~Хорошие друиды

Мне стоит поискать под землёй корни дерева, где я могу посадить зачарованное семя.

Джамвен и Хорстер, пара друидов, хотят моей помощи в уничтожении своего врага. Ферруск - тёмный друид, который изгнал Джамвена и Хорстера из пещер подземной реки. Мне нужно найти круг тёмного друида и посадить в корнях дерева зачарованное семя, которое я получил.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #40149 /* ~Вход в пещеру находится на северо-востоке перед огромным утесом. За ней вы найдете Ферруска и его развращенный круг.~ */
  IF ~~ THEN REPLY #40150 /* ~Скажи еще раз, что мне нужно сделать.~ */ EXTERN ~BDJAMVEN~ 19
  IF ~~ THEN REPLY #40151 /* ~Спасибо. Я вернусь, когда будут новости.~ */ EXTERN ~BDJAMVEN~ 20
  IF ~~ THEN REPLY #40152 /* ~Спасибо. Удачи с ситуацией со злым деревом.~ */ EXTERN ~BDJAMVEN~ 20
  IF ~~ THEN REPLY #40153 /* ~Мне нужно идти.~ */ EXTERN ~BDJAMVEN~ 20
END

IF ~~ THEN BEGIN 8 // from:
  SAY #40160 /* ~Лес благодарит тебя. Вот заколдованное семя. Как только оно коснется корней дерева, его магия начнет действовать... и Ферруск заплатит за это.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDMISC06",LastTalkedToBy,1,0,0)
SetGlobal("BD_SDD307","GLOBAL",2)
~ UNSOLVED_JOURNAL #47438 /* ~Хорошие друиды

Мне стоит поискать под землёй корни дерева, где я могу посадить зачарованное семя.

Джамвен и Хорстер, пара друидов, хотят моей помощи в уничтожении своего врага. Ферруск - тёмный друид, который изгнал Джамвена и Хорстера из пещер подземной реки. Мне нужно найти круг тёмного друида ии посадить в корнях дерева зачарованное семя, которое я получил.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #40166 /* ~Мы заметили, что нездоровое свечение исчезло с ветвей деревьев, а это значит ты преуспел<PRO_HIMHER>. Прими нашу благодарность.~ */
  IF ~~ THEN REPLY #40167 /* ~Это был нелегкий бой, но мы победили.~ */ EXTERN ~BDJAMVEN~ 25
  IF ~~ THEN REPLY #40168 /* ~На твою благодарность и золотые монеты я смогу купить себе немного эля.~ */ EXTERN ~BDJAMVEN~ 25
  IF ~~ THEN REPLY #40169 /* ~Темный друид оскорбил меня. Я убил<PRO_HIMHER> его по своим личным причинам, а не ради тебя.~ */ EXTERN ~BDJAMVEN~ 25
END

IF ~~ THEN BEGIN 10 // from:
  SAY #40189 /* ~Единственное, что более жалкое, чем твоя неудача — это твоя ложь.~ */
  IF ~~ THEN EXTERN ~BDJAMVEN~ 28
END

IF ~~ THEN BEGIN 11 // from:
  SAY #40201 /* ~Тогда оставь его себе и посмотри, какую пользу оно принесет, когда ты станешь трупом!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD307","GLOBAL",6)
ActionOverride(Player1,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player2,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player3,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player4,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player5,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride(Player6,TransformItem("BDMISC06","BDMISCX6"))
ActionOverride("BDJAMVEN",Enemy())
Enemy()
~ EXIT
END

IF ~  !HasItem("BDENTANG",Myself)
~ THEN BEGIN 12 // from:
  SAY #40161 /* ~Доброго пути.~ */
  IF ~~ THEN EXIT
END
