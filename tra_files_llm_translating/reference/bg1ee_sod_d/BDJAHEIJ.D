// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDJAHEIJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDJAHEIJ~

IF ~  !Dead("khalid")
Global("BD_SDD223","GLOBAL",6)
GlobalLT("chapter","global",13)
GlobalTimerExpired("bd_sdd223_end_timer","global")
~ THEN BEGIN 0 // from:
  SAY #50790 /* ~Кхалид только что дал мне это ожерелье. «Подарок на годовщину», он назвал его. Он тратит время на бессмысленные украшения посреди всего этого хаоса.~ */
  IF ~~ THEN REPLY #50791 /* ~Тебе оно не нравится?~ */ GOTO 1
  IF ~~ THEN REPLY #50792 /* ~Усилия, возможно, были непродуманными, но чувства достойны восхищения, верно?~ */ GOTO 1
  IF ~~ THEN REPLY #50793 /* ~Согласен. Это было непрактично с его стороны.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #50794 /* ~Мне НРАВИТСЯ. Независимо от того, что произойдёт в нашей жизни, я знаю, что Кхалид всегда думает обо мне. Слова не всегда даются ему легко. Вот таким образом он показывает, что ему не все равно. Мне действительно повезло, что он есть в моей жизни.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",7)
GiveItemCreate("bdamul12",Myself,1,0,0)
AddexperienceParty(3000)
~ SOLVED_JOURNAL #58558 /* ~Подарок на годовщину

Я помог Кхалиду с его просьбой.

Даже проведя много времени вместе, даже во время войны, Кхалид и Джахейра всё ещё находят способы показать свою любовь друг к другу. Кхалид правильно поступает. Не нужно ждать, чтобы сказать людям, что мы их любим, как мы к ним относимся. Кто знает, когда будет слишком поздно?~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66302 /* ~Сделай как он просит, Кхалид. Мне больно быть отдельно от тебя, но мы скоро воссоединимся, обещаю.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 8
END

IF ~~ THEN BEGIN 3 // from:
  SAY #69644 /* ~Делай, как она просит, Кхалид. Мне больно быть вдали от тебя, но мы скоро воссоединимся, я обещаю.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 8
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66309 /* ~Тебе было бы лучше держать свой гражданский язык за зубами, <CHARNAME>. У Кхалида добрая душа, которая стерпит твои оскорбления. А у меня нет такой покладистости.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 116
END

IF ~~ THEN BEGIN 5 // from:
  SAY #57132 /* ~Прекрасно.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 13
END

IF ~~ THEN BEGIN 6 // from:
  SAY #57135 /* ~Думаешь, ты вправе решать нужны мы тебе или нет? Я так не думаю. Но мы всё равно сделаем так, как ты просишь.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 15
END

IF ~~ THEN BEGIN 7 // from:
  SAY #46060 /* ~Эта девчушка прошла через многое. О чём ты думаешь, вновь причиняя ей боль?~ */
  IF ~~ THEN EXTERN ~BDCHILD~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #46119 /* ~Не тупи, <CHARNAME>. Это место - явно дом этой бедной души.~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 15
END

IF ~~ THEN BEGIN 9 // from:
  SAY #46123 /* ~Эта картина, которую ты описываешь, беспокоит меня, <CHARNAME>. Ты не Саревок. Ты должен быть лучше.~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 13
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #46146 /* ~Подходящая рационализация.~ */
  IF ~~ THEN EXTERN ~BDRASAAJ~ 3
END

IF ~  GlobalGT("bd_plot","global",25)
GlobalLT("bd_plot","global",30)
GlobalLT("bd_child_plot","bd0120",7)
Global("bd_mdd000ha_ot","bd0120",0)
Dead("bdkorlas")
~ THEN BEGIN 11 // from:
  SAY #46149 /* ~Корлаз была почти побеждена, <CHARNAME>. Эта резня была не нужна.~ */
  IF ~~ THEN REPLY #46150 /* ~Это кровавая работа. Порой мы должны делать то, что находим... неприятным... чтобы обеспечить успех дела.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ GOTO 12
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #46151 /* ~Не нужна, но интересна.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ EXTERN ~BDKHALIJ~ 10
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #46151 /* ~Не нужна, но интересна.~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ GOTO 13
  IF ~~ THEN REPLY #46152 /* ~Ты хотела, чтобы я пощадил врага? Нет, Джахейра. Она должна была умереть..~ */ DO ~SetGlobal("bd_mdd000ha_ot","bd0120",1)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.3
  SAY #46153 /* ~Возможно. Но у меня все равно ком в горле от этого.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.2
  SAY #46155 /* ~Горайон был бы разочарован в тебе, <CHARNAME>. Как и я.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #64045 /* ~«Крадут» - не подходящее слово. «Освобождают» - более точное. Арфисты иногда спасают невинных от культов, готовящихся принести их в жертву.~ */
  IF ~~ THEN EXTERN ~BDMADELE~ 5
