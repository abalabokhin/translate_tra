// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DELTAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DELTAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("HelpEltan","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #1431 /* ~Я рад твоему визиту. Знаю, это необычная встреча, но так необходимо в данных обстоятельствах. Для начала я хотел бы узнать, какое отношение ты имеешь к торговой организации Железный Трон?~ */
  IF ~~ THEN REPLY #1443 /* ~Железный Трон? Кто они?~ */ GOTO 2
  IF ~~ THEN REPLY #1444 /* ~Мне удалось выяснить, что они замешаны в каком-то заговоре, который угрожает стабильности вашего города.~ */ GOTO 4
  IF ~~ THEN REPLY #1445 /* ~Я не буду отвечать на этот вопрос.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #1432 /* ~Пожалуй, мне следует повторить. Я приказываю рассказать, какое отношение ты имеешь к Железному Трону.~ */
  IF ~~ THEN REPLY #1446 /* ~Можешь приказывать всё, что тебе вздумается, старый пердун.~ */ GOTO 3
  IF ~~ THEN REPLY #1447 /* ~Ладно, мне удалось выяснить, что они замешаны в каком-то заговоре, с целью ухудшить текущее положение дел на Побережье Меча.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #1433 /* ~Не оскорбляй мой слух своей ложью. Какое отношение ты имеешь к Железному Трону?~ */
  IF ~~ THEN REPLY #1448 /* ~Я не лгу, старик.~ */ GOTO 3
  IF ~~ THEN REPLY #1449 /* ~Прошу прощения за это, я просто уже не знаю, кому могу доверять. Исходя из того, что мне удалось выяснить о Железном Троне, похоже, они замешаны в каком-то заговоре, с целью ухудшить текущее положение дел на Побережье Меча.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0 5.0
  SAY #1434 /* ~Не вынуждай меня делать то, о чём я пожалею. Ты уже знаешь слишком много, чтобы просто отпустить тебя. Ты УМРЕШЬ, если не скажешь мне то, что я хочу знать. У тебя нет выбора.~ */
  IF ~  Global("bd_scar_interject","GLOBAL",0)
~ THEN REPLY #2274 /* ~Засунь это себе в зад, старик.~ */ DO ~DialogueInterrupt(FALSE)
ActionOverride(Player1,MakeUnselectable(999))
ActionOverride(Player2,MakeUnselectable(999))
ActionOverride(Player3,MakeUnselectable(999))
ActionOverride(Player4,MakeUnselectable(999))
ActionOverride(Player5,MakeUnselectable(999))
ActionOverride(Player6,MakeUnselectable(999))
MoveToObject(Player1)
SetSequence(SEQ_ATTACK_SLASH)
SmallWait(6)
ApplyDamagePercent(Player1,100,PIERCING)
SmallWait(6)
Kill(Player1)
~ EXIT
  IF ~  Global("bd_scar_interject","GLOBAL",0)
Global("HelpEltan","GLOBAL",0)
~ THEN REPLY #2296 /* ~Прошу меня извинить, в последнее время я под постоянным давлением, что сказывается на принятых мной решениях.~ */ GOTO 4
  IF ~  Global("bd_scar_interject","GLOBAL",1)
See("Scar")
~ THEN EXTERN ~SCAR~ 40
  IF ~  Global("HelpEltan","GLOBAL",1)
~ THEN REPLY #2296 /* ~Прошу меня извинить, в последнее время я под постоянным давлением, что сказывается на принятых мной решениях.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.1 2.1 3.1
  SAY #1435 /* ~Судя по тому, что мне рассказывали, тебе довелось здорово насолить Железному Трону. Я с интересом наблюдаю за вашей враждой. Их недавние действия привлекли мое внимание, и мне не совсем понятны намерения Железного Трона. Я думаю, было бы слишком просто обвинить Зентарим в недавних нападениях на караваны и нехватку железа. Несмотря на то, что все доказательства действительно указывают на них, им от этого пользы немного, а вот выгода Железного Трона очевидна. У меня сейчас множество забот, особенно в связи с ростом напряжения между нашим городом и народом Амна. К сожалению, мои руки связаны, я не могу ничего предпринять против Железного Трона до тех пор, пока у меня не будет неоспоримых доказательств их преступлений. Поэтому-то ты здесь. Мне требуется кто-нибудь, кто будет шпионить за Железным Троном, кто сможет проникнуть в их штаб-квартиру и найти там доказательства участия Железного Трона в нападениях на караваны. Если сделаешь это для меня, тебе хорошо заплатят — 2000 золотых. Что скажешь?~ */
  IF ~~ THEN REPLY #1450 /* ~Я не поддамся на такую уловку, извини.~ */ DO ~SetGlobal("bd_scar_interject","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #1451 /* ~2000 золотых?! Считай, что ты нанял меня!~ */ GOTO 6
  IF ~~ THEN REPLY #31080 /* ~Почту за честь.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0 7.1
  SAY #1436 /* ~Мне жаль это слышать.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 4.1 4.2
  SAY #1437 /* ~Мудрое решение. Я поручаю тебе трудное задание, но уверен, что тебе по силам его выполнить. Когда посчитаешь, что уже удалось собрать достаточно информации, которую можно использовать против Железного Трона, возвращайся и доложи мне.~ */
  IF ~  ReputationGT(Player1,5)
