// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHALATA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHALATA~

IF ~  GlobalLT("bd_ghost_dragon_plot","bd5100",2)
~ THEN BEGIN 0 // from:
  SAY #50138 /* ~Стоять! Ты не пройдёшь дальше. Я Халатафлаер, и охраняю вход в Канаглим. Пройти тут можно только через меня, а это значит, что прохода нет вообще.~ [BD50138] */
  IF ~  PartyHasItem("BDBOOKNJ")
~ THEN REPLY #50137 /* ~Ты Халатафлаер? Недалеко отсюда я нашёл журнал с этим именем - в нём упомянуты твои яйца.~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",2)
~ GOTO 10
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #50139 /* ~Всегда есть проход.~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",2)
~ EXTERN ~BDMKHIIJ~ 88
  IF ~  !IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #50139 /* ~Всегда есть проход.~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",2)
~ GOTO 3
  IF ~~ THEN REPLY #50140 /* ~Кто заплатил тебе за то, чтобы встать у меня на пути?~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",2)
~ GOTO 1
  IF ~~ THEN REPLY #50141 /* ~Я не хочу драться с тобой, Халатафлаер.~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",2)
~ GOTO 2
  IF ~~ THEN REPLY #50142 /* ~Да ты и так призрак, дракон. Ты хочешь умереть ещё раз, в последний раз? Я могу это устроить.~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",2)
~ GOTO 9
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #50144 /* ~Я не скажу тебе его имя.~ */
  IF ~~ THEN GOTO 3
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 89
END

IF ~~ THEN BEGIN 2 // from: 0.4
  SAY #50146 /* ~Мудрое решение.~ */
  IF ~~ THEN REPLY #50147 /* ~От чьего имени ты следишь за этими дверями? Ты сама по себе или служишь кому-то?~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #50148 /* ~Мудрое? Это то, чем я редко пользуюсь.~ */ EXTERN ~BDJAHEIJ~ 50
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #50148 /* ~Мудрое? Это то, чем я редко пользуюсь.~ */ GOTO 3
  IF ~~ THEN REPLY #50149 /* ~Но я буду драться с тобой, если ты не оставишь мне выбора.~ */ GOTO 9
  IF ~~ THEN REPLY #50150 /* ~Извини, дракон. Я оговорился. Я имел в виду, что ты не захочешь драться со МНОЙ.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.0 2.0 2.2
  SAY #50152 /* ~Изыди, <PRO_RACE>. Никто не пройдёт здесь. А кто попробует - умрёт.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #50154 /* ~Не могу больше говорить.~ */
  IF ~  OR(2)
Class(Player1,MAGE_ALL)
CheckStatGT(Player1,14,INT)
~ THEN REPLY #50155 /* ~Тебе запрещает говорить таинственный господин. Ты поступаешь так не по своей воле, не так ли?~ */ GOTO 5
  IF ~  OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #60856 /* ~Я изучал поведение духов и могу сказать, что ты здесь не по своей воле. Кто-то контролирует тебя, не так ли?~ */ GOTO 5
  IF ~~ THEN REPLY #60857 /* ~Тогда и мне нечего сказать.~ */ GOTO 9
  IF ~~ THEN REPLY #50156 /* ~Не можешь? Или не хочешь?~ */ GOTO 5
  IF ~~ THEN REPLY #50157 /* ~Тогда ты будешь кричать, когда я буду убивать тебя.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.3
  SAY #50158 /* ~Моя сущность обречена на выполнение этой задачи. Позади меня лишь смерть. Изыди.~ */
  IF ~  OR(2)
CheckStatGT(Player1,13,INT)
CheckStatGT(Player1,13,WIS)
~ THEN REPLY #50159 /* ~Твои слова неубедительны. Скажи мне, от чьей руки я могу погибнуть, если пройду тебя?~ */ GOTO 7
  IF ~~ THEN REPLY #50160 /* ~Твоя сущность обречена, говоришь? Но кем? Если бы она была освобождена, ты помогла бы мне?~ */ DO ~SetGlobal("bd_ghost_dragon_plot_jornal","LOCALS",1)
