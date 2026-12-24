// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDANDRUS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDANDRUS~

IF ~  Global("bd_plot","global",485)
~ THEN BEGIN 0 // from:
  SAY #65612 /* ~Мощная магия изменения с оттенком зла. А также с примесью заклинаний иллюзии. Идите осторожно.~ [BD65612] */
  IF ~~ THEN DO ~SetGlobal("bd_illusion_magic_response","GLOBAL",1)
~ EXTERN ~BDBENCE~ 105
END

IF ~  AreaCheck("bd4300")
NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #65664 /* ~Я впечатлена, <CHARNAME>. Когда я узнала, что ты в хранилище, я не была уверена, что ты справишься с этой задачей. Я так рада, что ошиблась.~ [BD65664] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4300")
NumTimesTalkedToGT(0)
~ THEN BEGIN 2 // from:
  SAY #65665 /* ~Почему ты всё ещё прячешься в этой мрачной дыре? Разве ты не должен праздновать или, по крайней мере, наслаждаться заслуженным отдыхом?~ [BD65665] */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_battle","global",5)
~ THEN BEGIN 3 // from:
  SAY #69150 /* ~Спасите<PRO_SONDAUGHTER>! Нам нужна помощь. Когда Фосси переделала эту взрывчатку в бочонок «ба-бах!», остался очень нестабильный взрывоопасный остаток. Мы хотели использовать его, как оружие против освободительного похода, но если огонь попадёт на бочки, мы все погибнем.~ [BD69150] */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",5)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #60325 /* ~Тебе придётся сдерживать освободителей, пока я не стабилизирую бочки.~ [BD60325] */
  IF ~~ THEN REPLY #60326 /* ~Успокойтесь. Я здесь. Кто тут главный?~ */ EXTERN ~BDGARRUS~ 0
  IF ~~ THEN REPLY #60327 /* ~Я не дам этому случиться. Всё будет хорошо. Кто командует обороной?~ */ EXTERN ~BDGARRUS~ 0
  IF ~~ THEN REPLY #60340 /* ~Прекрати бормотать, ты, жалкая бесхребетная амёба! Кто из твоих псов тут главный?~ */ EXTERN ~BDGARRUS~ 0
END

IF ~~ THEN BEGIN 5 // from:
  SAY #60348 /* ~Они у северного входа в лагерь. Когда они прорвутся, я дам тебе знать - ты сможешь выбрать, кто из воинов будет с ними сражаться. Когда враг падёт или если тебе придётся отступить - снова поговори со мной.~ [BD60348] */
  IF ~~ THEN DO ~SetGlobalTimer("bd_new_wave","bd3000",THREE_MINUTES)
