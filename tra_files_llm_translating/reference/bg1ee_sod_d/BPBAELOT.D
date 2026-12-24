// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPBAELOT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPBAELOT~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #29149 /* ~Что дальше? А, у нас же тут кое-кто есть. Еще не будили? Подъем! Просыпайся бездельн<MANWOMAN>, а то вшами покроешься. Вставай и поприветствуй своего нового господина, Баэлота Распорядителя.~ [BPA101] */
  IF ~~ THEN DO ~SetGlobal("BLACK_PITS","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #29150 /* ~Можешь также поблагодарить меня, поскольку твоя никчемная жизнь скоро станет безмерно увлекательной и, скорее всего... короткой.~ [BPA102] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #29151 /* ~Тебя занесло сюда по неудачному мановению смерти. Ну, неудачному для тебя. Собирай снаряжение, подпоясывай чресла и готовься к бою. Наджим, мой покорный раб, позаботься обо всем.~ [BPA103] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #29152 /* ~И не забудь выделить немного денег на расходы!~ [BPA104] */
  IF ~~ THEN DO ~StartCutSceneMode()
LockScroll()
CreateVisualEffect("spdimndr",[848.612])
Wait(1)
Activate("BPNAJIM")
Wait(4)
ActionOverride("BPNAJIM",StartDialogNoSet(Player1))
UnlockScroll()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #29153 /* ~Я всё слы-ы-ышу!~ [BPA109] */
  IF ~~ THEN EXTERN ~BPNAJIM~ 4
END

IF WEIGHT #1 ~  GlobalLT("BPBAELOT_DIALOG","GLOBAL",10)
~ THEN BEGIN 5 // from:
  SAY #29154 /* ~Ты шляешься тут слишком долго, жалкое ничтожество! У тебя всё готово к первой битве на моей арене? Толпа ждет, и я хочу им показать настоящую бойню.~ [BPL101] */
  IF ~~ THEN REPLY #29155 /* ~Начинай уже.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("BPBAELOT_DIALOG","GLOBAL",11)
SetGlobal("TIER","GLOBAL",0)
SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("LAST_BATTLE","GLOBAL",0)
SetGlobal("T0_B1","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~~ THEN REPLY #29156 /* ~Мне еще надо кое-что сделать.~ */ EXIT
  IF ~~ THEN REPLY #29157 /* ~Пожалуйста, отпусти меня домой.~ */ DO ~SetGlobal("BPBAELOT_DIALOG","GLOBAL",11)
~ GOTO 7
  IF ~~ THEN REPLY #29158 /* ~Выходи сам на арену, Баэлот! Я одолею тебя и заработаю себе свободу!~ */ DO ~SetGlobal("BPBAELOT_DIALOG","GLOBAL",11)
LockScroll()
~ GOTO 10
END

IF WEIGHT #2 ~  Global("START_BATTLE","GLOBAL",2)
Global("T0_B1","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #29159 /* ~Ура! Итак, хочешь узнать, с какими грозными врагами тебе предстоит сначала сразиться?~ [BPL102] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 5.2
  SAY #29160 /* ~Боюсь, я не могу тебя отпустить. Этим я разочарую десятки крайне преданных поклонников моих извращенных развлечений! Ты только взгляни, сколько труда было вложено на создание этого огромного боевого комплекса! Ты же не хочешь, чтобы всё это пропадало зря, правда ведь?~ [BPL103] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #29161 /* ~Итак, как видишь, я ну никак не могу позволить тебе уйти. Твой единственный выбор — устроить в бойцовых ямах грандиозное представление.~ [BPL104] */
  IF ~~ THEN REPLY #29162 /* ~А если я откажусь?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #29163 /* ~Я просто убью тебя, конечно же. И, возможно, твоих близких тоже! А теперь пошире улыбнись и... О, боги, пожалуй, тебе лучше не улыбаться. Пусть священник осмотрит этот наибезобразнейший рот. В любом случае вернемся к теме. Хочешь ли узнать, против кого тебе предстоит сражаться?~ [BPL105] */
  IF ~~ THEN REPLY #29155 /* ~Начинай уже.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("BPBAELOT_DIALOG","GLOBAL",11)
SetGlobal("TIER","GLOBAL",0)
SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("LAST_BATTLE","GLOBAL",0)
SetGlobal("T0_B1","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~~ THEN REPLY #29156 /* ~Мне еще надо кое-что сделать.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.3
  SAY #29164 /* ~И какой в этом смысл? Если я погибну, кто позаботится о моих гостях? Кто будет присматривать за Наджимом? Кто будет привлекать новых бойцов для арены? На самом деле, твои слова просто смешны. Ну что, хочешь узнать, против кого тебе предстоит сражаться?~ [BPL106] */
  IF ~~ THEN REPLY #29155 /* ~Начинай уже.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("BPBAELOT_DIALOG","GLOBAL",11)
SetGlobal("TIER","GLOBAL",0)
SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("LAST_BATTLE","GLOBAL",0)
SetGlobal("T0_B1","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~~ THEN REPLY #29156 /* ~Мне еще надо кое-что сделать.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.0
  SAY #29165 /* ~Чтобы не тратить время впустую перед важными поединками, мы любим разогревать своих не совсем добровольных воинов легкой разминкой. И чтобы не слишком нагружать новоприбывших, обычно мы начинаем с кучки жалких, ни на что не годных гибберлингов!~ [BPT0B101] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #3 ~  Global("T0_B1","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #29166 /* ~Конечно, могло быть и хуже. Теперь мы знаем, что ты в состоянии уничтожить самых слабых противников. В следующий раз мы посмотрим, как ты справишься с теми, кто отъедался последние десять дней!~ [BPT0B102] */
  IF ~~ THEN DO ~GiveGoldForce(500)
AddXPObject(Player1,2500)
AddXPObject(Player2,2500)
AddXPObject(Player3,2500)
AddXPObject(Player4,2500)
AddXPObject(Player5,2500)
AddXPObject(Player6,2500)
SetGlobal("T0_B1","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",1)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #4 ~  Global("START_BATTLE","GLOBAL",2)
Global("T0_B2","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #29167 /* ~Возможно, они выглядят не очень внушительно, но эти гибберлинги уже прошли проверку в отличие от предыдущей жалкой кучки. Тебе придется попотеть, чтобы убить этих тварей!~ [BPT0B201] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #5 ~  Global("T0_B2","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",2)
~ THEN BEGIN 14 // from:
  SAY #29168 /* ~Браво, воите<SONDAUGHTER>, ты действительно сражаешься достойно! Теперь я вижу, что не ошибся, когда выбрал тебя на погибель в Темные Копи!~ [BPT0B202] */
  IF ~~ THEN DO ~GiveGoldForce(500)
AddXPObject(Player1,2500)
AddXPObject(Player2,2500)
AddXPObject(Player3,2500)
AddXPObject(Player4,2500)
AddXPObject(Player5,2500)
AddXPObject(Player6,2500)
SetGlobal("T0_B2","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",2)
SetGlobal("TIER","GLOBAL",1)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #6 ~  Global("START_BATTLE","GLOBAL",2)
Global("T1_B1","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #29169 /* ~Готовься, воите<SONDAUGHTER> Андердарка! Ужасная судьба уготована тебе вот этой шайкой разношерстных сволочей! Я вытащил их из одной убогой забегаловки. Пожалуй, победители и будут обмывать победу.~ [BPT1B101] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #7 ~  Global("T1_B1","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",101)
~ THEN BEGIN 16 // from:
  SAY #29170 /* ~Поздравляю, тебе удалось одолеть кучку этих пьяных шаромыг. Наджим позаботится, чтобы тебя как следует наградили.~ [BPT1B102] */
  IF ~~ THEN DO ~GiveGoldForce(1750)
AddexperienceParty(7300)
SetGlobal("T1_B1","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",101)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #8 ~  Global("T1_B1","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",101)
GlobalGT("LAST_BATTLE","GLOBAL",101)
~ THEN BEGIN 17 // from:
  SAY #29170 /* ~Поздравляю, тебе удалось одолеть кучку этих пьяных шаромыг. Наджим позаботится, чтобы тебя как следует наградили.~ [BPT1B102] */
  IF ~~ THEN DO ~GiveGoldForce(875)
AddexperienceParty(7300)
SetGlobal("T1_B1","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #9 ~  Global("START_BATTLE","GLOBAL",2)
Global("T1_B2","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #29171 /* ~Смотри же! Твои следующие противники — банда сильных хобгоблинов, которые попались мне возле Вотердипа. Я пообещал им свободу, если они изрешетят тебя, так что они просто ЖАЖДУТ шанса сбежать! В противном случае, мне придется дорабатывать свое пропускающее заклинание.~ [BPT1B201] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #10 ~  Global("T1_B2","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",102)
~ THEN BEGIN 19 // from:
  SAY #29172 /* ~О, боги! Надо было видеть их лица, когда до них дошло, что они больше никогда не увидят свои мерзкие логова, которые называют домом. Думаю, это заслуживает дополнительной награды.~ [BPT1B202] */
  IF ~~ THEN DO ~GiveGoldForce(2000)
AddexperienceParty(9125)
SetGlobal("T1_B2","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",102)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #11 ~  Global("T1_B2","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",102)
GlobalGT("LAST_BATTLE","GLOBAL",102)
~ THEN BEGIN 20 // from:
  SAY #29172 /* ~О, боги! Надо было видеть их лица, когда до них дошло, что они больше никогда не увидят свои мерзкие логова, которые называют домом. Думаю, это заслуживает дополнительной награды.~ [BPT1B202] */
  IF ~~ THEN DO ~GiveGoldForce(1000)
AddexperienceParty(9125)
SetGlobal("T1_B2","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #12 ~  Global("START_BATTLE","GLOBAL",2)
Global("T1_B3","GLOBAL",1)
~ THEN BEGIN 21 // from:
  SAY #29173 /* ~Мне очень нравится забавляться с заклинателями-недоучками. Я поймал этого наглого некроманта, когда он спасался бегством из Мензоберранзана. Как он туда попал, я не знаю. Но должен отметить, скелетов он призывает невероятно быстро.~ [BPT1B301] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #13 ~  Global("T1_B3","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",103)
~ THEN BEGIN 22 // from:
  SAY #29174 /* ~Поразительно! Кажется, у тебя талант убивать то, что уже мертво. Осталось только научиться делать это с большим изяществом и энтузиазмом.~ [BPT1B302] */
  IF ~~ THEN DO ~GiveGoldForce(2250)
AddexperienceParty(12167)
SetGlobal("T1_B3","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",103)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #14 ~  Global("T1_B3","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",103)
GlobalGT("LAST_BATTLE","GLOBAL",103)
~ THEN BEGIN 23 // from:
  SAY #29174 /* ~Поразительно! Кажется, у тебя талант убивать то, что уже мертво. Осталось только научиться делать это с большим изяществом и энтузиазмом.~ [BPT1B302] */
  IF ~~ THEN DO ~GiveGoldForce(1125)
AddexperienceParty(12167)
SetGlobal("T1_B3","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #15 ~  Global("START_BATTLE","GLOBAL",2)
Global("T1_B4","GLOBAL",1)
~ THEN BEGIN 24 // from:
  SAY #29175 /* ~Хоть магия и сильнее оружия, чего-то не хватает в изысканной дуэли заклинаний. Что за особенность такая неуловимая? Отбитые от мощных ударов внутренности, хруст костей и разодранная плоть. Вот, перед тобой команда сокрушительных бойцов, готовых выбить дух из любого возгордившегося противника!~ [BPT1B401] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #16 ~  Global("T1_B4","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",104)
~ THEN BEGIN 25 // from:
  SAY #29176 /* ~Что ж, ты можешь держать удар, но ты точно никого не заставишь драться с такими тупыми громилами. Для следующего поединка мне придется подыскать более интересных соперников!~ [BPT1B402] */
  IF ~~ THEN DO ~GiveGoldForce(2500)
AddexperienceParty(18250)
SetGlobal("T1_B4","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",104)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #17 ~  Global("T1_B4","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",104)
GlobalGT("LAST_BATTLE","GLOBAL",104)
~ THEN BEGIN 26 // from:
  SAY #29176 /* ~Что ж, ты можешь держать удар, но ты точно никого не заставишь драться с такими тупыми громилами. Для следующего поединка мне придется подыскать более интересных соперников!~ [BPT1B402] */
  IF ~~ THEN DO ~GiveGoldForce(1250)
AddexperienceParty(18250)
SetGlobal("T1_B4","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #18 ~  Global("START_BATTLE","GLOBAL",2)
Global("T1_B5","GLOBAL",1)
~ THEN BEGIN 27 // from:
  SAY #29177 /* ~Тебе удалось одолеть моих хобгоблинов, значит, ты не из слабых. Мой ручной заклинатель также пал от твоей руки, значит, с подготовкой у тебя тоже все в порядке. Похоже, я не могу полагаться на что-то одно по отдельности, поэтому я сокрушу тебя комбинацией таких бойцов. Продолжаем!~ [BPT1B501] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #19 ~  Global("T1_B5","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",105)
~ THEN BEGIN 28 // from:
  SAY #29178 /* ~Это немыслимо! Убирайся отсюда и забирай свою награду.~ [BPT1B502] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",105)
SetGlobal("T1_B5","GLOBAL",-1)
SetGlobal("TIER","GLOBAL",2)
GiveGoldForce(3000)
AddexperienceParty(18250)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #20 ~  Global("T1_B5","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",105)
GlobalGT("LAST_BATTLE","GLOBAL",105)
~ THEN BEGIN 29 // from:
  SAY #29178 /* ~Это немыслимо! Убирайся отсюда и забирай свою награду.~ [BPT1B502] */
  IF ~~ THEN DO ~SetGlobal("T1_B5","GLOBAL",-1)
AddexperienceParty(18250)
GiveGoldForce(1500)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #21 ~  Global("TIER","GLOBAL",2)
GlobalLT("BPBAELOT_DIALOG","GLOBAL",20)
Global("LAST_BATTLE","GLOBAL",105)
~ THEN BEGIN 30 // from:
  SAY #29179 /* ~Восхитительно! Превосходно! Невероятно! Невообразимо! Тебе удалось одолеть всех, кого я выставлял против тебя. Видимо, я прекрасно умею подбирать гладиаторов.~ [BPL201] */
  IF ~~ THEN DO ~SetGlobal("BPBAELOT_DIALOG","GLOBAL",20)
~ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #29180 /* ~Я не ожидал, что ты продержишься так долго, но в процессе этого я кое-что усвоил. Не волнуйся, очень скоро ты умрешь! Я подобрал своих самых редких существ. Скоро они раскроят тебе череп и полакомятся твоими сладкими внутренностями!~ [BPL202] */
  IF ~~ THEN REPLY #29181 /* ~Мои обязанности выполнены. Твои гости довольны! Позволь мне вернуться домой, а ты найдешь себе новых бойцов.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #29182 /* ~Ох, не надо выказывать столь нелепую капризность. Вот что я скажу: за проявленную тобой любезность к своему похищению и принуждению сражаться до смерти на благо моего дела, я дам тебе награду!~ [BPL203] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #29183 /* ~А теперь готовься к следующей битве. Скорее всего, тебя убьют, так что сейчас самое время провести траурные обряды, присущие твоей вере.~ [BPL204] */
  IF ~~ THEN EXIT
END

IF WEIGHT #22 ~  Global("START_BATTLE","GLOBAL",2)
Global("T2_B1","GLOBAL",1)
~ THEN BEGIN 34 // from:
  SAY #29184 /* ~Боюсь, у меня не было времени найти подходящего соперника для этого раунда... Погоди! Ты чувствуешь это? Что-то пробивается сквозь земную толщу, будто сам рок прокладывает себе путь на арену. Вон там! Неужели это? Да! Самые большие насекомые, которые когда-либо ползали под землей!~ [BPT2B101] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #23 ~  Global("T2_B1","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",201)
~ THEN BEGIN 35 // from:
  SAY #29185 /* ~После этого поединка я и не знаю, как правильно называть тебя, воите<SONDAUGHTER> или истребите<SONDAUGHTER>.~ [BPT2B102] */
  IF ~~ THEN DO ~GiveGoldForce(4000)
AddexperienceParty(26032)
SetGlobal("T2_B1","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",201)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #24 ~  Global("T2_B1","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",201)
GlobalGT("LAST_BATTLE","GLOBAL",201)
~ THEN BEGIN 36 // from:
  SAY #29185 /* ~После этого поединка я и не знаю, как правильно называть тебя, воите<SONDAUGHTER> или истребите<SONDAUGHTER>.~ [BPT2B102] */
  IF ~~ THEN DO ~GiveGoldForce(2000)
AddexperienceParty(26032)
SetGlobal("T2_B1","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #25 ~  Global("START_BATTLE","GLOBAL",2)
Global("T2_B2","GLOBAL",1)
~ THEN BEGIN 37 // from:
  SAY #29186 /* ~Для следующего поединка я привел мстителя природы, смертоносного друида с его собственной коллекцией удивительных паукообразных, которые обездвиживают, нейтрализуют, отравляют и уничтожают своих врагов!~ [BPT2B201] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #26 ~  Global("T2_B2","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",202)
~ THEN BEGIN 38 // from:
  SAY #29187 /* ~И опять ты демонстрируешь свое умение истреблять членистоногих. Пожалуй, тебе нужны противники покрепче!~ [BPT2B202] */
  IF ~~ THEN DO ~GiveGoldForce(4500)
AddexperienceParty(32540)
SetGlobal("T2_B2","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",202)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #27 ~  Global("T2_B2","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",202)
GlobalGT("LAST_BATTLE","GLOBAL",202)
~ THEN BEGIN 39 // from:
  SAY #29187 /* ~И опять ты демонстрируешь свое умение истреблять членистоногих. Пожалуй, тебе нужны противники покрепче!~ [BPT2B202] */
  IF ~~ THEN DO ~GiveGoldForce(2250)
AddexperienceParty(32540)
SetGlobal("T2_B2","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #28 ~  Global("START_BATTLE","GLOBAL",2)
Global("T2_B3","GLOBAL",1)
~ THEN BEGIN 40 // from:
  SAY #29188 /* ~Ох, а теперь я чувствую себя совсем подлым. Я заранее впустил твоих соперников на арену, чтобы они могли использовать свои особые таланты. Постарайся не споткнуться, когда будешь пересекать эту зону, которая стала совершенно непредсказуемой!~ [BPT2B301] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #29 ~  Global("T2_B3","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",203)
~ THEN BEGIN 41 // from:
  SAY #29189 /* ~Хм... Не думал, что ты обойдешь все ловушки, которые я приказал им понаставить. От тебя должны были остаться лишь отдельные части тела! Тьфу, забирай свою награду и подавись ей!~ [BPT2B302] */
  IF ~~ THEN DO ~GiveGoldForce(5000)
AddexperienceParty(44386)
SetGlobal("T2_B3","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",203)
TriggerActivation("GREASETRAP",FALSE)
TriggerActivation("ARROWTRAP1",FALSE)
TriggerActivation("ARROWTRAP2",FALSE)
TriggerActivation("ARROWTRAP3",FALSE)
TriggerActivation("ARROWTRAP4",FALSE)
TriggerActivation("ARROWTRAP5",FALSE)
TriggerActivation("ARROWTRAP6",FALSE)
TriggerActivation("STINKYTRAP",FALSE)
TriggerActivation("JERKTRAP",FALSE)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #30 ~  Global("T2_B3","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",203)
GlobalGT("LAST_BATTLE","GLOBAL",203)
~ THEN BEGIN 42 // from:
  SAY #29189 /* ~Хм... Не думал, что ты обойдешь все ловушки, которые я приказал им понаставить. От тебя должны были остаться лишь отдельные части тела! Тьфу, забирай свою награду и подавись ей!~ [BPT2B302] */
  IF ~~ THEN DO ~GiveGoldForce(2500)
AddexperienceParty(44386)
SetGlobal("T2_B3","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
TriggerActivation("GREASETRAP",FALSE)
TriggerActivation("ARROWTRAP1",FALSE)
TriggerActivation("ARROWTRAP2",FALSE)
TriggerActivation("ARROWTRAP3",FALSE)
TriggerActivation("ARROWTRAP4",FALSE)
TriggerActivation("ARROWTRAP5",FALSE)
TriggerActivation("ARROWTRAP6",FALSE)
TriggerActivation("STINKYTRAP",FALSE)
TriggerActivation("JERKTRAP",FALSE)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #31 ~  Global("START_BATTLE","GLOBAL",2)
Global("T2_B4","GLOBAL",1)
~ THEN BEGIN 43 // from:
  SAY #29190 /* ~Некоторые из моих друзей выражали свою озабоченность, что я больше предпочитаю качество, чем количество. Ну а кто сказал, что я не могу это совместить? А вот и мой друг, а теперь уже и твой, несравненный огр-маг со своими пятью бесконечными средствами для поднятия настроения!~ [BPT2B401] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #32 ~  Global("T2_B4","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",204)
~ THEN BEGIN 44 // from:
  SAY #29191 /* ~Едва ли было честно отправлять подкрепление твоему сопернику. Но благодаря тебе у меня появилась замечательная идея. Этому соревнованию нужны новые лица, и теперь у меня есть простой план, где их взять.~ [BPT2B402] */
  IF ~~ THEN DO ~GiveGoldForce(5500)
AddexperienceParty(65079)
SetGlobal("T2_B4","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",204)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #33 ~  Global("T2_B4","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",204)
GlobalGT("LAST_BATTLE","GLOBAL",204)
~ THEN BEGIN 45 // from:
  SAY #29191 /* ~Едва ли было честно отправлять подкрепление твоему сопернику. Но благодаря тебе у меня появилась замечательная идея. Этому соревнованию нужны новые лица, и теперь у меня есть простой план, где их взять.~ [BPT2B402] */
  IF ~~ THEN DO ~GiveGoldForce(2750)
AddexperienceParty(65079)
SetGlobal("T2_B4","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #34 ~  Global("START_BATTLE","GLOBAL",2)
Global("T2_B5","GLOBAL",1)
~ THEN BEGIN 46 // from:
  SAY #29192 /* ~Поиграли и хватит! Я справедливый господин... пока мои потребности удовлетворяются должным образом... но это уже смешно! Мне нужна свежая кровь, так что я набрал новых бойцов из Тэя, королевства магов. Познакомься со своей заменой, <CHARNAME>!~ [BPT2B501] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #35 ~  Global("T2_B5","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",205)
~ THEN BEGIN 47 // from:
  SAY #29193 /* ~Вон. Прочь. Убирайся! УБИРАЙСЯ С МОИХ ГЛАЗ, ПОКА Я НЕ ВЫЖЕГ ЗЕНКИ ИЗ ТВОИХ ГЛАЗНИЦ!~ [BPT2B502] */
  IF ~~ THEN REPLY #29194 /* ~А куда же делись все эти помпезные речи? Надеюсь, Баэлота никто не прерывал.~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("T2_B5","GLOBAL",-1)
SetGlobal("LAST_BATTLE","GLOBAL",205)
SetGlobal("TIER","GLOBAL",3)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #36 ~  Global("T2_B5","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",205)
GlobalGT("LAST_BATTLE","GLOBAL",205)
~ THEN BEGIN 48 // from:
  SAY #29193 /* ~Вон. Прочь. Убирайся! УБИРАЙСЯ С МОИХ ГЛАЗ, ПОКА Я НЕ ВЫЖЕГ ЗЕНКИ ИЗ ТВОИХ ГЛАЗНИЦ!~ [BPT2B502] */
  IF ~~ THEN REPLY #29194 /* ~А куда же делись все эти помпезные речи? Надеюсь, Баэлота никто не прерывал.~ */ DO ~GiveGoldForce(3000)
AddexperienceParty(130896)
SetGlobal("T2_B5","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("TIER","GLOBAL",3)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #37 ~  Global("TIER","GLOBAL",3)
GlobalLT("BPBAELOT_DIALOG","GLOBAL",30)
Global("LAST_BATTLE","GLOBAL",205)
~ THEN BEGIN 49 // from:
  SAY #29195 /* ~Мои извинения, представите<SONDAUGHTER> гуманоидной расы! Я редко теряю самообладание перед публикой. Просто я так... впечатлен твоим выступлением, что мне трудно выразить свои мысли. Хотя мне стоило бы порадоваться, потому что с твоей помощью я создал развлекательное зрелище целого поколения!~ [BPL301] */
  IF ~~ THEN DO ~SetGlobal("BPBAELOT_DIALOG","GLOBAL",30)
~ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #29196 /* ~Это слегка напрягает, когда толпа громче реагирует на тебя, чем мое объявление бойцов, но... в общем, не буду забивать тебе голову превратностями шоу-бизнеса! Я подыщу для тебя нечто более смертоносное.~ [BPL302] */
  IF ~~ THEN REPLY #29197 /* ~Сомневаюсь, что ты сможешь создать мне какие-то серьезные проблемы.~ */ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #29198 /* ~И хотя тебе удалось прекрасно развлечь моих гостей, пришло время покончить с твоей раздражающей выносливостью. О-о, но это не значит, что ты уйдешь отсюда, громко хлопнув дверью! На самом деле, совсем наоборот! Наджим! Готовь надлежащий подарок.~ [BPL303] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #29199 /* ~А, уже? Я ожидал, что это продлится немного дольше. Ну что ж, боль полезна в любое время!~ [BPE303] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("CUTBP04")
~ EXIT
END

IF WEIGHT #38 ~  Global("START_BATTLE","GLOBAL",2)
Global("START_BATTLE","GLOBAL",2)
Global("START_BATTLE","GLOBAL",2)
Global("T3_B1","GLOBAL",1)
~ THEN BEGIN 53 // from:
  SAY #29200 /* ~Скажи, какое ощущение тебе нравится меньше? Когда мерзкие лапы с когтями обхватывают твою шею? Или когда отвратительная разлагающаяся слизь заползает тебе в штаны? Стоп! Не отвечай! Сейчас ты почувствуешь и ТО, и ДРУГОЕ!~ [BPT3B101] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #39 ~  !Global("START_BATTLE","GLOBAL",0)
Global("T3_B1","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",301)
~ THEN BEGIN 54 // from:
  SAY #29202 /* ~Ох, так даже не интересно! Твоя шея осталась невредимой, а штаны быстро высохли! Какая растрата полезной слизи...~ [BPT3B104] */
  IF ~~ THEN DO ~GiveGoldForce(8000)
AddexperienceParty(152712)
SetGlobal("T3_B1","GLOBAL",-1)
SetGlobal("LAST_BATTLE","GLOBAL",301)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF ~~ THEN BEGIN 55 // from:
  SAY #29202 /* ~Ох, так даже не интересно! Твоя шея осталась невредимой, а штаны быстро высохли! Какая растрата полезной слизи...~ [BPT3B104] */
  IF ~~ THEN DO ~GiveGoldForce(8000)
AddexperienceParty(152712)
SetGlobal("T3_B1","GLOBAL",-1)
SetGlobal("LAST_BATTLE","GLOBAL",301)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #40 ~  Global("T3_B1","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",301)
GlobalGT("LAST_BATTLE","GLOBAL",301)
~ THEN BEGIN 56 // from:
  SAY #29202 /* ~Ох, так даже не интересно! Твоя шея осталась невредимой, а штаны быстро высохли! Какая растрата полезной слизи...~ [BPT3B104] */
  IF ~~ THEN DO ~GiveGoldForce(4000)
AddexperienceParty(152712)
SetGlobal("T3_B1","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #41 ~  Global("START_BATTLE","GLOBAL",2)
Global("T3_B2","GLOBAL",1)
~ THEN BEGIN 57 // from:
  SAY #29203 /* ~Хотя изящность и может быть смертельно опасной, кто не любит хорошего простого мордобоя? А что может быть лучше, чем драка со здоровыми громилами? Узрите, как эти зверские чудища превращают своих врагов в окровавленную кучу мусора.~ [BPT3B201] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 58 // from:
  SAY #29204 /* ~Какая-то недостойная демонстрация зачарованного оружия. Хм, похоже, кто-то проговорился. Это случайно не ты был, Наджим?~ [BPT3B202] */
  IF ~~ THEN EXIT
END

IF WEIGHT #42 ~  Global("T3_B2","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",302)
~ THEN BEGIN 59 // from:
  SAY #29204 /* ~Какая-то недостойная демонстрация зачарованного оружия. Хм, похоже, кто-то проговорился. Это случайно не ты был, Наджим?~ [BPT3B202] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
CreateVisualEffect("spdimndr",[591.503])
PlaySound("EFF_M13")
Wait(4)
Activate("BPNAJIM")
ActionOverride("BPNAJIM",StartDialogNoSet(Player1))
~ EXIT
END

IF WEIGHT #51 /* Triggers after states #: 72 71 66 65 64 63 62 61 even though they appear after this state */
~  Global("T3_B2","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",302)
GlobalGT("LAST_BATTLE","GLOBAL",302)
~ THEN BEGIN 60 // from:
  SAY #29204 /* ~Какая-то недостойная демонстрация зачарованного оружия. Хм, похоже, кто-то проговорился. Это случайно не ты был, Наджим?~ [BPT3B202] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
CreateVisualEffect("spdimndr",[591.503])
PlaySound("EFF_M13")
Wait(4)
Activate("BPNAJIM")
ActionOverride("BPNAJIM",StartDialogNoSet(Player1))
~ EXIT
END

IF WEIGHT #43 ~  Global("START_BATTLE","GLOBAL",2)
Global("T3_B3","GLOBAL",1)
~ THEN BEGIN 61 // from:
  SAY #29205 /* ~Из самых отдаленных уголков Великого Ледника я доставил для тебя такой заледенелый подарок, каким тебе еще не доводилось наслаждаться прежде. Содрогнись от ужасной свирепости этих морозных врагов.~ [BPT3B301] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #44 ~  Global("T3_B3","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",303)
~ THEN BEGIN 62 // from:
  SAY #29206 /* ~Проклятье! Мой сюрприз опять оказался предсказуемым! Как тебе это удается?~ [BPT3B302] */
  IF ~~ THEN DO ~GiveGoldForce(12000)
AddexperienceParty(229068)
SetGlobal("T3_B3","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",303)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #45 ~  Global("T3_B3","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",303)
GlobalGT("LAST_BATTLE","GLOBAL",303)
~ THEN BEGIN 63 // from:
  SAY #29206 /* ~Проклятье! Мой сюрприз опять оказался предсказуемым! Как тебе это удается?~ [BPT3B302] */
  IF ~~ THEN DO ~GiveGoldForce(6000)
AddexperienceParty(229068)
SetGlobal("T3_B3","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #46 ~  Global("START_BATTLE","GLOBAL",2)
Global("T3_B4","GLOBAL",1)
~ THEN BEGIN 64 // from:
  SAY #29207 /* ~Я поймал этого верзилу на Стихийном Плане Огня, и подумать только, его это очень разозлило. Мне даже трудно его контролировать. Начинай сражение, пока этот воинственный бугай не вырвался на свободу!~ [BPT3B401] */
  IF ~~ THEN DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF WEIGHT #47 ~  Global("T3_B4","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 65 // from:
  SAY #29208 /* ~Эх, да... кажется, я опять просчитался. Мне надоели эти игры. Убирайся, смертное существо! Ты начинаешь меня бесить.~ [BPT3B402] */
  IF ~~ THEN DO ~GiveGoldForce(14000)
AddexperienceParty(305423)
SetGlobal("T3_B4","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",304)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF WEIGHT #48 ~  Global("T3_B4","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",304)
GlobalGT("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 66 // from:
  SAY #29208 /* ~Эх, да... кажется, я опять просчитался. Мне надоели эти игры. Убирайся, смертное существо! Ты начинаешь меня бесить.~ [BPT3B402] */
  IF ~~ THEN DO ~GiveGoldForce(7000)
AddexperienceParty(305423)
SetGlobal("T3_B4","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutScene("CUTBP03")
~ EXIT
END

IF ~~ THEN BEGIN 67 // from: 72.16
  SAY #29209 /* ~Знай я, что ты станешь для меня такой занозой, я оставил бы тебя там, где нашел. Ты должно быть очень гордишься, что тебе без особых проблем удалось победить всех, кого великий Баэлот выставлял перед тобой! Наверное, ты думаешь, что я в ярости! Ха-ха-ха. Конечно, ведь ты сейчас в полушаге от свободы!~ [BPT3B501] */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #29210 /* ~Ха-ха-ха-ха-ха... нет... тебе не спастись. Не будет больше трюков. Не будет представлений. Не будет неожиданных побед в последнюю минуту. Твоя жизнь закончится здесь. Но, по крайней мере, твое желание будет исполнено: я лично выйду против тебя.~ [BPT3B502] */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #29211 /* ~Твои выходки уже давно стали посмешищем, представите<SONDAUGHTER> низшей расы. Гарак, доставай клинок и выходи со мной на арену. Мы с тобой заставим это ничтожество истекать кровью. Медленно.~ [BPT3B503] */
  IF ~~ THEN EXTERN ~BPELAN~ 21
END

IF ~~ THEN BEGIN 70 // from:
  SAY #29212 /* ~Что за драматический поворот событий! Горч, не мог бы ты повторить еще раз свою великолепную, наполненную негодованием речь на полу арены? Так я и думал. Гарак, Тардек, ко мне! Вместе мы покалечим даже самых упорных противников!~ [BPT3B512] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("T3_B5","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
~ EXIT
END

IF WEIGHT #49 ~  Global("BAELOTH_DOWN","OH9310",1)
~ THEN BEGIN 71 // from:
  SAY #29213 /* ~Нет... Как может кто-то из моих же пленных победить меня? Меня? Баэлота Распорядителя? Всё это какое-то ужасное клише, недостойное быть... моим последним выступ... выступле...~ [BPTZ101] */
  IF ~~ THEN DO ~SetGlobal("BAELOTH_DEFEATED","GLOBAL",1)
~ EXIT
END

IF WEIGHT #50 ~  AreaCheck("OH9360")
~ THEN BEGIN 72 // from:
  SAY #29214 /* ~А, вот и ты. Желаешь пролить свою кровь на полу арены?~ [BPL107] */
  IF ~  GlobalLT("LAST_BATTLE","GLOBAL",1)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T0_B0","GLOBAL",-1)
SetGlobal("T0_B1","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",1)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T0_B2","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",2)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T1_B1","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",101)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T1_B2","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",102)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T1_B3","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",103)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T1_B4","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",104)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T1_B5","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",105)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B1","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",201)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B2","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",202)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B3","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",203)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B4","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",204)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B5","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",205)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T3_B1","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",301)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T3_B2","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",302)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T3_B3","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",303)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T3_B4","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  Global("LAST_BATTLE","GLOBAL",304)
~ THEN REPLY #29215 /* ~Я хочу испытать себя в следующем поединке.~ */ DO ~SetGlobal("T3_B5","GLOBAL",1)
~ GOTO 67
  IF ~~ THEN REPLY #29216 /* ~Мне нужно еще немного времени на подготовку.~ */ EXIT
  IF ~  GlobalGT("TIER","GLOBAL",0)
GlobalGT("LAST_BATTLE","GLOBAL",100)
~ THEN REPLY #29217 /* ~Я хочу сразиться в битве 1-го этапа.~ */ GOTO 73
  IF ~  GlobalGT("TIER","GLOBAL",1)
GlobalGT("LAST_BATTLE","GLOBAL",105)
~ THEN REPLY #29218 /* ~Я хочу сразиться в битве 2-го этапа.~ */ GOTO 74
  IF ~  GlobalGT("TIER","GLOBAL",2)
GlobalGT("LAST_BATTLE","GLOBAL",205)
~ THEN REPLY #29219 /* ~Я хочу сразиться в битве 3-го этапа.~ */ GOTO 75
END

IF ~~ THEN BEGIN 73 // from: 72.18
  SAY #29220 /* ~И в какой битве ты хочешь снова принять участие?~ [BPL108] */
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",100)
~ THEN REPLY #29221 /* ~Битва первая: Запасная команда.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T1_B1","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",101)
~ THEN REPLY #29222 /* ~Битва вторая: Скверные хобгоблины и жалящие стрелы.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T1_B2","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",102)
~ THEN REPLY #29223 /* ~Битва третья: Как поднимать мертвых и оказывать влияние на других.~ */ DO ~SetGlobal("SPRITE_IS_DEADBPLLYRK","GLOBAL",0)
SetCutSceneLite(TRUE)
SetGlobal("T1_B3","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",103)
~ THEN REPLY #29224 /* ~Битва четвертая: Сквозь строй огров.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T1_B4","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",104)
~ THEN REPLY #29225 /* ~Битва пятая: Лихой сброд.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T1_B5","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~~ THEN REPLY #29226 /* ~Впрочем, это неважно.~ */ EXIT
END

IF ~~ THEN BEGIN 74 // from: 72.19
  SAY #29227 /* ~Незаконченное дело, хм? Какой же битвой ты хочешь удивить мою внимательную публику?~ [BPL109] */
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",200)
~ THEN REPLY #29228 /* ~Битва шестая: Нашествие насекомых.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B1","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",201)
~ THEN REPLY #29229 /* ~Битва седьмая: Недружелюбное общество коллекционера пауков.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B2","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",202)
~ THEN REPLY #29230 /* ~Битва восьмая: Гуща воров.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B3","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",203)
~ THEN REPLY #29231 /* ~Битва девятая: Подарок огра-мага.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B4","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",204)
~ THEN REPLY #29232 /* ~Битва десятая: Волшебники в красных одеждах.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T2_B5","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~~ THEN REPLY #29233 /* ~Думаю, сейчас для этого не самое лучшее время.~ */ EXIT
END

IF ~~ THEN BEGIN 75 // from: 72.20
  SAY #29234 /* ~Не удалось с первого раза добиться нужного успеха, да? Ладно, в какой битве ты хочешь поучаствовать?~ [BPL110] */
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",300)
~ THEN REPLY #29235 /* ~Битва одиннадцатая: Заболоченное место.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T3_B1","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",301)
~ THEN REPLY #29236 /* ~Битва двенадцатая: История жестоких избиений.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T3_B2","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",302)
~ THEN REPLY #29237 /* ~Битва тринадцатая: Зрячий лед.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T3_B3","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",303)
~ THEN REPLY #29238 /* ~Битва четырнадцатая: Возгорание.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("T3_B4","GLOBAL",1)
SetGlobal("START_BATTLE","GLOBAL",1)
LockScroll()
~ EXIT
  IF ~~ THEN REPLY #29239 /* ~На самом деле, я пока что не хочу сражаться.~ */ EXIT
END