END

IF ~~ THEN BEGIN 15 // from:
  SAY #42375 /* ~Ты так легко не избавишься от меня, Кхалид.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 24
END

IF ~~ THEN BEGIN 16 // from:
  SAY #42380 /* ~Прошло много дней с тех пор, как я последний раз видела своего мужа, <CHARNAME>. Я не расстанусь с ним снова так быстро.~ */
  IF ~~ THEN REPLY #42381 /* ~Я понимаю. Вам нужно вспомнить былое. Недалеко отсюда находится лагерь Пламенного Кулака. Встретимся там, когда я вернусь.~ */ GOTO 17
  IF ~~ THEN REPLY #42382 /* ~Тогда ему придется пойти с нами. Сперва работа, потом развлечения.~ */ EXTERN ~BDKHALID~ 25
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #42387 /* ~Береги себя, <CHARNAME>. Мы скоро снова поговорим, уверена в этом.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #42531 /* ~Клетка — подходящее место для такого, как он.~ */
  IF ~~ THEN EXTERN ~BDDORN~ 25
END

IF ~~ THEN BEGIN 19 // from:
  SAY #42434 /* ~Я знаю этого человека, <CHARNAME>, и могу сказать тебе, что несмотря на всего его многочисленные... МНОГОЧИСЛЕННЫЕ ошибки, он хороший и доблестный воин. Я бы представила тебя, но он скальд... он получает такое удовольствие, когда рассказывает о себе, что я не буду отнимать у него этой возможности.~ */
  IF ~~ THEN EXTERN ~BDVOGHIL~ 69
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALIJ~ 20
END

IF ~~ THEN BEGIN 20 // from:
  SAY #47466 /* ~Тебе не кажется, что сейчас у нас есть дела поважнее, а?~ */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 1
END

IF ~~ THEN BEGIN 21 // from:
  SAY #47528 /* ~Валис и Коринт, следопыты Леопаса. Одна обвиняет другого в предательстве. Ты не мог это забыть.~ */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 16
END

IF ~~ THEN BEGIN 22 // from:
  SAY #47545 /* ~Это Коринт, один из следопытов Леопаса. Валис обвиняет его в том, что он предал Освободительный поход в деревне Иннисфолл. Ты должен был определить достоверность этих заявлений. Пожалуйста, не говори мне, что ты уже это забыл...~ */
  IF ~~ THEN EXTERN ~BDCORINT~ 11
END

IF ~~ THEN BEGIN 23 // from:
  SAY #36850 /* ~Неужто минуло так много времени, что ты уже не узнаешь свою жену?~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 29
END

IF ~~ THEN BEGIN 24 // from:
  SAY #57959 /* ~Что ты такое говоришь. Это чудо, что Кхалид удержал форт. Другой на его месте мог бы давно его сдать.~ */
  IF ~~ THEN EXTERN ~BDKHALID~ 42
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN EXTERN ~BDRASAAJ~ 20
END

IF ~~ THEN BEGIN 25 // from:
  SAY #49493 /* ~Прояви немного сочувствия, <CHARNAME>. Это семья страдает. Как вы очутились в Бриджфорте, Сендерин?~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 1
END

IF ~~ THEN BEGIN 26 // from:
  SAY #49522 /* ~Что за муха тебя укусила, <CHARNAME>. Нет никакой надобности себя так вести. Прости его, Сендерин.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 8
END

