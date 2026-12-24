// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DYNAHJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DYNAHJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #16726 /* ~Успокойся, Минск. Как раз таки <HESHE> заслуживает доверия, ведь своим спасением я обязана <HISHER> доблести.~ */
  IF ~~ THEN EXTERN ~MINSC~ 14
END

IF ~~ THEN BEGIN 1 // from:
  SAY #16727 /* ~Нет, Минск, пусть лучше твоя бестолковая голова остается на своем месте, хотя и пользуешься ты ей не часто. Ты будешь сопровождать меня, как и предполагалось раньше. Не сомневаюсь, <PRO_HESHE> с радостью примет воина с такой... непоколебимостью, как у тебя.~ */
  IF ~~ THEN REPLY #16728 /* ~Мне жаль, но у меня есть место только для Динахейр.~ */ EXTERN ~MINSC~ 12
  IF ~~ THEN REPLY #16729 /* ~Будь у меня выбор, я предпочту взять только Минска.~ */ EXTERN ~MINSC~ 12
  IF ~~ THEN REPLY #16730 /* ~Я с радостью приму вас обоих.~ */ EXTERN ~MINSC~ 15
  IF ~~ THEN REPLY #16732 /* ~Я извиняюсь, но будет лучше, если вы оба пойдете своей дорогой.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #16731 /* ~Твой выбор непонятен мне, но это твое решение. Пусть будет так.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("DynahP")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #16733 /* ~Не обращай на него внимания. Минск должен выполнить дажемму ища приключений, в то время как я должна доказать свою значимость для своих... сестер, похожим образом. Для Королевств настали интересные времена, Побережью Меча были предсказаны великие события. Надеюсь, мы все найдем то, что ищем.~ */
  IF ~~ THEN DO ~ActionOverride("Minsc",JoinParty())
JoinParty()
~ EXIT
END

IF ~  HappinessLT(Myself,-290)
!InParty("Minsc")
~ THEN BEGIN 4 // from:
  SAY #16734 /* ~Если я больше тебе не нужна, так и быть. Я не собираюсь навязывать свое общество.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  HappinessLT(Myself,-290)
InParty("Minsc")
~ THEN BEGIN 5 // from: 1.3
  SAY #16735 /* ~Если я больше тебе не нужна, так и быть. Я не собираюсь навязывать свое общество. Пойдем, Минск. Дальше мы продолжим сами.~ */
  IF ~~ THEN DO ~ActionOverride("Minsc",ChangeAIScript("",DEFAULT))
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 6 // from:
  SAY #16736 /* ~Ты обладаешь достойными лидерскими качествами. Я буду с нетерпением ждать того момента, когда ты снова сможешь назвать меня своей соратницей.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("DynahP")
~ EXIT
END

IF ~  False()
~ THEN BEGIN 7 // from:
  SAY #16737 /* ~Ты обладаешь достойными лидерскими качествами. Я буду с нетерпением ждать того момента, когда ты снова сможешь назвать меня своей соратницей. Пойдем, Минск.~ */
  IF ~~ THEN DO ~ActionOverride("Minsc",ChangeAIScript("",DEFAULT))
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",SetDialogue("MinscP"))
LeaveParty()
SetDialogue("DynahP")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #16744 /* ~Я тоже буду за тобой следить, хотя удовольствия от этого занятия получу гораздо меньше, чем ты.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #20613 /* ~Защищать меня — это лишь любезность, а не необходимость. Моя сила не уступает твоей!~ */
  IF ~~ THEN EXTERN ~EDWIN~ 26
END

IF ~~ THEN BEGIN 10 // from:
  SAY #20614 /* ~Мы находимся в нескольких месяцах пути от наших северных домов, и при этом ты всё равно хочешь вспомнить старую вражду? Фанатичный глупец!~ */
  IF ~~ THEN EXTERN ~EDWIN~ 18
END

IF ~~ THEN BEGIN 11 // from:
  SAY #20615 /* ~Ты даже не знаешь, зачем я путешествую, знаешь только, что должен помешать мне, что-то сделать?! Найди себе какое-нибудь занятие по душе, а то у тебя слишком много свободного времени!~ */
  IF ~~ THEN EXTERN ~EDWIN~ 19
END

IF ~~ THEN BEGIN 12 // from:
  SAY #28179 /* ~Клянусь Тремя, мы все этого хотим. Мы не можем позволить себе очередных сюрпризов из-за твоих капризных заклинаний.~ [NER7] */
  IF ~~ THEN EXTERN ~NEADOY~ 3
END

IF ~  Global("AdoyLeft","OH2010",2)
~ THEN BEGIN 13 // from:
  SAY #28180 /* ~Пусть это будет для тебя уроком, Нира. Необузданная магия может быть очень сильной, но не стоит на нее всецело полагаться.~ */
  IF ~  InParty("Xan")
~ THEN EXTERN ~XANJ~ 3
  IF ~  !InParty("Xan")
~ THEN EXTERN ~NEERAJ~ 150
END

IF ~~ THEN BEGIN 14 // from:
  SAY #30371 /* ~Надеюсь, ты не станешь пренебрегать моей преданностью, черный страж. Вичлараны Рашемена не забывают подобных оскорблений.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 179
END

IF ~~ THEN BEGIN 15 // from:
  SAY #30518 /* ~Это не правда! Зачем мне говорить такие?..~ */
  IF ~~ THEN EXTERN ~DORNJ~ 230
END
