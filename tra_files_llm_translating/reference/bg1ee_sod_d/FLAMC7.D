// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMC7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMC7~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #2235 /* ~Эй, ты! Остановись и бросай оружие!~ */
  IF ~~ THEN REPLY #2258 /* ~Я сдаюсь!~ */ GOTO 4
  IF ~~ THEN REPLY #2259 /* ~Ни за что!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.0
  SAY #2236 /* ~Сдавайся! Ты разыскиваешься за убийство руководителей Железного Трона.~ */
  IF ~~ THEN REPLY #2260 /* ~Я сдаюсь, только не бейте меня.~ */ GOTO 4
  IF ~~ THEN REPLY #2261 /* ~Ничего не выйдет, болван.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2237 /* ~Что ты здесь делаешь?!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2238 /* ~Тебе не победить. Сдавайся, и тебе будет гарантирован справедливый суд.~ */
  IF ~~ THEN REPLY #2248 /* ~Раньше ад замерзнет, чем я сдамся такому, как ты.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #2249 /* ~Ладно, я сдаюсь.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.0 1.0 3.1
  SAY #2239 /* ~Обыскать! И отвести к главнокомандующему Анджело Досану.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 8 13 even though they appear after this state */
~  Global("SmugglerMove","GLOBAL",2)
~ THEN BEGIN 5 // from:
  SAY #2240 /* ~Плата за вход в город — шесть золотых с каждой группы путников. Пожалуйста, изложи... Постой-ка, это же тебя разыскивают за убийство. СТРАЖА! Сюда, тут преступн<PRO_MANWOMAN> с плакатов о розыске!~ */
  IF ~~ THEN DO ~SetGlobal("SmugglerMove","GLOBAL",3)
ClearAllActions()
StartCutSceneMode()
StartCutScene("smugcut3")
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 8 13 even though they appear after this state */
~  Global("SmugglerMove","GLOBAL",3)
~ THEN BEGIN 6 // from:
  SAY #2241 /* ~Сдавайся и сложи оружие.~ */
  IF ~~ THEN REPLY #2250 /* ~Проклятье, меня поймали. Отведи меня лучше к герцогу Эльтану, наверняка мы уладим это недоразумение.~ */ GOTO 7
  IF ~~ THEN REPLY #2251 /* ~Ни за что!~ */ DO ~Shout(99)
Enemy()
~ UNSOLVED_JOURNAL #26845 /* ~Наперекор закону
Мне пришлось сделать свой выбор и сражаться с Пламенным Кулаком, хотя кажется, они всего лишь выполняли приказ этого Анджело Досана. Не важно. Убив даже одного из них при побеге, я уже стану убийцей стражи. А если они лишь делали свою работу, еще и разгневаю судьбу. Лучше было бы связать их как-нибудь и сбежать.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #2242 /* ~Герцог Эльтан? Герцог уже неделю лежит при смерти. Сейчас командует Анджело Досан.~ */
  IF ~~ THEN REPLY #2252 /* ~Хм, раз так... тогда я не собираюсь сдаваться.~ */ DO ~Shout(99)
Enemy()
~ UNSOLVED_JOURNAL #26845 /* ~Наперекор закону
Мне пришлось сделать свой выбор и сражаться с Пламенным Кулаком, хотя кажется, они всего лишь выполняли приказ этого Анджело Досана. Не важно. Убив даже одного из них при побеге, я уже стану убийцей стражи. А если они лишь делали свою работу, еще и разгневаю судьбу. Лучше было бы связать их как-нибудь и сбежать.~ */ EXIT
  IF ~~ THEN REPLY #2253 /* ~Что ж, веди меня к нему.~ */ DO ~SetGlobal("Captured","GLOBAL",1)
ActionOverride("smuggler",MoveBetweenAreas("ar0607",[1401.809],SW))
ClearAllActions()
StartCutSceneMode()
StartCutScene("Capcut01")
~ UNSOLVED_JOURNAL #26844 /* ~Наперекор закону
Мне пришлось сдаться Пламенному Кулаку и предстать перед судом Анджело Досана. Сомневаюсь, что этот Анджело будет ко мне справедлив, но у меня не было выбора. Вступи я в бой с Пламенным Кулаком, обо мне стали бы говорить как об убийце стражи. Ведь они лишь следуют приказам своего нового командира и не повинны ни в чём, хоть и нападают на меня. Если в будущем мне придется столкнуться с подобным выбором, лучше будет связать их как-нибудь и сбежать, не причиняя им вреда. Независимо от их намерений, судьба вряд ли будет благосклонна ко мне после убийства невинных.~ */ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 13 even though they appear after this state */
~  Global("Captured","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #2243 /* ~Главнокомандующий Досан, вот преступн<PRO_MANWOMAN>, что разыскивается за убийство руководителей Железного Трона.~ */
  IF ~~ THEN EXTERN ~ANGELO~ 0
END

IF ~~ THEN BEGIN 9 // from:
  SAY #2244 /* ~На церемонию инаугурации вход только по приглашениям. У тебя есть приглашение?~ */
  IF ~~ THEN REPLY #2254 /* ~Да, держи.~ */ GOTO 10
  IF ~~ THEN REPLY #2255 /* ~Эх, у меня нету. Так что извиняюсь.~ */ GOTO 15
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #2245 /* ~Хорошо, можешь войти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #2246 /* ~Ты не можешь войти в... постой-ка, тебя же разыскивают за убийство. Сдавайся сейчас же!~ */
  IF ~~ THEN REPLY #2256 /* ~Твоя взяла, я сдаюсь.~ */ EXIT
  IF ~~ THEN REPLY #2257 /* ~Ты уж извини, но у меня есть дела поинтереснее, чем сидеть в тюрьме.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #2247 /* ~Это же убийца! Это <PRO_HESHE> разыскивается за убийство руководителей Железного Трона! Схватить <PRO_HISHER>!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 13 // from:
  SAY #6939 /* ~Нам приказано выследить наемников, которые совершили убийства в Кендлкипе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #9018 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 9.1
  SAY #16994 /* ~Если у тебя нет приглашения, ты напрасно отнимаешь наше время. Пожалуйста, отойди.~ */
  IF ~~ THEN EXIT
END