IF ~  AreaCheck("BD0114")
Global("BD_POINT6","BD0114",2)
~ THEN BEGIN 27 // from:
  SAY #47215 /* ~Жук-носорог. Он здесь, чтобы питаться яйцами пауков. Будет лучше для нас, если мы позволим. ~ */
  IF ~~ THEN DO ~SetGlobal("BD_POINT6","BD0114",3)
~ EXIT
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN EXTERN ~BDBAELOJ~ 20
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 16
END

IF ~~ THEN BEGIN 28 // from:
  SAY #47293 /* ~Со временем, все мы сталкиваемся с утратой близкого нам человека. Мне жаль, что тебе пришлось столкнуться со своей.~ */
  IF ~~ THEN EXTERN ~BDTHARAN~ 13
END

IF ~~ THEN BEGIN 29 // from:
  SAY #50806 /* ~Это не естественное поведение для цыплёнка, <CHARNAME>. Если только это не лантанский цыплёнок. Но я не думаю, что это так.~ */
  IF ~~ THEN EXTERN ~BDDOGW01~ 1
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALIJ~ 84
END

IF ~~ THEN BEGIN 30 // from:
  SAY #36999 /* ~А ты думал иначе?~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 124
END

IF ~~ THEN BEGIN 31 // from:
  SAY #37256 /* ~Всё, за что мы боролись на протяжении последних нескольких недель, ты отправил<PRO_HIMHER> коту под хвост, <CHARNAME>. Что Горион увидел в тебе, я никогда не узнаю.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #37604 /* ~Она тебе может не нравиться, <CHARNAME>, но такие оскорбления неуместны. В будущем следи за языком.~ */
  IF ~~ THEN EXTERN ~BDBENCE~ 37
END

IF ~~ THEN BEGIN 33 // from:
  SAY #40981 /* ~Я чувствую себя странно. Моя голова кружится.~ */
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #40982 /* ~Может тебе стоит присесть на минутку.~ */ GOTO 34
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #40982 /* ~Может тебе стоит присесть на минутку.~ */ EXTERN ~BDSAFANJ~ 72
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #40983 /* ~Как и моя. Вонь невыносимая.~ */ GOTO 34
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #40983 /* ~Как и моя. Вонь невыносимая.~ */ EXTERN ~BDDORNJ~ 26
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #40984 /* ~Пойдем поищем свежий воздух.~ */ GOTO 34
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #40984 /* ~Пойдем поищем свежий воздух.~ */ EXTERN ~BDRASAAJ~ 32
END

IF ~~ THEN BEGIN 34 // from: 33.0 33.2 33.4
  SAY #40985 /* ~Нет, я... я чувствую что-то. Кого-то. У себя в голове. Они пытаются что-то сказать мне...~ */
  IF ~  CheckStatGT("JAHEIRA",10,CON)
~ THEN REPLY #40986 /* ~Что они говорят? Сконцентрируйся, Джахейра.~ */ GOTO 35
  IF ~  !CheckStatGT("JAHEIRA",10,CON)
~ THEN REPLY #40986 /* ~Что они говорят? Сконцентрируйся, Джахейра.~ */ GOTO 36
  IF ~  CheckStatGT("JAHEIRA",10,CON)
~ THEN REPLY #40987 /* ~Не обращай внимания на голоса, сосредоточься на мне. Не сдавайся.~ */ GOTO 35
  IF ~  !CheckStatGT("JAHEIRA",10,CON)
~ THEN REPLY #40987 /* ~Не обращай внимания на голоса, сосредоточься на мне. Не сдавайся.~ */ GOTO 36
  IF ~~ THEN REPLY #40988 /* ~Уходим, живо!~ */ GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 34.0 34.2
  SAY #40989 /* ~Их голоса... споры в воздухе. Они... ух... они слышат мою скорбь по ним. Голоса улетучиваются на север, с трупом.~ */
  IF ~~ THEN REPLY #40990 /* ~Молодец, Джахейра.~ */ DO ~SetGlobal("bd_get_sdd308_journal","myarea",1)
~ EXTERN ~BDDYINGM~ 1
  IF ~~ THEN REPLY #40991 /* ~Спасибо, что поговорила со спорами-призраками. Наверное...~ */ DO ~SetGlobal("bd_get_sdd308_journal","myarea",1)