StartCutSceneMode()
StartCutSceneEx("bdcut40a",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #60350 /* ~Я останусь здесь и буду охранять бочки со взрывчаткой. Если освободители захватят их, нам конец. Возьми солдат и разберись с троллями.~ [BD60350] */
  IF ~~ THEN REPLY #60353 /* ~Аузиэль, возьми воров, скройтесь в тенях и атакуйте по моей команде.~ */ EXTERN ~BDAUZIEL~ 2
  IF ~  Global("bd_battle_team6","global",0)
~ THEN REPLY #69158 /* ~Они послали монстров против нас? Мы встретим их своими. Слуги Колдхерта - уничтожьте троллей!~ */ DO ~SetGlobal("bd_battle_team6","global",12)
~ GOTO 7
  IF ~  Global("bd_battle_team5","global",0)
~ THEN REPLY #69157 /* ~Последователи Думатойна, приготовьтесь! Тролли сильны, но никто не может противостоять божественной воле.~ */ DO ~SetGlobal("bd_battle_team5","global",12)
~ EXTERN ~BDDEEP~ 0
  IF ~~ THEN REPLY #60351 /* ~Лучники! Поджигайте стрелы и помогите мне оттеснить троллей!~ */ DO ~SetGlobal("bd_achievement_option","global",1)
SetGlobal("bd_battle_team1","global",12)
~ EXTERN ~BDGARRUS~ 8
  IF ~~ THEN REPLY #60352 /* ~Мордаус, собирай боевых магов. Попробуем вместе справиться с этими троллями.~ */ DO ~SetGlobal("bd_battle_team4","global",12)
~ EXTERN ~BDMORDAU~ 0
  IF ~~ THEN REPLY #60354 /* ~Стайсич, ты и твои убийцы волшебников идут со мной. Нас ждут тролли.~ */ DO ~SetGlobal("bd_battle_team2","global",12)
~ EXTERN ~BDSTYSIC~ 0
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #65399 /* ~Когда ты справишься с угрозой или увидишь, что не сможешь победить троллей, возвращайся ко мне. Удачи тебе, герой.~ [BD65399] */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",12)
StartCutSceneMode()
StartCutSceneEx("bdcut40b",TRUE)
~ EXIT
END

IF ~  OR(2)
Global("bd_battle","global",14)
Global("bd_battle","global",15)
~ THEN BEGIN 8 // from:
  SAY #65413 /* ~Хорошая работа, <CHARNAME>. Сейчас ты можешь перевести дыхание, исцелиться и перевооружиться, пока освободители не возобновили атаку.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_battle","global",14)
~ THEN DO ~SetGlobal("bd_battle","global",15)
SetGlobalTimer("bd_new_wave","bd3000",FIVE_ROUNDS)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #60386 /* ~Волшебники? Дьявол бы их побрал! Я не могу оставить бочки, я подвергну опасности весь лагерь. Тебе придётся взять солдат и остановить их, <CHARNAME>!~ [BD60386] */
  IF ~  Global("bd_battle_team3","global",0)
~ THEN REPLY #60389 /* ~Сложновато читать заклинания, когда между рёбер у тебя торчит кинжал. Аузиэль, твои ребята готовы?~ */ DO ~SetGlobal("bd_battle_team3","global",22)
~ EXTERN ~BDAUZIEL~ 5
  IF ~  Global("bd_battle_team6","global",0)
~ THEN REPLY #69169 /* ~Рабы Колдхерта, я приказываю вам - уничтожить врага!~ */ DO ~SetGlobal("bd_battle_team6","global",22)
SetGlobal("bd_battle","global",22)
StartCutSceneMode()
StartCutSceneEx("bdcut40c",TRUE)
~ EXIT
  IF ~  Global("bd_battle_team5","global",0)
~ THEN REPLY #69168 /* ~Выше топоры, слуги Думатойна! Настал наш час!~ */ DO ~SetGlobal("bd_battle_team5","global",22)
~ EXTERN ~BDDEEP~ 2
  IF ~  Global("bd_battle_team1","global",0)
OR(2)
!Global("BD_TRAINED_TAIELD","BD3000",2)
Dead("bdtaield")
~ THEN REPLY #60390 /* ~Гаррус, готовь лучников. Стрелы - самый верный способ одолеть их.~ */ DO ~SetGlobal("bd_battle_team1","global",22)
~ EXTERN ~BDGARRUS~ 9
  IF ~  Global("bd_battle_team1","global",0)
Global("BD_TRAINED_TAIELD","BD3000",2)
!Dead("bdtaield")
~ THEN REPLY #60390 /* ~Гаррус, готовь лучников. Стрелы - самый верный способ одолеть их.~ */ DO ~SetGlobal("bd_battle_team1","global",22)
~ EXTERN ~BDTAIELD~ 11
  IF ~  Global("bd_battle_team4","global",0)
~ THEN REPLY #60388 /* ~Мы встретим их как подобает: заклинание за заклинание, магия против магии. Мордаус, готовь боевых магов!~ */ DO ~SetGlobal("bd_battle_team4","global",22)
~ EXTERN ~BDMORDAU~ 1
  IF ~  Global("bd_battle_team2","global",0)
~ THEN REPLY #60387 /* ~Освободители послали колдунов, к счастью, у нас есть убийцы волшебников. Стайсич, ты со мной?~ */ DO ~SetGlobal("bd_achievement_option","global",1)
SetGlobal("bd_battle_team2","global",22)
~ EXTERN ~BDSTYSIC~ 1
END

IF ~  OR(2)
Global("bd_battle","global",24)
Global("bd_battle","global",25)
!Dead("dosia")
~ THEN BEGIN 10 // from:
  SAY #65416 /* ~Исцелись и приготовься, <CHARNAME>. Скоро освободители снова пойдут в наступление.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_battle","global",24)
~ THEN DO ~SetGlobal("bd_battle","global",25)
SetGlobalTimer("bd_new_wave","bd3000",FIVE_ROUNDS)
~ EXIT
END

IF ~  OR(2)
Global("bd_battle","global",24)
Global("bd_battle","global",25)
Dead("dosia")
~ THEN BEGIN 11 // from:
  SAY #65417 /* ~Перевооружись и приготовься, <CHARNAME>. Скоро освободители снова пойдут в атаку.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_battle","global",24)
~ THEN DO ~SetGlobal("bd_battle","global",25)
SetGlobalTimer("bd_new_wave","bd3000",FIVE_ROUNDS)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #60418 /* ~<CHARNAME>! Останови освободителей, не дай им добраться до нас! Забирай один отряд, а другой оставь здесь - пусть прикрывают меня со спины!~ [BD60418] */
  IF ~  Global("bd_battle_team3","global",0)
~ THEN REPLY #60420 /* ~Аузиэль, ты готов дать бой нашим врагам?~ */ DO ~SetGlobal("bd_achievement_option","global",1)
SetGlobal("bd_battle_team3","global",32)
~ EXTERN ~BDAUZIEL~ 6
  IF ~  Global("bd_battle_team6","global",0)
~ THEN REPLY #69175 /* ~Они не ожидают встретить противником нежить. Слуги Колдхерта, опрокиньте врага!~ */ DO ~SetGlobal("bd_battle_team6","global",32)
SetGlobal("bd_battle","global",32)
StartCutSceneMode()
StartCutSceneEx("bdcut40d",TRUE)
~ EXIT
  IF ~  Global("bd_battle_team5","global",0)
~ THEN REPLY #69174 /* ~Дипвейн, сейчас самое время. Пусть эти дураки попробуют дварфскую сталь.~ */ DO ~SetGlobal("bd_battle_team5","global",32)
~ EXTERN ~BDDEEP~ 3
  IF ~  Global("bd_battle_team1","global",0)
OR(2)
!Global("BD_TRAINED_TAIELD","BD3000",2)
Dead("bdtaield")
~ THEN REPLY #60422 /* ~Лучше всего атаковать их с расстояния. Лучники! Вы готовы отплатить Каэлар за ту кровь, которую она пролила в последние недели?~ */ DO ~SetGlobal("bd_battle_team1","global",32)
~ EXTERN ~BDGARRUS~ 10
  IF ~  Global("bd_battle_team1","global",0)
Global("BD_TRAINED_TAIELD","BD3000",2)
!Dead("bdtaield")
~ THEN REPLY #60422 /* ~Лучше всего атаковать их с расстояния. Лучники! Вы готовы отплатить Каэлар за ту кровь, которую она пролила в последние недели?~ */ DO ~SetGlobal("bd_battle_team1","global",32)
~ EXTERN ~BDTAIELD~ 12
  IF ~  Global("bd_battle_team4","global",0)
OR(2)
!Global("BD_TRAINED_GARROLD","BD3000",2)
Dead("bdgarrol")
~ THEN REPLY #60419 /* ~Что скажете, боевые маги? Готовы встретить приспешников Сияющей Леди?~ */ DO ~SetGlobal("bd_battle_team4","global",32)
~ EXTERN ~BDMORDAU~ 2
  IF ~  Global("bd_battle_team4","global",0)
Global("BD_TRAINED_GARROLD","BD3000",2)
!Dead("bdgarrol")
~ THEN REPLY #60419 /* ~Что скажете, боевые маги? Готовы встретить приспешников Сияющей Леди?~ */ DO ~SetGlobal("bd_battle_team4","global",32)
~ EXTERN ~BDGARROL~ 8
  IF ~  Global("bd_battle_team2","global",0)
~ THEN REPLY #60421 /* ~Стайсич, собирай своих людей. Пора убивать освободителей!~ */ DO ~SetGlobal("bd_battle_team2","global",32)
~ EXTERN ~BDSTYSIC~ 3
END

IF ~  OR(2)
Global("bd_battle","global",34)
Global("bd_battle","global",35)
~ THEN BEGIN 13 // from:
  SAY #65420 /* ~Чёрт бы побрал эту дварфиху! Я пока так и не смогла стабилизировать взрывчатку. Исцелись и перевооружись, если сможешь - Освободительный поход снова нападёт на нас рано или поздно.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_battle","global",34)
~ THEN DO ~SetGlobal("bd_battle","global",35)
SetGlobalTimer("bd_new_wave","bd3000",FIVE_ROUNDS)
~ EXIT
END

IF ~  Global("bd_battle","global",36)
~ THEN BEGIN 14 // from:
  SAY #60447 /* ~Они атакуют всё реже. Мы должны воспользоваться моментом и прикончить освободителей, пока не прибыло подкрепление. Если мы поднажмём, мы сможет разбить их.~ [BD60447] */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",41)
OpenDoor("door02")
AddJournalEntry(65422,QUEST)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #60448 /* ~Центральная улица зачищена. Двигайтесь на север и прикончите остатки их армии. Вперед, выиграйте эту битву для нас!~ [BD60448] */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_battle_failed","bd3000",0)
Global("bd_andrus_fail","locals",0)
~ THEN BEGIN 16 // from:
  SAY #60462 /* ~Плохо, всё очень плохо. Половина лагеря пылает огнём, со всех сторон наступают освободители, и Дагдип... Не знаю, что она сделала, но что бы то ни было, я не могу обезвредить взрывчатку!~ [BD60462] */
  IF ~~ THEN REPLY #60463 /* ~Я могу что-то сделать?~ */ DO ~SetGlobal("bd_andrus_fail","locals",1)
~ GOTO 17
  IF ~~ THEN REPLY #60464 /* ~Мы можем использовать бочки против освободителей?~ */ DO ~SetGlobal("bd_andrus_fail","locals",1)
~ GOTO 18
  IF ~~ THEN REPLY #60465 /* ~Прекрати ныть, маг. Битва ещё не окончена.~ */ DO ~SetGlobal("bd_andrus_fail","locals",1)
~ GOTO 19
END

IF ~~ THEN BEGIN 17 // from: 16.0 18.0 19.0
  SAY #60467 /* ~Не подпускай освободителей ко мне и к бочкам так долго, как только сможешь. Я попробую обезвредить взрывчатку.~ [BD60467] */
  IF ~~ THEN DO ~AddJournalEntry(66901,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #60469 /* ~Это отнюдь не безопасно. Если моё заклинание ослабнет, то взрыв сотрёт с лица Торила добрую половину Высокой Топи.~ [BD60469] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 19 // from: 16.2
  SAY #60470 /* ~А конец может быть ближе, чем ты думаешь. Если моё заклинание ослабнет, хоть на секунду, то взрыв сотрёт с лица Торила добрую половину Высокой Топи.~ [BD60470] */
  IF ~~ THEN GOTO 17
END

IF ~  GlobalGT("bd_battle_failed","bd3000",0)
GlobalLT("bd_battle","global",45)
Global("bd_andrus_fail","locals",1)
~ THEN BEGIN 20 // from:
  SAY #60467 /* ~Не подпускай освободителей ко мне и к бочкам так долго, как только сможешь. Я попробую обезвредить взрывчатку.~ [BD60467] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd3000")
!Global("bd_battle","global",0)
~ THEN BEGIN 21 // from:
  SAY #62606 /* ~Я люблю поболтать, но в данный момент я бы предпочла не разлететься на куски обугленной плоти. Не отвлекай меня от дела.~ */
  IF ~~ THEN EXIT
END
