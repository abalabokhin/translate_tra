// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPNAJIM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPNAJIM~

IF ~  GlobalLT("BPNAJIM_DIALOG","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #29787 /* ~Возьми эти монеты, как велел мой господин. Поговори с собравшимися здесь торговцами, чтобы купить снаряжение. Когда подготовишься, сообщи Владыке Баэлоту. И не пытайся сбежать, иначе он прикажет мне забрать твою жизнь.~ [BPA105] */
  IF ~~ THEN REPLY #29788 /* ~Где это я? Что происходит? Я требую объяснений!~ */ DO ~GiveGoldForce(2500)
SetGlobal("BPNAJIM_DIALOG","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #29789 /* ~Ладно, я сделаю, как ты говоришь.~ */ DO ~GiveGoldForce(2500)
SetGlobal("BPNAJIM_DIALOG","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #29790 /* ~Только попробуй, и тогда сам лишишься жизни.~ */ DO ~GiveGoldForce(2500)
SetGlobal("BPNAJIM_DIALOG","GLOBAL",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #29791 /* ~Баэлот призвал тебя в эту островную крепость. Сейчас мы находимся в комплексе, известном как Темные Копи, вырытом дуэргарами-рабами. Ты будешь сражаться в бойцовых ямах для развлечения гостей Баэлота. Я ответил на твои вопросы, а теперь готовься к бою!~ [BPA106] */
  IF ~~ THEN REPLY #29792 /* ~Похоже, у меня нет выбора, я сделаю, как ты говоришь.~ */ GOTO 4
  IF ~~ THEN REPLY #29793 /* ~Постой! Баэлот сказал, что ты его раб. Вместе мы сможем восстать против него!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #29794 /* ~Моя кровь бурлит магической силой. Погасить твою жизнь не сложнее, чем задуть пламя свечи. А теперь делай, как говорят, и готовься к битве.~ [BPA107] */
  IF ~~ THEN REPLY #29795 /* ~Если ты настолько силен, почему ты служишь Баэлоту?~ */ GOTO 3
  IF ~~ THEN REPLY #29796 /* ~У меня есть идея получше. Давай объединим силы и одолеем Баэлота.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0 2.1
  SAY #29797 /* ~Я связан вечным заклятием обета. Иначе, я бы уже давно уничтожил Баэлота.~ [BPA108] */
  IF ~~ THEN EXTERN ~BPBAELOT~ 4
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.0
  SAY #29798 /* ~Готовься к битве, смертное существо. Когда наберешься смелости встретить свою судьбу, поговори с Баэлотом.~ [BPA110] */
  IF ~~ THEN REPLY #29799 /* ~Не нравится мне это, но в твоих словах я чувствую последствия вечного заклятия обета. Придет день...~ */ DO ~SetGlobal("BPNAJIM_DIALOG","GLOBAL",1)
SetGlobal("LAST_BATTLE","GLOBAL",0)
ClearAllActions()
StartCutSceneMode()
ActionOverride("BPBAELOT",MoveToPointNoInterrupt([1147.417]))
CreateVisualEffectObject("spdimndr","BPNAJIM")
PlaySound("EFF_M13")
Wait(4)
Deactivate("BPNAJIM")
EndCutSceneMode()
Wait(3)
ActionOverride("BPBAELOT",Face(S))
ActionOverride("BPNAJIM",Face(S))
SetGlobal("BP_AUTOSAVE","GLOBAL",1)
UnlockScroll()
~ EXIT
END

IF ~  Global("TIER","GLOBAL",2)
GlobalLT("BPNAJIM_DIALOG","GLOBAL",20)
~ THEN BEGIN 5 // from:
  SAY #29800 /* ~Я впечатлен, смертное существо. Твои подвиги на арене уже стали... частой темой разговоров. Возможно, ты установишь новый рекорд выживания среди гладиаторов.~ [BPL205] */
  IF ~~ THEN REPLY #29801 /* ~Неужели ты ничего не можешь сделать, что помочь мне сбежать?~ */ DO ~SetGlobal("BPNAJIM_DIALOG","GLOBAL",20)
~ GOTO 6
  IF ~~ THEN REPLY #29802 /* ~Я одолею любые преграды на своем пути. Я заберусь на гору из убитых врагов, чтобы сбежать из этой темницы!~ */ DO ~SetGlobal("BPNAJIM_DIALOG","GLOBAL",20)
~ GOTO 7
  IF ~~ THEN REPLY #29803 /* ~Может и установлю, Наджим.~ */ DO ~SetGlobal("BPNAJIM_DIALOG","GLOBAL",20)
~ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #29804 /* ~Нет. Баэлот поручил дать тебе эту награду за твое выдающееся выступление. Забирай и готовься к следующей битве.~ [BPL206] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
GiveGoldForce(20000)
AddexperienceParty(21693)
CreateVisualEffectObject("spdimndr","BPNAJIM")
PlaySound("EFF_M13")
Wait(4)
Deactivate("BPNAJIM")
EndCutSceneMode()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #29805 /* ~Ты переоцениваешь свои способности, представите<SONDAUGHTER> низшей расы. Баэлот поручил дать тебе эту награду за твое выдающееся выступление. Забирай ее и готовься к следующей битве.~ [BPL207] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
GiveGoldForce(20000)
AddexperienceParty(21693)
CreateVisualEffectObject("spdimndr","BPNAJIM")
PlaySound("EFF_M13")
Wait(4)
Deactivate("BPNAJIM")
EndCutSceneMode()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.2
  SAY #29806 /* ~Баэлот поручил дать тебе эту награду за твое выдающееся выступление. Забирай и готовься к следующей битве.~ [BPL208] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
GiveGoldForce(20000)
AddexperienceParty(21693)
CreateVisualEffectObject("spdimndr","BPNAJIM")
PlaySound("EFF_M13")
Wait(4)
Deactivate("BPNAJIM")
EndCutSceneMode()
~ EXIT
END

IF ~  Global("BRENDAK_REVEAL","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #29807 /* ~Господин, в Комнате Боли кое-что требует вашего внимания.~ [BPE302] */
  IF ~~ THEN EXTERN ~BPBAELOT~ 52
END

IF ~  Global("TIER","GLOBAL",3)
GlobalLT("BPNAJIM_DIALOG","GLOBAL",30)
~ THEN BEGIN 10 // from:
  SAY #29808 /* ~Никогда не видел, чтобы кто-либо из смертных так взбудоражил Баэлота. Должен признаться, я получил некоторое удовольствие, видя тревогу в его глазах. Прими этот подарок. Я добавил кое-что сверх нормы. Возможно, у тебя будет больше шансов, чем планирует Баэлот.~ [BPL304] */
  IF ~~ THEN REPLY #29809 /* ~Что Баэлот планирует для меня? Что произойдет, если я одержу победу в его испытаниях?~ */ DO ~SetGlobal("BPNAJIM_DIALOG","GLOBAL",30)
GiveGoldForce(40000)
AddexperienceParty(130896)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #29810 /* ~Я не знаю его планов, но уверяю, это не будет приятным. Однако, Баэлот не так всемогущ, как кажется. Тебе, <CHARNAME>, уже удалось подорвать его внешнее спокойствие.~ [BPL305] */
  IF ~~ THEN REPLY #29811 /* ~Это уже хоть какое-то начало.~ */ DO ~ClearAllActions()
StartCutSceneMode()
CreateVisualEffectObject("spdimndr","BPNAJIM")
PlaySound("EFF_M13")
Wait(4)
Deactivate("BPNAJIM")
EndCutSceneMode()
~ EXIT
  IF ~~ THEN REPLY #29812 /* ~Думаю, беспокойство и выживание — далеко не одно и то же.~ */ DO ~ClearAllActions()
StartCutSceneMode()
CreateVisualEffectObject("spdimndr","BPNAJIM")
PlaySound("EFF_M13")
Wait(4)
Deactivate("BPNAJIM")
EndCutSceneMode()
~ EXIT
  IF ~~ THEN REPLY #29813 /* ~Это мне только на руку.~ */ DO ~ClearAllActions()
StartCutSceneMode()
CreateVisualEffectObject("spdimndr","BPNAJIM")
PlaySound("EFF_M13")
Wait(4)
Deactivate("BPNAJIM")
EndCutSceneMode()
~ EXIT
END

IF ~  Global("T3_B1","GLOBAL",2)
GlobalLT("LAST_BATTLE","GLOBAL",301)
~ THEN BEGIN 12 // from:
  SAY #29814 /* ~Боюсь, что «камень раздавит ящерицу», господин.~ [BPT3B103] */
  IF ~~ THEN EXTERN ~BPBAELOT~ 55
END

IF ~  Global("BATTLE_COMPLETE","GLOBAL",2)
Global("T3_B2","GLOBAL",2)
~ THEN BEGIN 13 // from:
  SAY #29815 /* ~Нет, мой господин. Я беспрекословно выполняю все ваши приказы. Если кто-то и проговорился, это точно не я.~ [BPT3B203] */
  IF ~~ THEN DO ~GiveGoldForce(10000)
AddexperienceParty(183254)
SetGlobal("T3_B2","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetGlobal("LAST_BATTLE","GLOBAL",302)
SetCutSceneLite(TRUE)
StartCutSceneEx("CUTBP03",FALSE)
Wait(2)
Deactivate("BPNAJIM")
~ EXIT
  IF ~  Global("T3_B2","GLOBAL",2)
OR(2)
Global("LAST_BATTLE","GLOBAL",302)
GlobalGT("LAST_BATTLE","GLOBAL",302)
~ THEN DO ~GiveGoldForce(5000)
AddexperienceParty(183254)
SetGlobal("T3_B2","GLOBAL",-1)
SetGlobal("START_BATTLE","GLOBAL",0)
SetCutSceneLite(TRUE)
StartCutSceneEx("CUTBP03",FALSE)
Wait(2)
Deactivate("BPNAJIM")
~ EXIT
END

IF ~  Global("BAELOTH_DEFEATED","GLOBAL",1)
GlobalLT("BPNAJIM_DIALOG","GLOBAL",40)
~ THEN BEGIN 14 // from:
  SAY #29816 /* ~Свобода! Со смертью этого презренного дроу, тайные оковы спали с моей души. А теперь, что касается тебя, смертное существо...~ [BPTZ102] */
  IF ~~ THEN REPLY #29817 /* ~Мы же все здесь друзья, верно?~ */ DO ~SetGlobal("BPNAJIM_DIALOG","GLOBAL",40)
ChangeEnemyAlly(Myself,NEUTRAL)
~ GOTO 15
  IF ~~ THEN REPLY #29818 /* ~Помни, ты свободен благодаря мне.~ */ DO ~SetGlobal("BPNAJIM_DIALOG","GLOBAL",40)
ChangeEnemyAlly(Myself,NEUTRAL)
~ GOTO 15
  IF ~~ THEN REPLY #29819 /* ~Даже не думай об этом.~ */ DO ~SetGlobal("BPNAJIM_DIALOG","GLOBAL",40)
ChangeEnemyAlly(Myself,NEUTRAL)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1 14.2
  SAY #29820 /* ~Не бойся, <CHARNAME>. Чтобы продемонстрировать свою благодарность, я открою портал, который перенесет тебя на поверхность. Не тяни долго. Дуэргары не потерпят твоего присутствия в своих владениях. Когда надумаешь уходить, поговори со мной снова.~ [BPTZ103] */
  IF ~~ THEN EXIT
END

IF ~  Global("BAELOTH_DEFEATED","GLOBAL",1)
GlobalLT("BPNAJIM_DIALOG","GLOBAL",50)
~ THEN BEGIN 16 // from:
  SAY #29821 /* ~Собираешься покинуть Темные Копи?~ [BPTZ104] */
  IF ~~ THEN REPLY #29822 /* ~Наджим, у меня всё готово к отправлению.~ */ DO ~SetGlobal("BLACK_PITS_VICTORY","GLOBAL",1)
SaveGame(0)
TextScreen("BPENDA")
GoToStartScreen()
~ EXIT
  IF ~~ THEN REPLY #29823 /* ~А не должно ли быть у меня трех желаний или что-то вроде того?~ */ GOTO 17
  IF ~~ THEN REPLY #29824 /* ~Пока еще нет, Наджим.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #29825 /* ~Не испытывай мое терпение, смертное существо.~ [BPTZ105] */
  IF ~~ THEN REPLY #29822 /* ~Наджим, у меня всё готово к отправлению.~ */ DO ~SetGlobal("BLACK_PITS_VICTORY","GLOBAL",1)
SaveGame(0)
TextScreen("BPENDA")
GoToStartScreen()
~ EXIT
  IF ~~ THEN REPLY #29826 /* ~Я вернусь к тебе чуть позже.~ */ EXIT
END

IF ~  Global("BPNAJIM_DIALOG","GLOBAL",50)
~ THEN BEGIN 18 // from:
  SAY #29827 /* ~Прекрасно. Раз ты собираешься остаться здесь, среди дуэргаров, предоставлю тебя твоей судьбе. И хотя я ценю твою жертву, я не стану стоять в стороне и дальше наблюдать за этим кровавым зрелищем.~ [BPTZ119] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
CreateVisualEffectObject("spdimndr","BPNAJIM")
PlaySound("EFF_M13")
Wait(4)
Deactivate("BPNAJIM")
EndCutSceneMode()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #29828 /* ~Я думал, тебе подобные будут стремиться уйти отсюда. Ну же, давай покинем это место!~ [BPTZ120] */
  IF ~~ THEN REPLY #29829 /* ~Да, я хочу уйти.~ */ DO ~SetGlobal("BLACK_PITS_VICTORY","GLOBAL",1)
SaveGame(0)
TextScreen("BPENDA")
GoToStartScreen()
~ EXIT
  IF ~~ THEN REPLY #29830 /* ~Дуэргары задолжали мне вознаграждение, и я заберу его!~ */ EXIT
END

IF ~  True()
~ THEN BEGIN 20 // from:
  SAY #29937 /* ~Тебе нужен отдых?~ */
  IF ~~ THEN REPLY #20673 /* ~Да.~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
  IF ~~ THEN REPLY #20674 /* ~Нет.~ */ EXIT
END
