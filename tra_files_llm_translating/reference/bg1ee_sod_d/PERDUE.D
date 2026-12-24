// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PERDUE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PERDUE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #14802 /* ~Привет. Тебе случайно нигде не попадался здоровый неуклюжий тип с собачьей головой, а?~ */
  IF ~~ THEN REPLY #14818 /* ~С собачьей головой?~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #14819 /* ~Да, он сейчас как раз у тебя за спиной. Ха-ха-ха!~ */ GOTO 2
  IF ~~ THEN REPLY #14820 /* ~Хм, не могу сказать, что я...~ */ GOTO 3
  IF ~~ THEN REPLY #14821 /* ~А кто спрашивает?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #14803 /* ~Ты вроде не с глушью. Да, с собачьей головой. И с дыханием, от которого краска облезает.~ */
  IF ~~ THEN REPLY #14822 /* ~А, ворг!~ */ GOTO 6
  IF ~~ THEN REPLY #14823 /* ~А, гнолл!~ */ GOTO 5
  IF ~~ THEN REPLY #14824 /* ~А, гибберлинг!~ */ GOTO 6
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #14825 /* ~Тупой полурослик, даже в монстрах не разбирается. Ха-ха-ха!~ */ GOTO 2
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #14826 /* ~Ух, ну ты и выдумщик, малыш. Пока.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.3 5.2 7.1 8.1
  SAY #14804 /* ~Да, да, издевайся над маленьким полуросликом. Ты-то выглядишь еще смешнее, чем вымя с глоткой, но внешность — это еще не главное, тупица.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.4 7.0 8.0
  SAY #14805 /* ~Да, да.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #14806 /* ~Полурослик спрашивает! А кто отвечает?! А? Эй? Меня зовут Пердью, тупая задница, а теперь проваливай отсюда.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #14807 /* ~Да, гнолл. Он скрывается на равнинах к западу отсюда, рядом с Высокой Оградой. Долбаный ворюга с мохнатыми яйцами стащил мой короткий меч два дня назад.~ */
  IF ~~ THEN REPLY #14827 /* ~Мне тоже они никогда не нравились. Во сколько обойдется этот клинок такому коротышке, как ты?~ */ GOTO 7
  IF ~~ THEN REPLY #14829 /* ~Гнолл это сделал? Может быть, я, хм... просто схожу в магазин и куплю тебе новый?~ */ GOTO 16
  IF ~~ THEN REPLY #14832 /* ~Мои соболезнования, коротышка. Надеюсь, у тебя всё наладится.~ */ GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 1.0 1.2
  SAY #14808 /* ~Тупая неотесанная задница, ты даже таких монстров не знаешь. Двигай отсюда, от тебя никакого толку.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #14809 /* ~Да, да. Оставь свои шутки про коротышек, они старше, чем дядя твоей бабушки. Сраный клинок ничего не стоит. Это дело чести. Дам тебе 50 золотых, если надерешь этим клинком ему задницу.~ */
  IF ~~ THEN REPLY #14833 /* ~Значит, по рукам.~ */ DO ~SetGlobal("PerduePayment","GLOBAL",50)
SetGlobal("HelpPerdue","GLOBAL",1)
~ UNSOLVED_JOURNAL #27354 /* ~Короткий меч Пердью
Чувствуя себя довольно глупо после такого плохого с ним обращения, мне пришлось пообещать бедному полурослику Пердью, что я отберу его меч у банды гноллов, которые, по всей видимости, скрываются на равнинах к западу от Берегоста, неподалеку от Высокой Ограды.~ */ GOTO 3
  IF ~~ THEN REPLY #14834 /* ~За 50 золотых пускай гнолл сам надирает себе задницу. Эй, ты слышал об одном полурослике, который залез в бочонок с элем, чтобы вылизать всё до последней капли?~ */ GOTO 2
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14810 /* ~Тьфу, этот меч не стоит даже того железа, из которого сделан. Дам тебе 75 золотых, если заткнешь его тявкающую пасть навсегда.~ */
  IF ~~ THEN REPLY #14835 /* ~Если твои обещания не расходятся с твоими поступками, тогда, по рукам.~ */ DO ~SetGlobal("PerduePayment","GLOBAL",75)
