// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RESAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RESAR~

IF ~~ THEN BEGIN 0 // from:
  SAY #2837 /* ~Проваленное тобой задание обошлось нам очень дорого! Теперь из-за твоей некомпетентности к концу этого года все порты будут забиты копиями наших летучих кораблей! Я не могу представить себе более тяжкого оскорбления для мастеров моего края! Мы заявим ноту протеста и заставим ваше местное правительство прислушаться к нашей точке зрения! А пока что мы займемся уничтожением улик, связанных с этой неудачной диверсией. Сожалею, но это касается и тебя!~ */
  IF ~~ THEN DO ~EraseJournalEntry(26815)
SetGlobal("ResarAttack","GLOBAL",1)
Enemy()
~ SOLVED_JOURNAL #27413 /* ~Алатос и Гильдия Воров
Мне не удалось доставить все необходимые компоненты летучего корабля Алатосу и Ресару, его партнеру из Халруаа. Воры не хотят придавать это дело всеобщей огласке и собираются избавиться от меня навсегда.~ */ EXIT
  IF ~  Global("NarlenMove","GLOBAL",7)
!Exists("Narlen")
!Dead("Narlen")
~ THEN DO ~SetGlobal("NarlenMove","GLOBAL",8)
ClearAllActions()
StartCutSceneMode()
StartCutScene("NarCut")
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2838 /* ~Мы рады тому, что наши тайны не стали общеизвестны, но твои действия нанесли значительный ущерб. Мне придется уничтожить все улики, связанные с этой диверсией, а также свидетелей. К несчастью, это касается и тебя. Сожалею, но тебе придется умереть!~ */
  IF ~~ THEN DO ~EraseJournalEntry(26815)
SetGlobal("ResarAttack","GLOBAL",1)
Enemy()
~ SOLVED_JOURNAL #27414 /* ~Алатос и Гильдия Воров
Мне удалось достать все необходимые компоненты летучего корабля для Алатоса и Ресара, его партнера из Халруаа. К сожалению, они хотели любой ценой сохранить произошедшее в строжайшей тайне и собирались меня устранить. Похоже, так было задумано с самого начала.~ */ EXIT
  IF ~  Global("NarlenMove","GLOBAL",7)
!Exists("Narlen")
!Dead("Narlen")
~ THEN DO ~SetGlobal("NarlenMove","GLOBAL",8)
ClearAllActions()
StartCutSceneMode()
StartCutScene("NarCut")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2839 /* ~Алатос очень красочно расписал мне твои способности. Он был прав, но, к сожалению, теперь мне приходится прятать все концы в воду. Это значит, что в живых не должно остаться ни одного свидетеля этого дела, и хотя ты, безусловно, обладаешь неплохими талантами, тобой придется пожертвовать. Сожалею, но тебе придется умереть!~ */
  IF ~~ THEN DO ~EraseJournalEntry(26815)
SetGlobal("ResarAttack","GLOBAL",1)
Enemy()
~ SOLVED_JOURNAL #27414 /* ~Алатос и Гильдия Воров
Мне удалось достать все необходимые компоненты летучего корабля для Алатоса и Ресара, его партнера из Халруаа. К сожалению, они хотели любой ценой сохранить произошедшее в строжайшей тайне и собирались меня устранить. Похоже, так было задумано с самого начала.~ */ EXIT
  IF ~  Global("NarlenMove","GLOBAL",7)
!Exists("Narlen")
!Dead("Narlen")
~ THEN DO ~SetGlobal("NarlenMove","GLOBAL",8)
ClearAllActions()
StartCutSceneMode()
StartCutScene("NarCut")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2840 /* ~Предприятие, несомненно, было рискованным, и хотя тебе удалось отдалить строительство копий наших кораблей, наши враги теперь будут начеку. Больше мы ничего не сможем украсть, так что придется перейти к методам дипломатии. Пока же нам надлежит устранить все улики, связанные с этой диверсией, а также свидетелей. Мои соболезнования твоей семье, но тебе придется умереть!~ */
  IF ~~ THEN DO ~EraseJournalEntry(26815)
SetGlobal("ResarAttack","GLOBAL",1)
Enemy()
~ EXIT
  IF ~  Global("NarlenMove","GLOBAL",7)
!Exists("Narlen")
!Dead("Narlen")
~ THEN DO ~SetGlobal("NarlenMove","GLOBAL",8)
ClearAllActions()
StartCutSceneMode()
StartCutScene("NarCut")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2841 /* ~Что... *громко пердит*!~ */
  IF ~~ THEN DO ~Kill("Resar")
~ EXTERN ~ALATOS~ 15
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6474 /* ~Мне жаль, <GIRLBOY>. Не важно, что я сейчас скажу, ибо твоя смерть уже предрешена. Я не смогу остановить других от нападения.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9069 /* ~Я наслажусь твоей смертью!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 7 // from:
  SAY #10088 /* ~Не беспокой меня! Знаешь ли ты, кто я? Я — посол великого государства Халруаа, и если тебе дорога твоя презренная жизнь, немедленно отойди от меня.~ */
  IF ~~ THEN EXIT
END
