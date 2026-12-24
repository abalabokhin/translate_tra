// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGARACH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGARACH~

IF ~  Global("BD_Refugees","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #58264 /* ~Нужно место, где переночевать? Сделайте шаг вперёд! Просторные комнаты. Мои двери открыты для всех!~ */
  IF ~~ THEN REPLY #58265 /* ~Ты открыл свой дом для беженцев? Поступок, достойный восхищения.~ */ GOTO 2
  IF ~~ THEN REPLY #58266 /* ~Приглашать незнакомцев в свой дом опасно. Тебе лучше быть поосторожнее.~ */ GOTO 2
  IF ~~ THEN REPLY #58267 /* ~Я бы не стал пускать кишащих вшами беженцев спать в своих комнатах.~ */ GOTO 2
  IF ~~ THEN REPLY #58268 /* ~Я сплю во Дворце Герцогов и не нуждаюсь в твоём гостеприимстве.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #58269 /* ~Тогда я был бы благодарен, если бы вы освободили дорогу тем, кому это нужно, <PRO_SIRMAAM>. Заходите, уставшие, бедные и стеснённые, заходите и устраивайтесь поудобнее!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 0.2
  SAY #58270 /* ~У нас есть моральный долг быть щедрыми и открытыми к этим бедным людям, которые потеряли всё от буйства Сияющей Леди.~ */
  IF ~~ THEN EXTERN ~BDPERREN~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #58272 /* ~Заткнись ты, неблагодарный!.. Ах, я имею в виду, что не все беженцы так благодарны, как следовало бы. Тем не менее. Я продолжаю свою миссию милосердия.~ */
  IF ~~ THEN REPLY #58273 /* ~Следует ли понимать, что ты получаешь прибыль от беженцев, которые останавливаются у тебя?~ */ EXTERN ~BDPERREN~ 2
  IF ~~ THEN REPLY #58274 /* ~Получаешь прибыль с высокомотивированных потребителей? С этим не поспоришь.~ */ EXTERN ~BDPERREN~ 2
  IF ~~ THEN REPLY #58275 /* ~Нищие всегда неблагодарны. С паршивой овцы хоть шерсти клок.~ */ EXTERN ~BDPERREN~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #58276 /* ~Прибыль, как же. Он забирает всё, что у нас осталось. Одежду, украшения, безделушки, которые мы несли за сотни миль... не важно что. Выжимает нас до капли. А тех, у кого ничего нет, он не пускает.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #58277 /* ~Ну, как я могу предложить ночлег без какого-либо дохода, а? Кормить вас не дёшево! А счета за стирку... просто возмутительны! Мне нечего стыдиться.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #58278 /* ~Ты не прав. Эти люди в отчаянии. А ты этим пользуешься.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #58278 /* ~Ты не прав. Эти люди в отчаянии. А ты этим пользуешься.~ */ GOTO 6
  IF ~  Class(Player1,CLERIC_ALL)
OR(3)
Alignment(Player1,LAWFUL_GOOD)
Alignment(Player1,CHAOTIC_GOOD)
Alignment(Player1,NEUTRAL_GOOD)
~ THEN REPLY #58279 /* ~Добрые боги учат нас, что щедрость и самоотверженность будут вознаграждены. Загляни в свое сердце. Ты можешь честно сказать, что действуешь справедливо? ~ */ GOTO 8
  IF ~~ THEN REPLY #58280 /* ~По-моему это разумно. Должен же ты как-то оплачивать счета.~ */ GOTO 7
  IF ~~ THEN REPLY #58281 /* ~Я потратил достаточно времени на эту ерунду. Мне пора.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #58282 /* ~ОНИ пользуются мной! Я слишком мягок, чтобы их отвергнуть. Или вы думаете, что я должен открыть свой дом бесплатно?~ */
  IF ~~ THEN REPLY #58283 /* ~Отвергнуть нуждающегося - это презренно. Но если ты должен брать плату за жильё, будь честным в размере оплаты за проживание. Проси не больше, чем действительно требуется.~ */ GOTO 8
  IF ~  Class(Player1,CLERIC_ALL)
OR(3)
Alignment(Player1,LAWFUL_GOOD)
Alignment(Player1,CHAOTIC_GOOD)
Alignment(Player1,NEUTRAL_GOOD)
~ THEN REPLY #58284 /* ~Открой свой дом с горячим сердцем и духом доброты, и ты будешь вознаграждён. Боги улыбаются тем, кто поступает правильно.~ */ GOTO 8
  IF ~~ THEN REPLY #58285 /* ~Я так не думаю, но дурак и его деньги расстаются быстро. На этом я удаляюсь.~ */ GOTO 10
  IF ~~ THEN REPLY #58286 /* ~По правде говоря, меня это не волнует. Я ухожу.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 5.3
  SAY #58287 /* ~Именно так! Во всяком случае, я ожидал похвалу своим действиям. Я мог бы закрыть свой дом и никого не пускать. Вместо этого я даю этим нищим место для жизни. Или я должен был открыть свой дом бесплатно?~ */
  IF ~~ THEN REPLY #58288 /* ~Отказывать нуждающимся в помощи — мерзкий поступок. Но если ты должен брать плату за жильё, будь честен в стоимости. Проси не больше, чем действительно требуется.~ */ GOTO 8
  IF ~  Class(Player1,CLERIC_ALL)
OR(3)
Alignment(Player1,LAWFUL_GOOD)
Alignment(Player1,CHAOTIC_GOOD)
Alignment(Player1,NEUTRAL_GOOD)
~ THEN REPLY #58289 /* ~Открой свой дом с горячим сердцем и духом доброты, и ты будешь вознаграждён. Боги улыбаются тем, кто поступает правильно.~ */ GOTO 8
  IF ~~ THEN REPLY #58290 /* ~Кое-кто будет утверждать именно это, но я не из их числа. Прощай.~ */ GOTO 10
  IF ~~ THEN REPLY #58291 /* ~Должен ли я решать твои мелкие проблемы? Нет. Я ухожу.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 5.0 5.2 6.0 6.1 7.0 7.1
  SAY #58293 /* ~Когда ты так говоришь... ба! Возможно, я смогу брать меньше. Чуть-чуть поменьше. Мне же нужно их как-то прокормить.~ */
  IF ~~ THEN EXTERN ~BDPERREN~ 3
END

IF ~~ THEN BEGIN 9 // from:
  SAY #58295 /* ~Если ты действительно хочешь, чтобы я мог прокормить эту толпу, сходи в таверну «Эльфийская песня» и уговори леди Алит прислать какую-нибудь еду. Но не жди, что я заплачу за это. Ни единой монеты. Уф. Иди же.~ */
  IF ~~ THEN DO ~AddJournalEntry(61664,QUEST)
SetGlobal("BD_Refugees","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.4 6.2 6.3 7.2 7.3
  SAY #58296 /* ~До свидания, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_Refugees","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #58334 /* ~Эти беженцы и их беспрерывное нытье... действует мне на нервы.~ */
  IF ~  PartyHasItem("BDSUPPLY")
~ THEN REPLY #58335 /* ~Я принёс нужную тебе провизию.~ */ DO ~TakePartyItem("BDSUPPLY")
~ GOTO 12
  IF ~  Global("BD_FRAMED_GARACHEN","GLOBAL",1)
~ THEN REPLY #58336 /* ~Ты разоблачён, Гарачен. Я знаю, что случилось с беженцами, которые «ушли».~ */ GOTO 13
  IF ~~ THEN REPLY #59699 /* ~Продержись ещё немного, друг.~ */ GOTO 16
  IF ~~ THEN REPLY #58337 /* ~А ты действуешь на нервы мне. Я пошёл.~ */ GOTO 16
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #58338 /* ~В самом деле? Я думал, что вы не вернётесь. Эта провизия очень поможет. Я должен признать, что действовал не так честно, как мог бы. Спасибо, что показали мне другой путь.~ */
  IF ~~ THEN EXTERN ~BDPERREN~ 5
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #58340 /* ~Что? О чём ты говоришь?~ */
  IF ~~ THEN DO ~ClearActions(Player1)
ClearActions(Player2)
ClearActions(Player3)
ClearActions(Player4)
ClearActions(Player5)
ClearActions(Player6)
SetCutSceneLite(TRUE)
CreateCreature("BDFRITZ",[15.834],E)
ActionOverride("BDFRITZ",ChangeAIScript("BDFF0010",OVERRIDE))
CreateCreature("BDFISTCC",[15.867],E)
ActionOverride("BDFISTCC",ChangeAIScript("BDFF0010",OVERRIDE))
ActionOverride("BDGARACH",DialogueInterrupt(FALSE))
ActionOverride("BDFRITZ",DialogueInterrupt(FALSE))
ActionOverride("BDFISTCC",DialogueInterrupt(FALSE))
ActionOverride("BDFRITZ",MoveToObject("BDPERREN"))
ActionOverride("BDFISTCC",MoveToObjectFollow("BDFRITZ"))
ActionOverride("BDFRITZ",StartDialogNoSet([PC]))
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #58342 /* ~Рабство?... Нет! Я никогда никого не продавал! Это ошибка - поверьте мне!~ */
  IF ~~ THEN EXTERN ~BDPERREN~ 6
END

IF ~~ THEN BEGIN 15 // from:
  SAY #58344 /* ~Нет!~ */
  IF ~~ THEN DO ~AddJournalEntry(61667,QUEST_DONE)
SetGlobal("BD_Refugees","GLOBAL",3)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 11.2 11.3
  SAY #58345 /* ~До свидания, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_Refugees","GLOBAL",2)
~ THEN BEGIN 17 // from:
  SAY #58347 /* ~Теперь всё идёт гладко, спасибо.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD0104")
~ THEN BEGIN 18 // from:
  SAY #58348 /* ~Я невиновен, я говорю вам! НЕВИНОВЕН!~ */
  IF ~~ THEN EXIT
END