~ THEN REPLY #1454 /* ~Я вернусь как можно скорее.~ */ DO ~SetGlobal("HelpEltan","GLOBAL",1)
EraseJournalEntry(31454)
EraseJournalEntry(31455)
AddJournalEntry(31456,QUEST)
ActionOverride("SCAR",EscapeArea())
~ UNSOLVED_JOURNAL #26958 /* ~Расследование деятельности Железного Трона
Я согласился выполнить задание для герцога Эльтана. Теперь мне нужно проникнуть в штаб-квартиру Железного Трона во Вратах Балдура.~ */ EXIT
  IF ~  ReputationLT(Player1,6)
~ THEN REPLY #11815 /* ~Я скоро вернусь, но не мог бы ты отозвать своих солдат? Они доставляют мне массу неудобств.~ */ GOTO 16
END

IF WEIGHT #1 ~  Global("HelpEltan","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #1438 /* ~Я рад твоему возвращению. Итак, что тебе удалось узнать?~ */
  IF ~~ THEN REPLY #1452 /* ~Мне ничего не удалось выяснить.~ */ GOTO 8
  IF ~~ THEN REPLY #1453 /* ~Я здесь, чтобы сказать, что не хочу больше на тебя работать.~ */ GOTO 5
  IF ~  PartyHasItem("SCRL3C")
~ THEN REPLY #1455 /* ~Мне не удалось обнаружить никаких улик, однако я знаю, что руководители Железного Трона сейчас находятся в Кендлкипе.~ */ GOTO 10
  IF ~  Global("SearchIronThrone","GLOBAL",1)
~ THEN REPLY #1456 /* ~Я знаю, что улики можно найти у Риелтара, главного из руководителей Железного Трона во Вратах Балдура. Кажется, сейчас он в Кендлкипе по каким-то делам.~ */ GOTO 11
  IF ~~ THEN REPLY #20712 /* ~У меня еще остались кое-какие дела в городе. Как только закончу с ними, вернусь и разберусь с Железным Троном.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #1439 /* ~Тогда что ты здесь делаешь?! Возвращайся в здание Железного Трона и узнай столько, сколько сможешь~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #1440 /* ~Возвращайся в штаб-квартиру Железного Трона и выясни, куда он делся. Скар! Выведи отсюда всех посторонних.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #1441 /* ~Думаю, лучше всего последовать за ними в Кендлкип. Что бы они ни планировали, это не сулит ничего хорошего никому из нас, особенно, если им понадобилась уединенность Кендлкипа. Отправляйся сейчас же и поспеши в Кендлкип. Возьми эту книгу. Ее нужно отдать Хранителю Врат, иначе он не впустит тебя в библиотеку. Вот также награда, которую я обещал.~ */
  IF ~~ THEN DO ~SetGlobal("HelpEltan","GLOBAL",2)