~ EXTERN ~BDDYINGM~ 1
  IF ~~ THEN REPLY #40992 /* ~В следующий раз предупреждай меня об опасности этих существ.~ */ DO ~SetGlobal("bd_get_sdd308_journal","myarea",1)
~ EXTERN ~BDDYINGM~ 1
END

IF ~~ THEN BEGIN 36 // from: 34.1 34.3 34.4
  SAY #40993 /* ~Они такие громкие, я не могу... не могу разобрать их. Ой!~ */
  IF ~~ THEN REPLY #40994 /* ~Джахейра!~ */ DO ~ForceSpell("JAHEIRA",HULK_CONFUSION)
~ EXIT
END

IF ~~ THEN BEGIN 37 // from:
  SAY #56414 /* ~Я могу понять его, приспособившись. Это старший миконид. Он говорит, что мы нарушили священное... нет, не священное... место покоя мёртвых грибов.~ */
  IF ~~ THEN EXTERN ~BDMYCELD~ 1
END

IF ~~ THEN BEGIN 38 // from:
  SAY #56420 /* ~Кажется, для них это имеет большое значение.~ */
  IF ~~ THEN EXTERN ~BDMYCELD~ 11
END

IF ~~ THEN BEGIN 39 // from:
  SAY #56422 /* ~Ему не нужны извинения. Ему нужна месть.~ */
  IF ~~ THEN EXTERN ~BDMYCELD~ 11
END

IF ~~ THEN BEGIN 40 // from:
  SAY #41408 /* ~С этого дня у детей воды теперь одним страхом меньше.~ */
  IF ~~ THEN EXTERN ~BDPWATER~ 6
END

IF ~~ THEN BEGIN 41 // from:
  SAY #41517 /* ~Что делает этот мужчина... это неправильно. Он не слуга природы, он искажает ее вдоль и поперек, издевается над правильным порядком вещей.~ */
  IF ~~ THEN EXTERN ~BDFERRUS~ 25
END

IF ~~ THEN BEGIN 42 // from:
  SAY #40327 /* ~Осторожно, <CHARNAME>. Не нравится мне, как это выглядит.~ */
  IF ~~ THEN EXTERN ~BDPCRUS~ 2
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALIJ~ 32
END

IF ~~ THEN BEGIN 43 // from:
  SAY #40329 /* ~В этом месте мы вряд ли найдем союзников. Если мы хотим приблизиться, то следует делать это осторожно.~ */
  IF ~~ THEN EXTERN ~BDPCRUS~ 2
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 84
END

IF ~~ THEN BEGIN 44 // from:
  SAY #40363 /* ~Заражение произошло из-за гриба. Мои навыки не позволят исцелить его. Отвар из грибных наростов может помочь, но потребуется время, чтобы определить правильные ингредиенты. Боюсь, слишком много времени.~ */
  IF ~~ THEN EXTERN ~BDPCRUS~ 6
END

IF ~~ THEN BEGIN 45 // from:
  SAY #41426 /* ~Я не доверяю ему. В его глазах тьма.~ */
  IF ~~ THEN EXTERN ~BDFERRUS~ 3
END

IF ~~ THEN BEGIN 46 // from:
  SAY #41554 /* ~Микониды — мощные существа, которые обитают в темных, влажных местах. Они могут быть очень опасными, а старший может противостоять всем нашим способностям.~ */
  IF ~~ THEN EXTERN ~BDFERRUS~ 30
END

IF ~  Global("BD_SDD317_WYRMS","BD5100",0)
~ THEN BEGIN 47 // from:
  SAY #41577 /* ~Я чувствую... сильный гнев. Что-то тут совсем-совсем не так...~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD317_WYRMS","BD5100",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BDMINSCJ~ 85
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 85
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN EXTERN ~BDMKHIIJ~ 80
END

IF ~  Global("BD_SDD317_WYRMS","BD5100",3)
~ THEN BEGIN 48 // from:
  SAY #41593 /* ~Посмотри на них... их тела, их души испорчены грязной магией. Их крылья укорочены, чтобы они никогда не коснулись неба. Их языки помнят вкус своих детенышей. Их глаза... никогда не видела такого отчаяния. Покончить с их существованием было бы милосердно.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD317_WYRMS","BD5100",4)
AddJournalEntry(61916,QUEST_DONE)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 129
END