SetGlobal("HelpPerdue","GLOBAL",1)
~ UNSOLVED_JOURNAL #27355 /* ~Короткий меч Пердью
Вопреки своим убеждениям, я согласился найти и вернуть меч полурослику Пердью, который у него украли. Если он все объяснил правильно, мне нужно будет отобрать его у банды гноллов, которые, судя по всему, скрываются на равнинах к западу от Берегоста рядом с Высокой Оградой.~ */ GOTO 3
  IF ~~ THEN REPLY #14836 /* ~Пребывание рядом с гноллом стоит дороже, чем 75 золотых и меч полурослика. Разбирайся с ним сам, коротышка.~ */ GOTO 2
END

IF ~  False()
~ THEN BEGIN 9 // from:
  SAY #14811 /* ~Почему все ко мне лезут?!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #14812 /* ~Я чувствую себя так неуверенно. Я здесь никому не нравлюсь. Все постоянно надо мной издеваются и шпыняют. Моя врачиха говорит, это всё из-за того, что я не разрешил свои проблемы с отцом. Никак не могу ей сказать, что он погиб из-за нелепого несчастного случая на рыбалке, когда мне было три года. *вздыхает* Я просто хочу, чтобы надо мной перестали издеваться, понимаешь?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("HelpPerdue","GLOBAL",1)
!PartyHasItem("SW1H17")
~ THEN BEGIN 11 // from:
  SAY #14813 /* ~Только не говори, что этот паршивый ворюга украл и твое оружие. Слушай, просто забери мой меч у этих тупых недоумков, а потом оставь меня в покое, понятно?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #14814 /* ~Хм. А он оказался покруче, чем выглядел, да?~ */
  IF ~~ THEN DO ~AddexperienceParty(250)
GivePartyGold(50)
SetGlobal("HelpPerdue","GLOBAL",2)
EraseJournalEntry(27354)
EraseJournalEntry(27355)
AddJournalEntry(27356,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #14815 /* ~Хм. А он оказался покруче, чем выглядел, да?~ */
  IF ~~ THEN DO ~AddexperienceParty(250)
GivePartyGold(75)
SetGlobal("HelpPerdue","GLOBAL",2)
EraseJournalEntry(27354)
EraseJournalEntry(27355)
AddJournalEntry(27356,QUEST_DONE)
~ EXIT
END

IF ~  PartyHasItem("SW1H17")
~ THEN BEGIN 14 // from:
  SAY #14816 /* ~Хм. Я уж думал, он сожрал его. Надеюсь, тебе удалось проткнуть этого подонка пару раз, прежде чем отнять мой меч. А теперь забирай свои 50 золотых и уматывай.~ */
  IF ~~ THEN DO ~TakePartyItem("SW1H17")
FillSlot(SLOT_WEAPON0)
EquipMostDamagingMelee()
GivePartyGoldGlobal("PerduePayment","GLOBAL")
AddexperienceParty(500)
SetGlobal("HelpPerdue","GLOBAL",2)
EraseJournalEntry(27354)
EraseJournalEntry(27355)
AddJournalEntry(27356,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #14817 /* ~Спасибо за клинок, тупица, а теперь дуй отсюда и надери этому гноллу его волосатую задницу. Если я полурослик, это еще не значит, что я не могу отличить один меч от другого.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 5.1
  SAY #14830 /* ~Ты здесь только место занимаешь, недотепа. Убирайся отсюда.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 17 // from:
  SAY #14831 /* ~Почему ты всё время меня беспокоишь?~ */
  IF ~~ THEN EXIT
END