GiveGoldForce(2000)
GiveItem("BOOK68",LastTalkedToBy)
EraseJournalEntry(26927)
EraseJournalEntry(26958)
EraseJournalEntry(26965)
EraseJournalEntry(26991)
EraseJournalEntry(27045)
EraseJournalEntry(27136)
EraseJournalEntry(27147)
EraseJournalEntry(27157)
EraseJournalEntry(27158)
EraseJournalEntry(27159)
EraseJournalEntry(27160)
EraseJournalEntry(27161)
EraseJournalEntry(27174)
EraseJournalEntry(27175)
EraseJournalEntry(27176)
EraseJournalEntry(27328)
EraseJournalEntry(27389)
EraseJournalEntry(27393)
EraseJournalEntry(27479)
EraseJournalEntry(27494)
EraseJournalEntry(31456)
EraseJournalEntry(31457)
AddJournalEntry(31458,QUEST)
AddJournalEntry(15840,INFO)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("cutckeep",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.3
  SAY #1442 /* ~Тогда остается лишь одно, отправиться в Кендлкип и выяснить, что они там делают. Что бы это ни было, оно не сулит городу ничего хорошего. Возьми эту книгу. Без нее Хранитель Врат не позволит тебе войти в библиотеку. Вот также награда, которую я обещал.~ */
  IF ~~ THEN DO ~SetGlobal("HelpEltan","GLOBAL",2)
GiveGoldForce(2000)
GiveItem("BOOK68",LastTalkedToBy)
EraseJournalEntry(26927)
EraseJournalEntry(26958)
EraseJournalEntry(26965)
EraseJournalEntry(26991)
EraseJournalEntry(27045)
EraseJournalEntry(27136)
EraseJournalEntry(27147)
EraseJournalEntry(27157)
EraseJournalEntry(27158)
EraseJournalEntry(27159)
EraseJournalEntry(27160)
EraseJournalEntry(27161)
EraseJournalEntry(27174)
EraseJournalEntry(27175)
EraseJournalEntry(27176)
EraseJournalEntry(27328)
EraseJournalEntry(27389)
EraseJournalEntry(27393)
EraseJournalEntry(27479)
EraseJournalEntry(27494)
EraseJournalEntry(31456)
EraseJournalEntry(31457)
AddJournalEntry(31458,QUEST)
AddJournalEntry(15840,INFO)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("cutckeep",FALSE)
~ EXIT
END

IF WEIGHT #2 ~  Dead("Rashad")
Global("EltanMove","GLOBAL",0)
~ THEN BEGIN 12 // from:
  SAY #2159 /* ~Я снова в долгу перед тобой. Я был во власти этого существа слишком долго. Возможно, не будь я так беспомощен, то смог бы уберечь Скара. *кашляет* Анджело скоро узнает о моем выздоровлении. Тебе необходимо унести меня отсюда, это очень важно, уверен, Анджело не понравится, что я жив, да еще и в здравом уме. Доставь меня в здание Начальника Порта. Он мой хороший друг. Я смогу отлежаться там, пока полностью не восстановлю силы. Возьми всё, что сможешь с тела Рашада, нужно действовать быстро.~ */
  IF ~~ THEN DO ~EraseJournalEntry(31465)
AddJournalEntry(31466,QUEST)
GiveItemCreate("MISC55",LastTalkedToBy,0,0,0)
DestroySelf()
~ JOURNAL #6593 /* ~Я убил Рашада, который в свою очередь оказался доппельгангером. Он отравлял Великого Герцога Эльтана на протяжении очень долгого времени.~ */ EXIT
END

IF WEIGHT #3 ~  Global("EltanMove","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #2162 /* ~Здесь я буду в безопасности, а тем временем, на тебе лежит очень непростая задача. Если я всё понимаю правильно, Железный Трон собирается устроить переворот. Только тебе по силам их остановить.~ */
  IF ~~ THEN DO ~EraseJournalEntry(31465)
AddJournalEntry(31466,QUEST)
SetGlobal("EltanMove","GLOBAL",2)
~ JOURNAL #6593 /* ~Я убил Рашада, который в свою очередь оказался доппельгангером. Он отравлял Великого Герцога Эльтана на протяжении очень долгого времени.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 15 even though they appear after this state */
~  True()
~ THEN BEGIN 14 // from:
  SAY #6127 /* ~Почему ты всё еще здесь? У тебя много дел, поторопись!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 15 // from:
  SAY #958 /* ~Я слишком слаб... Тебе придется нести меня.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 6.1
  SAY #11816 /* ~Я не могу этого сделать. Большинство моих солдат даже не знают, что на меня работает преступн<MANWOMAN>. Придется тебе справляться самостоятельно, извини.~ */
  IF ~~ THEN DO ~SetGlobal("HelpEltan","GLOBAL",1)
EraseJournalEntry(31454)
EraseJournalEntry(31455)
AddJournalEntry(31456,QUEST)
ActionOverride("SCAR",EscapeArea())
~ UNSOLVED_JOURNAL #26958 /* ~Расследование деятельности Железного Трона
Я согласился выполнить задание для герцога Эльтана. Теперь мне нужно проникнуть в штаб-квартиру Железного Трона во Вратах Балдура.~ */ EXIT
END