IF ~~ THEN BEGIN 49 // from:
  SAY #51140 /* ~Отвратительный обычай. Мы не должны в этом участвовать.~ */
  IF ~~ THEN EXTERN ~BDWAIZAH~ 18
END

IF ~~ THEN BEGIN 50 // from:
  SAY #50151 /* ~И на это есть веские причины.~ */
  IF ~~ THEN EXTERN ~BDHALATA~ 3
END

IF ~~ THEN BEGIN 51 // from:
  SAY #62514 /* ~Да, обвинить призрачного дракона в трусости. Это должно хорошо закончиться.~ */
  IF ~~ THEN EXTERN ~BDHALATA~ 16
END

IF ~~ THEN BEGIN 52 // from:
  SAY #37891 /* ~Возможно, они пытались захватить тебя, а не убить.~ */
  IF ~~ THEN EXTERN ~BDNEDERL~ 48
  IF ~  IsValidForPartyDialogue("glint")
~ THEN EXTERN ~BDGLINTJ~ 99
END

IF ~~ THEN BEGIN 53 // from:
  SAY #61100 /* ~Потухшее пламя не восстановить, как и не воскресить мёртвое дитя Баала. И от того, и от другого остаётся только пепел.~ */
  IF ~~ THEN EXTERN ~BDNEDERL~ 48
END

IF ~~ THEN BEGIN 54 // from:
  SAY #37897 /* ~Он не арфист. Он ХОЧЕТ быть арфистом.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut39",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 55 // from:
  SAY #62403 /* ~Это всё?~ */
  IF ~~ THEN EXTERN ~BDSKIE~ 57
END

IF ~~ THEN BEGIN 56 // from:
  SAY #38540 /* ~Неприятно это признавать, но тэец прав.~ */
  IF ~~ THEN EXTERN ~BDDELANC~ 76
END

IF ~~ THEN BEGIN 57 // from:
  SAY #38752 /* ~Это всё, чего боялись арфисты, и даже больше...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 58 // from:
  SAY #58092 /* ~Я знал, что я не был в опасности. Ты действовал не безошибочно, <CHARNAME>, но я бы доверил тебе свою жизнь.~ */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 78
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 79
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 80
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 81
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 59 // from:
  SAY #41666 /* ~Нет! Я не собираюсь снова терять свою возлюбленную!~ */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 74
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 75
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 76
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 77
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 60 // from:
  SAY #39006 /* ~Сделка с дьяволом — не сделка вообще!~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 111
END

IF ~~ THEN BEGIN 61 // from:
  SAY #41704 /* ~Попробуй взять меня, дьявол... если сможешь!~ */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  !Global("bd_thrix_mark_jaheira","global",1)