~ GOTO 8
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #60859 /* ~Последует ли дух своим угрозам, М'Кхиин? Нападет ли он на нас, если мы попытаемся пройти?~ */ EXTERN ~BDMKHIIJ~ 90
  IF ~~ THEN REPLY #50161 /* ~Не думаю, что тут какой-то подвох, да?~ */ GOTO 9
  IF ~~ THEN REPLY #50162 /* ~Мы ещё посмотрим, призрак. Ещё посмотрим.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 2.4 4.4 8.3
  SAY #50166 /* ~Ты испытываешь моё терпение, <PRO_RACE>. Изыди!~ */
  IF ~~ THEN DO ~AddJournalEntry(61934,QUEST)
~ EXIT
  IF ~  Global("bd_ghost_dragon_plot_jornal","LOCALS",1)
~ THEN DO ~AddJournalEntry(61933,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #50167 /* ~Я не могу ответить на твои вопросы; сила, которая удерживает меня, также заставляет меня молчать. Ты не найдёшь здесь ничего, кроме смерти.~ */
  IF ~~ THEN REPLY #50168 /* ~Эту силу, которая удерживает тебя, можно развеять? Если я освобожу твою сущность, ты поможешь мне?~ */ DO ~SetGlobal("bd_ghost_dragon_plot_jornal","LOCALS",1)
~ GOTO 8
  IF ~~ THEN REPLY #50169 /* ~Мне нужно покончить со злом за этой дверью. Если это значит, что мне придётся так же поступить с тобой, я буду сожалеть об этом, но это не остановит меня.~ */ GOTO 9
  IF ~~ THEN REPLY #50170 /* ~Это подходит для большинства мест в которых я бываю в последнее время, к сожалению.~ */ GOTO 9
  IF ~~ THEN REPLY #50171 /* ~Конечно, как скажешь. А давай проверим этот тезис?~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 5.1 7.0
  SAY #60861 /* ~Я не могу заключать сделки. Не могу, пока он не заставит меня.~ */
  IF ~  OR(2)
CheckStatGT(Player1,13,INT)
CheckStatGT(Player1,13,WIS)
~ THEN REPLY #60862 /* ~В твоих словах я слышу мольбы о помощи, дракон. Я найду того, кто заключил тебя в свою власть и освобожу тебя.~ */ GOTO 9
  IF ~~ THEN REPLY #60864 /* ~Отлично. Я пройду мимо тебя. Делай, что должна, но знай, что я сделаю то же самое.~ */ GOTO 9
  IF ~~ THEN REPLY #60865 /* ~Тогда я должен пройти мимо тебя, но предупреждаю: если нападёшь на меня, я тебя убью.~ */ GOTO 9
  IF ~~ THEN REPLY #60866 /* ~Тогда у меня нет другого выбора, кроме как уничтожить тебя. Умри, дракон!~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 0.5 2.3 4.2 5.3 5.4 7.1 7.2 7.3 8.0 8.1 8.2
  SAY #50172 /* ~Поступай, как знаешь, <PRO_RACE>, и будь готов к возможным последствиям.~ */
  IF ~~ THEN DO ~AddJournalEntry(61934,QUEST)
~ EXIT
  IF ~  Global("bd_ghost_dragon_plot_jornal","LOCALS",1)
~ THEN DO ~AddJournalEntry(61933,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.0
  SAY #66979 /* ~Мой выводок... мои драгоценные яйца, потерянные для меня так давно. Я никогда не знала, как. Или почему...~ [BD66979] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #66980 /* ~Некромант, ответственный за это злодеяние, должно быть, давно мёртв. Но мои детёныши - ты их видел? Они ещё живы?~ [BD66980] */
  IF ~~ THEN REPLY #66981 /* ~Извини, Халатафлаер. Годы заключения сломали их и превратили в кошмар. Быстрое прекращение их жизни было самым милосердным, что я мог предложить.~ */ GOTO 12
  IF ~~ THEN REPLY #66982 /* ~Они мертвы. Я не буду обременять тебя деталями, но, пожалуйста, поверь мне, когда я говорю, что им так лучше.~ */ GOTO 12
  IF ~~ THEN REPLY #66983 /* ~Они напали на меня и, как следствие, потеряли свои несчастные жизни.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1
  SAY #66984 /* ~Мои бедные дети... Но, по крайней мере, я знаю, что они упокоились с миром, и благодарю тебя за это. Я связана магией и не могу помочь тебе, пока моя сущность в ловушке. Найди и освободи её, и я помогу тебе. Удачи, путешественник.~ [BD66984] */
  IF ~~ THEN UNSOLVED_JOURNAL #60863 /* ~Призрачный Дракон Страж

Я должен пройти мимо дракона в помещение, что расположено за ним, и попытаться найти того, кто контролирует её.

Перед дверьми я столкнулся с призраком огромной драконихи, которая называет себя Халатафлаер. Я узнал это имя из дневника, который нашёл. Я рассказал Халатафлаер о судьбе её потомства, которое должно было вылупиться из яиц. И хотя дракониха была опечалена, он поблагодарила меня. Халатафлаер сказала, что не может помочь мне напрямую, но я могу рассчитывать на помощь «сущности», если я её освобожу.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.2
  SAY #66985 /* ~Негодяй! Злодей! Я бы убила тебя на этом месте, если бы могла это сделать. Прочь! Я тебя больше не задерживаю.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #50131 /* ~Призрачный Дракон Страж

Мне нужно пройти мимо дракона в комнату и продолжить расследование.

Чуть позже я столкнулся с тенью огромного дракона. Он назвал себя Халатафлаер, и это имя совпадает с именем из найденного мною журнала. Я сказал Халатафлаеру, что убил его отпрыска-мутанта, это разозлило его, но он не напал. Должно быть тень безвредна.~ */ EXIT
END

IF ~  Global("bd_ghost_dragon_plot","bd5100",2)
~ THEN BEGIN 14 // from:
  SAY #50173 /* ~Ни шагу дальше!~ [BD50173] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_ghost_dragon_plot","bd5100",3)
~ THEN BEGIN 15 // from:
  SAY #50174 /* ~Славно. Я рада, что тебе хватило смелости пройти мимо меня.~ [BD50174] */
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #50175 /* ~Ты пропускаешь меня?~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",4)
~ EXTERN ~BDVOGHIJ~ 28
  IF ~  !IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #50175 /* ~Ты пропускаешь меня?~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",4)
~ GOTO 16
  IF ~  IsValidForPartyDialogue("jaheira")
~ THEN REPLY #50176 /* ~А я рад, что ты достаточно труслива, чтобы помешать мне.~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",4)
~ EXTERN ~BDJAHEIJ~ 51
  IF ~  !IsValidForPartyDialogue("jaheira")
~ THEN REPLY #50176 /* ~А я рад, что ты достаточно труслива, чтобы помешать мне.~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",4)
~ GOTO 16
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #50177 /* ~Славно? В чём подвох, дракон? Что ждёт меня за этой дверью?~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",4)
~ EXTERN ~BDEDWINJ~ 75
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #50177 /* ~Славно? В чём подвох, дракон? Что ждёт меня за этой дверью?~ */ DO ~SetGlobal("bd_ghost_dragon_plot","bd5100",4)
~ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.1 15.3 15.5
  SAY #50181 /* ~Я сделала то, что мне было приказано, и я не собираюсь делать большего. Твой путь разозлит моего госоподина, который мне не очень нравится. Желаю всего наилучшего в затерянном Канаглиме.~ [BD50181] */
  IF ~~ THEN REPLY #50182 /* ~Кто этот господин, о котором ты говоришь?~ */ GOTO 18
  IF ~  Race(Player1,DWARF)
CheckStatGT(Player1,9,LORE)
~ THEN REPLY #50183 /* ~Канаглим - я знаю это название. Ты хочешь сказать, что здесь находится вход в забытый город дварфов?~ */ GOTO 19
  IF ~  Class(Player1,MONK)
CheckStatGT(Player1,13,WIS)
CheckStatGT(Player1,9,LORE)
~ THEN REPLY #50184 /* ~Канаглим? Ты хочешь сказать, что эта дверь ведёт в забытый город дварфов - где фонтан Непенф соединяет этот мир и план Фуги?~ */ GOTO 19
  IF ~~ THEN REPLY #50186 /* ~Что такое Канаглим, и зачем мне туда идти?~ */ GOTO 17
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #50187 /* ~У меня и так всё хорошо.~ */ EXTERN ~BDMKHIIJ~ 92
  IF ~  !IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #50187 /* ~У меня и так всё хорошо.~ */ GOTO 21
END

IF ~~ THEN BEGIN 17 // from: 16.3 18.2 18.3 18.4
  SAY #50189 /* ~Я могу произнести название, и ничего больше. А теперь ступай, пока тебя не обнаружили.~ */
  IF ~~ THEN DO ~AddJournalEntry(57690,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN DO ~AddJournalEntry(57691,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(57692,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.0
  SAY #60867 /* ~Я ничего не могу сказать о нём, пока он контролирует мою сущность. Он заставляет меня повиноваться любому его приказу.~ */
  IF ~~ THEN REPLY #60868 /* ~В таком случае я найду твою сущность и освобожу её из-под чужого контроля. И тогда ты будешь свободна.~ */ GOTO 20
  IF ~  OR(4)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
Kit(Player1,BARBARIAN)
~ THEN REPLY #60869 /* ~Ему сложновато будет отдавать приказы с раздробленным черепом.~ */ GOTO 21
  IF ~  !Class(Player1,MONK)
!Race(Player1,DWARF)
CheckStatLT(Player1,10,LORE)
~ THEN REPLY #60870 /* ~А что это за Канаглим, о котором ты упоминала?~ */ GOTO 17
  IF ~  Race(Player1,DWARF)
CheckStatLT(Player1,10,LORE)
~ THEN REPLY #60870 /* ~А что это за Канаглим, о котором ты упоминала?~ */ GOTO 17
  IF ~  Class(Player1,MONK)
CheckStatLT(Player1,10,LORE)
~ THEN REPLY #60870 /* ~А что это за Канаглим, о котором ты упоминала?~ */ GOTO 17
  IF ~  Class(Player1,MONK)
CheckStatGT(Player1,13,WIS)
CheckStatGT(Player1,9,LORE)
~ THEN REPLY #60871 /* ~Ты говорила о Канаглиме. Значит, эта дверь ведёт в забытый дварфийский город, где фонтан Непенф соединяет этот мир и План Фуги?~ */ GOTO 19
  IF ~  Race(Player1,DWARF)
CheckStatGT(Player1,9,LORE)
~ THEN REPLY #60872 /* ~Канаглим. Я знаю это название. Это вход в забытый город моего народа.~ */ GOTO 19
  IF ~~ THEN REPLY #60873 /* ~Твои угрозы и намёки ничего для меня не значат. Я пойду туда, куда захочу, и уничтожу тех, кто стоит на моём пути.~ */ GOTO 21
END

IF ~~ THEN BEGIN 19 // from: 16.1 16.2 18.5 18.6
  SAY #50190 /* ~Возможно, не настолько забытый. Я назвала тебе имя места, куда ты идёшь. Больше мне нечего сказать. Ступай, пока тебя не обнаружили.~ */
  IF ~~ THEN DO ~AddJournalEntry(57690,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN DO ~AddJournalEntry(57691,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(57692,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.0
  SAY #50191 /* ~Ступай, пока тебя не обнаружили.~ */
  IF ~~ THEN DO ~AddJournalEntry(57690,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN DO ~AddJournalEntry(57691,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(57692,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 16.5 18.1 18.7
  SAY #50192 /* ~Осторожнее, <PRO_RACE>. Твоё высокомерие может стать причиной твоей гибели. Ступай, пока тебя не обнаружили.~ */
  IF ~~ THEN DO ~AddJournalEntry(57690,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN DO ~AddJournalEntry(57691,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(57692,QUEST)
PlaySound("EFF_M73")
CreateVisualEffectObject("spsdimpa",Myself)
DestroySelf()
~ EXIT
END