Global("BD_Sacrifice_Jaheira","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 62 // from:
  SAY #41706 /* ~Ты играл<PRO_HIMHER> в опасную игру с этим дьяволом. Больше так не делай.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Sacrifice_Jaheira","bd4500",3)
~ EXIT
END

IF ~  Global("bd_thrix_mark_jaheira","global",1)
Global("BD_Sacrifice_Jaheira","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 63 // from:
  SAY #69998 /* ~Мне не привычно быть обменным товаром в подобных сделках, <CHARNAME>. Я прослежу за этим дьяволом, а когда он вернётся, я буду надеяться, что ты примешь верное решение, и поможешь мне уничтожить его.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Sacrifice_Jaheira","bd4500",3)
~ EXIT
END

IF ~~ THEN BEGIN 64 // from:
  SAY #61427 /* ~Дерзкие замечания не делают тебе чести. Каэлар говорит о вещах колоссальной важности: опрометчивые действия будут иметь свои последствия не только для неё самой и её дяди, но и для всех нас и для всего Побережья Меча.~ */
  IF ~~ THEN EXTERN ~BDAUN~ 13
END

IF ~~ THEN BEGIN 65 // from:
  SAY #39277 /* ~Она заплатила за свое высокомерие.~ */
  IF ~~ THEN EXTERN ~BDAUN~ 32
END

IF ~~ THEN BEGIN 66 // from:
  SAY #39340 /* ~Разлом между планами залатан. Авернус больше не угрожает Торилу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from:
  SAY #39398 /* ~Этого не может быть. Не могу поверить. Я И НЕ ВЕРЮ. Это должно быть... какой-то подставой. Горион не мог ошибаться!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 68 // from:
  SAY #39746 /* ~То, что сообщил наёмник Имоен — правда. Пока что тебе удалось избежать правосудия Кулака и Сильвершилда. Я обещал Гориону следить за тобой и защищать тебя, однако твои действия заставляют меня задуматься над этим обещанием.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 69 // from:
  SAY #39764 /* ~Мы тебе еще не помогали. Никто бы из нас тут не был, если бы не просьба Имоен.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 125
END

IF ~~ THEN BEGIN 70 // from:
  SAY #39770 /* ~Возможно и заметят... ЕСЛИ мы действительно совершили ошибку. В чём я сомневаюсь.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 126
END

IF ~~ THEN BEGIN 71 // from:
  SAY #39773 /* ~Я знаю, что думаю об этом. Если бы не Горион, я бы позволил Сильвершилду взять тебя.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 124
END

IF ~~ THEN BEGIN 72 // from:
  SAY #39776 /* ~Кто-то играет с нами.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 127
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN EXTERN ~BDKHALIJ~ 51
END

IF ~  GlobalGT("bd_plot","global",599)
GlobalLT("bd_plot","global",685)
~ THEN BEGIN 73 // from:
  SAY #39781 /* ~Сейчас мы сбежали, но мы не можем убегать вечно. Как ты ответишь на обвинения, выдвинутые против тебя, <CHARNAME>?  Одних твоих достижений не хватит, чтобы заслужить расположение жителей Врат Балдура.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 74 // from:
  SAY #39798 /* ~Кхалид, нет! Пожалуйста, я не могу потерять тебя снова...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 75 // from:
  SAY #39799 /* ~Назад! Назад, хлопающие стервятники, прочь от меня!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 76 // from:
  SAY #39800 /* ~Я... Что это? Что ты с нами сделал?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 77 // from:
  SAY #39801 /* ~Неужели этим всё и закончится?..~ */
  IF ~~ THEN EXTERN ~BDKHALIJ~ 57
END

IF ~~ THEN BEGIN 78 // from:
  SAY #40122 /* ~Я тоже это слышу. Эти лозы не природного происхождения.~ */
  IF ~~ THEN EXTERN ~BDJAMVEN~ 1
END

IF ~~ THEN BEGIN 79 // from:
  SAY #40953 /* ~Помочь восстановить естественный баланс — это благородная цель.~ */
  IF ~~ THEN EXTERN ~BDJAMVEN~ 14
END

IF ~~ THEN BEGIN 80 // from:
  SAY #40195 /* ~Ты нападешь на мирный круг? Я тебя не так представляла!~ */
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 125
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDJAMVEN~ 30
END

IF ~~ THEN BEGIN 81 // from:
  SAY #40197 /* ~Мне это не нравится. Природе нужна помощь, а ты отворачиваешься от нее.~ */
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 126
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDCHORST~ 11
END

IF ~~ THEN BEGIN 82 // from:
  SAY #40199 /* ~Ты проявил<PRO_HIMHER> мужество и характер, <CHARNAME>. Я горжусь тобой.~ */
  IF ~~ THEN EXTERN ~BDJAMVEN~ 27
END

IF ~~ THEN BEGIN 83 // from:
  SAY #40697 /* ~Зло тем, кто делает зло.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN EXTERN ~BDRASAAJ~ 55
END

IF ~~ THEN BEGIN 84 // from:
  SAY #40249 /* ~Думаю, он имеет в виду сахуагинов. Чешуйчатых гуманоидов, которые живут в воде.~ */
  IF ~~ THEN EXTERN ~BDLADLE~ 10
END

IF ~~ THEN BEGIN 85 // from:
  SAY #56478 /* ~Каждый раз, <CHARNAME>! Если у тебя нет проблем, ты найдёшь способ, чтобы найти их. Мы здесь, мы следуем за тобой. Настаивать на том, чтобы мы делали это в тишине - уже слишком.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 145
END

IF ~~ THEN BEGIN 86 // from:
  SAY #50305 /* ~Почему тебе всегда обязательно обесценивать свои добрые деяния такими грубыми требованиями об оплате?~ */
  IF ~~ THEN EXTERN ~BDHALAT~ 17
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 93
END

IF ~~ THEN BEGIN 87 // from:
  SAY #50360 /* ~Так он говорил.~ */
  IF ~~ THEN EXTERN ~BDHALAT~ 13
END

IF ~~ THEN BEGIN 88 // from:
  SAY #50362 /* ~Пощади нас, <CHARNAME>. От твоих стонов никому не легче.~ */
  IF ~~ THEN EXTERN ~BDHALAT~ 15
END

IF ~~ THEN BEGIN 89 // from:
  SAY #48942 /* ~Тише! Возможно, тебе следует быть более осторожным со своим именем.~ */
  IF ~~ THEN EXTERN ~BDDENELD~ 2
END

IF ~~ THEN BEGIN 90 // from:
  SAY #48069 /* ~Я никогда не была солдатом, но я знаю, что значит быть другим. Меня вырастили друиды, а не мои родители, и я часто чувствовала себя одинокой.~ */
  IF ~~ THEN EXTERN ~BDTAIELD~ 7
END

IF ~~ THEN BEGIN 91 // from:
  SAY #48071 /* ~У каждого есть причина ощущать одиночество. Каждый из нас прокладывает свой путь и сражается по своим собственным причинам. Ты должен найти в себе силы, чтобы выдержать, как и все мы.~ */
  IF ~~ THEN EXTERN ~BDTAIELD~ 6
END

IF ~~ THEN BEGIN 92 // from:
  SAY #48177 /* ~Этот мужчина тяжело болен. Его кожа настолько горячая, что может зажечь пергамент. Я знаю целебные травы, которые могут снизить лихорадку. Я немедленно начну изготавливать припарку.~ */
  IF ~~ THEN EXTERN ~BDXERRA~ 2
END

IF ~~ THEN BEGIN 93 // from:
  SAY #48203 /* ~Неугомонная энергия находится в конечностях этого мучжины, несмотря на его боль. Агония, похоже, разжигает ярость в его разуме. Я видела такое раньше, у крыс из Леса Вирмов. Мы должны быть осторожны или он... слишком поздно! Берегись!~ */
  IF ~~ THEN DO ~IncrementGlobal("bd_sdd302_patients_talked","bd3000",1)
ActionOverride("bdyestim",Polymorph(FIGHTER_MALE_HUMAN))
ChangeSpecifics("bdyestim",THIEF)
ActionOverride("bdyestim",Enemy())
ActionOverride("bdyestim",Attack([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 94 // from:
  SAY #48232 /* ~Она в плохом состоянии, друг мой. Если мы не найдем лекарство от этой болезни, она будет первой, кто умрёт. Из-за её расположения в центре лагеря, она подвергается воздействию своих больных товарищей. Я думаю, что такая близость ухудшает ситуацию.~ */
  IF ~~ THEN EXTERN ~BDZIDRAN~ 2
END

IF ~~ THEN BEGIN 95 // from:
  SAY #48281 /* ~Кора терновника, растущего в этих краях, обладает многими целебными свойствами. Я предлагаю, чтобы мы отправились в лес, чтобы найти его.~ */
  IF ~~ THEN DO ~AddJournalEntry(61440,QUEST)
SetGlobal("bd_sdd302_uncommon_cold","global",2)
SetGlobal("bd_sdd302_blackthorn","global",1)
~ EXTERN ~BDDOSIA~ 16
END

IF ~~ THEN BEGIN 96 // from:
  SAY #48340 /* ~Я сделаю всё, что смогу. Я уже встречала крыс с такими симптомами, как у тех страдающих в лагере - я распрашиваю существо, что оно делает, когда его стая заболевает.~ */
  IF ~~ THEN EXTERN ~BDFRAT~ 9
END

IF ~~ THEN BEGIN 97 // from:
  SAY #48343 /* ~В лесу растёт дерево, которое мы называем деревом терновника. Старые деревья обрушиваются и на их коре вырастает мох - крысы залезают в неё, чтобы облегчить болезнь. Мы должны найти дерево и собрать весь мох, который сможем - но оставим немного и для крыс.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd302_rat_hunt","global",4)
SetGlobal("bd_sdd302_blackthorn","global",1)
AddJournalEntry(61440,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 98 // from:
  SAY #48691 /* ~Если ты считаешь, что это к лучшему, я исцелю этого мужчину.~ */
  IF ~~ THEN EXTERN ~BDHYRETH~ 2
END

IF ~~ THEN BEGIN 99 // from:
  SAY #50993 /* ~Упорство может быть восхитительной чертой, скальд, но порывы, лежащие в основе твоей настойчивости, столь же очевидны, сколь и утомительны.~ */
  IF ~~ THEN EXTERN ~BDDOSIA~ 49
END

IF ~  Global("bd_jaheira_reputation_warning","GLOBAL",1)
~ THEN BEGIN 100 // from:
  SAY #60621 /* ~<CHARNAME>. Я знаю, что сейчас непростые времена, и нужно принимать сложные решения во имя высшего блага. Но даже в этом случае я не стану молча смотреть на твоё жестокое поведение.~ */
  IF ~~ THEN REPLY #60622 /* ~Я и не хочу, чтобы ты молчала, Джахейра. Особенно, когда ты можешь дать такой ценный совет.~ */ DO ~SetGlobal("bd_jaheira_reputation_warning","GLOBAL",2)
~ GOTO 104
  IF ~~ THEN REPLY #60623 /* ~Думаешь, я зашёл слишком далеко?~ */ DO ~SetGlobal("bd_jaheira_reputation_warning","GLOBAL",2)
~ GOTO 102
  IF ~~ THEN REPLY #60624 /* ~Сомневаюсь, что ты вообще когда-нибудь могла просто стоять молча.~ */ DO ~SetGlobal("bd_jaheira_reputation_warning","GLOBAL",2)
~ GOTO 101
  IF ~  IsValidForPartyDialogue("Khalid")
~ THEN REPLY #60625 /* ~Тогда уходи, а лучше - убегай. Возможно, ты и не умеешь стоять молча, зато я могу сделать так, чтобы ты молча лежала.~ */ DO ~SetGlobal("bd_jaheira_reputation_warning","GLOBAL",2)
~ EXTERN ~BDKHALIJ~ 96
  IF ~  !IsValidForPartyDialogue("Khalid")
~ THEN REPLY #60625 /* ~Тогда уходи, а лучше - убегай. Возможно, ты и не умеешь стоять молча, зато я могу сделать так, чтобы ты молча лежала.~ */ DO ~SetGlobal("bd_jaheira_reputation_warning","GLOBAL",2)
~ GOTO 103
END

IF ~~ THEN BEGIN 101 // from: 100.2
  SAY #60626 /* ~Смейся надо мной, если хочешь. Меня мало заботит, что ты думаешь. Важно то, что ты делаешь. И твои недавние поступки оскорбляют меня. Можешь и дальше продолжать в том же духе, но уже без меня. Я предупреждаю тебя из уважения, но второй раз я этого делать не стану.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 102 // from: 100.1
  SAY #60627 /* ~Пока ещё ты не зашёл слишком далеко, но уже скоро такой день наступит. И когда это случится, хотя это и причинит мне невероятную боль, у меня не будет другого выбора, кроме как оставить тебя на произвол судьбы. Не заставляй меня делать этого. Пожалуйста.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 103 // from: 100.4
  SAY #60629 /* ~О, я пойду. И сделаю это с удовольствием. Я думала, возможно, я смогу вынести тот смрад, который окружает тебя, но я чувствую себя намного счастливее, когда мне не приходится делать этого.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 104 // from: 100.0
  SAY #60630 /* ~Возможно, с тобой ещё не всё потеряно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 105 // from:
  SAY #60655 /* ~Кхалид прав. Так больше не может продолжаться. Береги себя, <CHARNAME>. Ты идёшь по тёмному пути. Я опасаюсь того, куда он может вывести тебя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_npc_camp","locals",1)
SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
JumpToObject("khalid")
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 106 // from:
  SAY #60658 /* ~Береги себя, <CHARNAME>. Ты идёшь по тёмному пути. Я опасаюсь того, куда он может вывести тебя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_npc_camp","locals",1)
SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
JumpToObject("khalid")
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 107 // from:
  SAY #69127 /* ~Такой закон природы. Сильные выживают, слабые гибнут. Мы не должны вмешиваться.~ */
  IF ~~ THEN EXIT
END
