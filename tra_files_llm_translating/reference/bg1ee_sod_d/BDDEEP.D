// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDEEP.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDEEP~

IF ~~ THEN BEGIN 0 // from:
  SAY #69161 /* ~Да. Мы будем стоять вместе с тобой.~ */
  IF ~~ THEN EXTERN ~BDANDRUS~ 7
END

IF ~  AreaCheck("bd3000")
~ THEN BEGIN 1 // from:
  SAY #69164 /* ~Думатойн хранит свои тайны, друг.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #69170 /* ~Пусть Хранитель Тайн Под Горой ведёт нас.~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",22)
StartCutSceneMode()
StartCutSceneEx("bdcut40c",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #69176 /* ~Вы слышали его, парни. Перемолотим этих освободителей, как <CHARNAME> сделал тогда с нежитью проклятого Колдхерта!~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",32)
StartCutSceneMode()
StartCutSceneEx("bdcut40d",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #69173 /* ~Да, мы это сделаем... Просто держи этих других навозных червей подальше от нас!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #69179 /* ~Удержите эту землю, как Хранитель држит свои тайны, парни! Никто не пройдёт!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #64693 /* ~Да, да, это в списке вещей, о которых я позабочусь после того, как я позабочусь о других вещах в списке. Если ты знаешь, о чём я.~ */
  IF ~~ THEN EXTERN ~BDDARAN~ 46
END

IF ~~ THEN BEGIN 7 // from:
  SAY #64695 /* ~Ты получишь свои деньги, тухлая слива, не беспокойся. У нас сейчас без того полно забот.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 9.0
  SAY #64696 /* ~А ты, <CHARNAME>... У тебя ведь тоже есть неотложные дела, правда? Держи в курсе, ладно?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #64704 /* ~Меня задолбало это говорить, но, учитывая ситуацию, я сейчас не в том положении, чтобы обижаться, да? Держи выше голову и занимайся своим делом, Хайхаммер.~ */
  IF ~~ THEN GOTO 8
END

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 10 // from:
  SAY #63642 /* ~Следите за спинами! Они сзади нас!~ [BD63642] */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #63643 /* ~Остановись. Мой меч в ножнах! Я вам не враг!~ */ EXTERN ~BDMINSCJ~ 136
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #63643 /* ~Остановись. Мой меч в ножнах! Я вам не враг!~ */ GOTO 11
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #63644 /* ~Не бойся, друг. Герой Врат Балдура здесь, чтобы помочь тебе.~ */ EXTERN ~BDSAFANJ~ 246
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #63644 /* ~Не бойся, друг. Герой Врат Балдура здесь, чтобы помочь тебе.~ */ GOTO 11
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #63645 /* ~Если бы я хотел тебе навредить, ты не прожил бы достаточно долго, чтобы сказать эти слова.~ */ GOTO 11
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #63645 /* ~Если бы я хотел тебе навредить, ты не прожил бы достаточно долго, чтобы сказать эти слова.~ */ EXTERN ~BDGLINTJ~ 228
END

IF ~~ THEN BEGIN 11 // from: 10.1 10.3 10.4
  SAY #63646 /* ~Если ты мужчина доброй воли и веры, встань с нами против этого нашествия тьмы!~ */
  IF ~~ THEN DO ~SetGlobal("BD_NO_AGGRO","GLOBAL",0)
AddJournalEntry(64411,QUEST)
~ EXIT
END

IF ~  Global("BD_DEEPVEIN_HOSTILE","LOCALS",1)
~ THEN BEGIN 12 // from:
  SAY #63649 /* ~Ха! Ты, тупой топор, нам не друг! Защищайся!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~  Dead("BD_DOD_WIGHT1")
Global("BD_DOD_KNOW_DEEPVEIN","GLOBAL",0)
~ THEN BEGIN 13 // from:
  SAY #63837 /* ~Спасибо, незнаком<PRO_MALEFEMALE>. Меня зовут Дипвейн, брат Аучлин Дипвейн из Ордена Талхунда Тайного Света Думатойна, что от него осталось. Я не привык жаловаться, но ни один из нас не пережил бы этот натиск без твоей помощи.~ [BD63837] */
  IF ~  !Global("BD_KNOW_DARAN","GLOBAL",1)
~ THEN REPLY #63838 /* ~Я <CHARNAME>, герой Врат Балдура. Как вы сюда попали?~ */ DO ~SetGlobal("BD_DOD_KNOW_DEEPVEIN","GLOBAL",1)
~ GOTO 17
  IF ~  Global("BD_KNOW_DARAN","GLOBAL",1)
~ THEN REPLY #63839 /* ~Я встретил одного из ваших, Дарана Хайхаммера, снаружи пещеры.~ */ DO ~SetGlobal("BD_DOD_KNOW_DEEPVEIN","GLOBAL",1)
~ GOTO 27
  IF ~~ THEN REPLY #63840 /* ~Ты прав. Один хороший удар лучше другого, не так ли?~ */ DO ~SetGlobal("BD_DOD_KNOW_DEEPVEIN","GLOBAL",1)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.2
  SAY #63842 /* ~Теперь ты ждёшь награды? Конечно, ты заслужил, но я мало что могу тебе предложить. Я всё потерял, когда эта зверская нежить утащила Гарна Колдхерта в глубокое подземелье, со всеми сопутствующими ужасами вокруг.~ */
  IF ~~ THEN REPLY #63843 /* ~Неужели нежить украла твой кузнечный горн?~ */ DO ~SetGlobal("bd_llop52","LOCALS",1)
~ GOTO 16
  IF ~~ THEN REPLY #63844 /* ~Насколько глубоко твоё «глубокое подземелье»?~ */ DO ~SetGlobal("bd_llop52","LOCALS",1)
~ GOTO 15
  IF ~~ THEN REPLY #63845 /* ~Ужасы я уже видел. Теперь скажи мне, в чём выгода?~ */ DO ~SetGlobal("bd_llop52","LOCALS",1)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.1 14.2
  SAY #63846 /* ~Собака ищет кость, так что ли? Что ж, в этих пещерах ты найдешь достаточно сокровищ, если не умрёшь прежде. В чём я бы не был уверен, будь я в таких сапогах.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 14.0
  SAY #63847 /* ~Да не горн, глупый ты червь! Я сказал «Гарн Колдхерт» - это мой старейший и ближайший друг, разве нет? Его жизнь для меня бесценна.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_KNOW_GURN","LOCALS",1)
~ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 13.0 15.0 27.2 28.0 83.0
  SAY #63848 /* ~По милости Думатойна и за золото моего друга Гарна Колдхерта. Ах, Гарн, прости меня...~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_KNOW_GURN","LOCALS",1)
~ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 16.0 17.0
  SAY #63849 /* ~Он поверил мне... Когда я сказал, что Хранитель послал мне видение жилы святой руды, залегающей в этой земле, из которой я мог выковать цепь, которая навсегда свяжет меня с великим Думатойном... Он вытащил свой сундук и сказал: «Не стесняйся, бери, сколько нужно, чтобы найти эту жилу, Аучлин?»~ */
  IF ~~ THEN REPLY #63850 /* ~Я так понимаю, ты не нашёл руду, которую искал?~ */ GOTO 19
  IF ~  !CheckStatGT(LastTalkedToBy,19,LORE)
!Race(LastTalkedToBy,DWARF)
~ THEN REPLY #63851 /* ~Думатойн? Кто это? Что такого замечательного в нём, в ней, или в этом?~ */ GOTO 22
  IF ~  CheckStatGT(LastTalkedToBy,19,LORE)
!Race(LastTalkedToBy,DWARF)
~ THEN REPLY #63852 /* ~Кроме того, что Думатойн — бог добычи полезных ископаемых, он бог загробной жизни гномов, не так ли?~ */ GOTO 20
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #63853 /* ~Хранитель Тайн под Горой присматривает за нашими мёртвыми, а там, где ты, всё кишет нежитью.~ */ GOTO 21
  IF ~~ THEN REPLY #63854 /* ~Не сомневаюсь, что копаться в грязи тебе бесконечно увлекательно, но не мне. Я ухожу.~ */ GOTO 26
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #63855 /* ~Да, ты прав. Мы работали и работали. Мы в одном туннеле, а Семал копал в другом. В конце концов мы что-то нашли, но это была не руда, я тебе так скажу.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 20 // from: 18.2
  SAY #63856 /* ~Ты мудрый мужчина.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 18.3
  SAY #63857 /* ~Ты заметил это, не так ли?~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 18.1 20.0 21.0
  SAY #63858 /* ~Думатойн — хранитель мёртвых, но темную силу, которую мы потревожили, это мало заботит. Мы копали и копали, и, в конце концов что-то нашли, но это была не руда.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 19.0 22.0
  SAY #63859 /* ~Это была комната, полная книг. Книг и монстров, с которыми ты видел, как мы сражаемся.~ */
  IF ~~ THEN REPLY #63860 /* ~Вы прорыли ход в другой комплекс пещер, заполненный нежитью?~ */ GOTO 24
  IF ~~ THEN REPLY #63861 /* ~Книги, ты говоришь? Я хочу посмотреть на эти книги.~ */ GOTO 25
  IF ~~ THEN REPLY #63863 /* ~Я услышал достаточно. Более чем достаточно, если по правде.~ */ GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #63864 /* ~Это не были пещеры. Это какое-то строение, боги знают когда погребённое, заполненное смертью. Мерзкие существа полезли оттуда, убив половину из нас если не больше. Мой друг Гарн Колдхерт пожертвовал собой, сдерживая их, пока мы пытались запечатать вход. Пытались, но потерпели неудачу.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_FIND_GURN","GLOBAL",1)
~ GOTO 29
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #63865 /* ~Я хочу снова увидеть моего друга Гарна Колдхерта, но море живых мертвецов смешивает нас с тем, что мы ищем.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_FIND_GURN","GLOBAL",1)
~ GOTO 29
END

IF ~~ THEN BEGIN 26 // from: 18.4 23.2
  SAY #63866 /* ~Мы видели тебя в бою, и мы не в форме, чтобы сражаться. Оставь нас в покое, и мы сделаем то же самое.~ */
  IF ~~ THEN DO ~AddJournalEntry(64412,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 13.1
  SAY #63867 /* ~Гарн Колдхерт пал, а этот трус жив? Где справедливость, я тебя спрашиваю? Он хотел сбежать от бестий - вот что он сделал! Ладно, если ты снова его увидишь, скажи, чтобы он тащил свою бисквитную задницу сюда и помог нам.~ */
  IF ~~ THEN REPLY #63868 /* ~Что ты теперь будешь делать?~ */ DO ~SetGlobal("BD_DOD_FIND_GURN","GLOBAL",1)
~ GOTO 29
  IF ~  Dead("BDDARAN")
~ THEN REPLY #63869 /* ~Я не говорил, что он жив.~ */ GOTO 28
  IF ~~ THEN REPLY #63870 /* ~Расскажи мне об этом Колдхерте.~ */ GOTO 17
END

IF ~~ THEN BEGIN 28 // from: 27.1
  SAY #63872 /* ~Ты потерял его, да? Ну, мы не лучше. Да пребудет он вечно с Думатойном, он и Гарн Колдхерт...~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_FIND_GURN","GLOBAL",1)
~ GOTO 17
END

IF ~~ THEN BEGIN 29 // from: 24.0 25.0 27.0
  SAY #63873 /* ~Моим друзьям и мне нужно время отдохнуть, поправить здоровье. Как только мы это сделаем, мы пойдём обратно в пещеры, убьем окончательно нежить и найдем тело Гарна. Я не вернусь без него.~ */
  IF ~~ THEN REPLY #63874 /* ~Оставайся здесь и не дай сбежать ни одному мертвецу. Я пойду в пещеры и найду твоего друга.~ */ DO ~AddJournalEntry(64413,QUEST)
~ GOTO 31
  IF ~~ THEN REPLY #63875 /* ~Найти его - то, что от него осталось - будет нелегко. И чем дольше вы будете ждать, тем это будет сложнее.~ */ GOTO 32
  IF ~~ THEN REPLY #63876 /* ~Если я найду его труп, я верну его тебе, если это будет возможно.~ */ DO ~AddJournalEntry(64414,QUEST)
~ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.2 38.4
  SAY #63877 /* ~Ты пойдёшь глубже в пещеры, да? Что ж, удачи тебе. Она тебе наверняка понадобится в этой тёмной яме. Мы пока будем здесь сдерживать оставшихся трупных бестий, если они попытаются вырваться наружу.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_KNOW_DEEPVEIN","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 29.0 32.0 32.2 32.5 38.0
  SAY #63878 /* ~Я хотел бы, будь я хоть в какой-то форме, помочь тебе, да не могу. Будь осторожней там.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_KNOW_DEEPVEIN","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.1 38.3
  SAY #63879 /* ~Да, ты прав, и это не вопрос. В общем, прежде чем начать раскопки, мы закопали немного золота и драгоценных камней выше. Осторожность никогда не помешает, правда? Найди для нас Гарна Колдхерта, и сокровище твоё. Что скажешь?~ */
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #63880 /* ~Я не могу получить такую награду от того, кто уже столько потерял. Я найду твоего друга, клянусь тебе.~ */ DO ~AddJournalEntry(64413,QUEST)
~ GOTO 31
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #63880 /* ~Я не могу получить такую награду от того, кто уже столько потерял. Я найду твоего друга, клянусь тебе.~ */ DO ~AddJournalEntry(64413,QUEST)
~ EXTERN ~BDVICONJ~ 129
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #63881 /* ~Раз ты так говоришь, я не могу отказаться.~ */ DO ~AddJournalEntry(64413,QUEST)
~ GOTO 31
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #63881 /* ~Раз ты так говоришь, я не могу отказаться.~ */ DO ~AddJournalEntry(64413,QUEST)
~ EXTERN ~BDSAFANJ~ 247
  IF ~  CheckStatGT(LastTalkedToBy,9,INT)
Global("bd_llop52","LOCALS",1)
~ THEN REPLY #63882 /* ~Ты говорил, что всё, что у вас было - потеряно в пещерах.~ */ GOTO 33
  IF ~~ THEN REPLY #63883 /* ~Если будет возможно, я верну тебе его останки.~ */ DO ~AddJournalEntry(64414,QUEST)
~ GOTO 31
END

IF ~~ THEN BEGIN 33 // from: 32.4
  SAY #63884 /* ~Да, хорошо, теперь ты знаешь, почему Думатойна называют Хранителем Тайн под Горой. Если ты хочешь заработать на этих тайнах, найди нам останки Гарна. Мы будем ждать тебя здесь, и обеспечим, чтобы ниакие ожившие трупы не вырвались из этого места.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_FIND_GURN","GLOBAL",1)
AddJournalEntry(64414,QUEST)
~ EXIT
END

IF ~  AreaCheck("BD1100")
Global("BD_DOD_FIND_GURN","GLOBAL",1)
~ THEN BEGIN 34 // from:
  SAY #63652 /* ~Ты вернулся. Что ты нашёл? Какие-нибудь следы Гарна Кордхерта?~ [BD63652] */
  IF ~~ THEN REPLY #63653 /* ~Никаких. Но я продолжаю искать.~ */ GOTO 35
  IF ~  Dead("bdsemahl")
Global("bdsemahlmuerto","bd1100",1)
~ THEN REPLY #71129 /* ~Колдхерт? Нет. В следующей за этой пещере был великан. Это слишком для меня.~ */ DO ~SetGlobal("bdsemahlmuerto","bd1100",2)
~ GOTO 39
  IF ~  Dead("bdsemahl")
Global("bdsemahlmuerto","bd1100",0)
~ THEN REPLY #71130 /* ~Колдхерт? Нет. Там в пещере был великан, но он нарвался на нежить.~ */ DO ~SetGlobal("bdsemahlmuerto","bd1100",2)
~ GOTO 40
  IF ~  PartyHasItem("BDMISC44")
~ THEN REPLY #63654 /* ~Я нашёл его дневник. Гарн Колдхерт не тот человек, каким ты его считал.~ */ GOTO 42
  IF ~  Global("BD_DOD_SAW_LICH","GLOBAL",1)
Global("BD_DOD_SAW_LLOP73","LOCALS",0)
~ THEN REPLY #63655 /* ~Более того, я видел его - как он превращался в лича.~ */ GOTO 57
  IF ~  Global("BD_DOD_SAW_LICH","GLOBAL",1)
Global("BD_DOD_SAW_LLOP73","LOCALS",1)
~ THEN REPLY #63655 /* ~Более того, я видел его - как он превращался в лича.~ */ GOTO 56
  IF ~  !Global("BD_DOD_KILL_CLERICS","GLOBAL",0)
Global("BD_DOD_SAW_LLOP73","LOCALS",0)
~ THEN REPLY #63656 /* ~Гарна Колдхерта больше нет. Лич, которым он стал, предложил мне убить тебя.~ */ GOTO 57
  IF ~  !Global("BD_DOD_KILL_CLERICS","GLOBAL",0)
Global("BD_DOD_SAW_LLOP73","LOCALS",1)
~ THEN REPLY #63656 /* ~Гарна Колдхерта больше нет. Лич, которым он стал, предложил мне убить тебя.~ */ GOTO 56
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
~ THEN REPLY #63657 /* ~Я нашёл его - по крайней мере то, что от него осталось. Твой друг превратился в лича. У меня не было иного выбора, кроме как уничтожить его.~ */ GOTO 69
  IF ~  !Global("BD_DOD_KNOW_GURN","LOCALS",0)
~ THEN REPLY #63658 /* ~Кого?~ */ GOTO 36
  IF ~  Global("BD_DOD_KNOW_GURN","LOCALS",0)
~ THEN REPLY #63658 /* ~Кого?~ */ GOTO 38
END

IF ~~ THEN BEGIN 35 // from: 34.0 41.0
  SAY #63659 /* ~Я благодарю тебя за твои усилия. Дашь мне знать, если что-то измениться?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 36 // from: 34.9 41.7
  SAY #63660 /* ~Гарна Колдхерта. Это мой лучший друг последние сорок лет. Только не говори мне, что забыл, кого мы тут ищем.~ */
  IF ~~ THEN REPLY #63661 /* ~Не бойся, брат Дипвейн. Я найду твоего друга, клянусь.~ */ GOTO 37
  IF ~~ THEN REPLY #63662 /* ~А, он. Да. Нет, не видел его. Извини.~ */ GOTO 37
  IF ~  Dead("bdsemahl")
Global("bdsemahlmuerto","bd1100",1)
~ THEN REPLY #71129 /* ~Колдхерт? Нет. В следующей за этой пещере был великан. Это слишком для меня.~ */ DO ~SetGlobal("bdsemahlmuerto","bd1100",2)
~ GOTO 39
  IF ~  Dead("bdsemahl")
Global("bdsemahlmuerto","bd1100",0)
~ THEN REPLY #71130 /* ~Колдхерт? Нет. Там в пещере был великан, но он нарвался на нежить.~ */ DO ~SetGlobal("bdsemahlmuerto","bd1100",2)
~ GOTO 40
  IF ~~ THEN REPLY #63663 /* ~Я ищу вещи, которые меня интересуют, и буду продолжать это делать. Все свои мысли по этому поводу лучше держи при себе.~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0 36.1 36.4 42.2
  SAY #63664 /* ~Тогда иди отсюда и не приставай ко мне, пока не принесешь тело Гарна.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from: 34.10 41.8
  SAY #63665 /* ~Гарн Колдхерт - мой лучший друг последние сорок лет. Он погиб, чтобы спасти меня и моих товарищей. Я должен вернуться, чтобы забрать хотя бы его тело.~ */
  IF ~~ THEN REPLY #63666 /* ~Я отправлюсь в пещеры и найду твоего друга.~ */ DO ~SetGlobal("BD_DOD_KNOW_GURN","LOCALS",1)
~ GOTO 31
  IF ~  Dead("bdsemahl")
Global("bdsemahlmuerto","bd1100",1)
~ THEN REPLY #71129 /* ~Колдхерт? Нет. В следующей за этой пещере был великан. Это слишком для меня.~ */ DO ~SetGlobal("BD_DOD_KNOW_GURN","LOCALS",1)
SetGlobal("bdsemahlmuerto","bd1100",2)
~ GOTO 39
  IF ~  Dead("bdsemahl")
Global("bdsemahlmuerto","bd1100",0)
~ THEN REPLY #71130 /* ~Колдхерт? Нет. Там в пещере был великан, но он нарвался на нежить.~ */ DO ~SetGlobal("BD_DOD_KNOW_GURN","LOCALS",1)
SetGlobal("bdsemahlmuerto","bd1100",2)
~ GOTO 40
  IF ~~ THEN REPLY #63667 /* ~Найти его - то что от него осталось - будет нелегко. И чем больше ты ждешь, тем сложнее становится задача.~ */ DO ~SetGlobal("BD_DOD_KNOW_GURN","LOCALS",1)
~ GOTO 32
  IF ~~ THEN REPLY #63668 /* ~Если я найду его труп, я верну его тебе, если будет время.~ */ DO ~SetGlobal("BD_DOD_KNOW_GURN","LOCALS",1)
~ GOTO 30
END

IF ~~ THEN BEGIN 39 // from: 34.1 36.2 38.1
  SAY #71131 /* ~Что ты такое говоришь? Семал мертв? Ты, безмозглый, безбородый дурень, этот великан, которого ты убил, был одним из нас!~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 40 // from: 34.2 36.3 38.2
  SAY #71132 /* ~Так Семал погиб? Арх! Он заслуживал лучшего, бедный, слабоумный дурачок.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 39.0 40.0
  SAY #71133 /* ~Ладно, ладно, просто... просто держи себя в руках, Аучлин. Семал мертв, и ничего с этим не поделаешь... <CHARNAME>,скажи мне, выдел ли ты какие-нибудь следы Гарна Колдхерта?~ */
  IF ~~ THEN REPLY #63653 /* ~Никаких. Но я продолжаю искать.~ */ GOTO 35
  IF ~  PartyHasItem("BDMISC44")
~ THEN REPLY #63654 /* ~Я нашёл его дневник. Гарн Колдхерт не тот человек, каким ты его считал.~ */ GOTO 42
  IF ~  Global("BD_DOD_SAW_LICH","GLOBAL",1)
Global("BD_DOD_SAW_LLOP73","LOCALS",0)
~ THEN REPLY #63655 /* ~Более того, я видел его - как он превращался в лича.~ */ GOTO 57
  IF ~  Global("BD_DOD_SAW_LICH","GLOBAL",1)
Global("BD_DOD_SAW_LLOP73","LOCALS",1)
~ THEN REPLY #63655 /* ~Более того, я видел его - как он превращался в лича.~ */ GOTO 56
  IF ~  !Global("BD_DOD_KILL_CLERICS","GLOBAL",0)
Global("BD_DOD_SAW_LLOP73","LOCALS",0)
~ THEN REPLY #63656 /* ~Гарна Колдхерта больше нет. Лич, которым он стал, предложил мне убить тебя.~ */ GOTO 57
  IF ~  !Global("BD_DOD_KILL_CLERICS","GLOBAL",0)
Global("BD_DOD_SAW_LLOP73","LOCALS",1)
~ THEN REPLY #63656 /* ~Гарна Колдхерта больше нет. Лич, которым он стал, предложил мне убить тебя.~ */ GOTO 56
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
~ THEN REPLY #63657 /* ~Я нашёл его - по крайней мере то, что от него осталось. Твой друг превратился в лича. У меня не было иного выбора, кроме как уничтожить его.~ */ GOTO 69
  IF ~  !Global("BD_DOD_KNOW_GURN","LOCALS",0)
~ THEN REPLY #63658 /* ~Кого?~ */ GOTO 36
  IF ~  Global("BD_DOD_KNOW_GURN","LOCALS",0)
~ THEN REPLY #63658 /* ~Кого?~ */ GOTO 38
END

IF ~~ THEN BEGIN 42 // from: 34.3 41.1
  SAY #63669 /* ~Что ты такое говоришь, тупоголовый болван?~ */
  IF ~  Global("BD_DOD_SAW_LICH","GLOBAL",0)
~ THEN REPLY #63670 /* ~Гарн манипулировал тобой, обманом заставил прийти сюда ради собственной выгоды.~ */ GOTO 43
  IF ~  Global("BD_DOD_SAW_LICH","GLOBAL",1)
~ THEN REPLY #64545 /* ~Здесь нет святой руды. Гарн заманил тебя сюда. Он хотел только силы для себя и стал личем, чтобы достичь её.~ */ GOTO 57
  IF ~~ THEN REPLY #63671 /* ~Ничего. Совсем ничего.~ */ GOTO 37
  IF ~  Global("BD_DOD_SAW_LICH","GLOBAL",0)
~ THEN REPLY #63672 /* ~Ты думал, что служишь своему богу? Глупец. Ты служил только Гарну Колдхерту. Он использовал тебя.~ */ GOTO 43
  IF ~  Global("BD_DOD_SAW_LICH","GLOBAL",1)
~ THEN REPLY #64546 /* ~Ты думаешь, что служил Думатиону? Дурак. Ты не служил никому, кроме Гарна Колдхерта. Он использовал тебя, чтобы стать личем и бросить.~ */ GOTO 57
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.3
  SAY #63673 /* ~Гарн Колдхерт был хорошим дварфом, одним из лучших! Я не позволю тебе так о нем говорить!~ */
  IF ~  PartyHasItem("BDMISC44")
~ THEN REPLY #63674 /* ~Почитай его дневник. Ты увидишь, что я говорю правду.~ */ DO ~TakePartyItem("BDMISC44")
DestroyItem("BDMISC44")
~ GOTO 48
  IF ~~ THEN REPLY #63675 /* ~Я говорю о нем, да и о ком угодно, то, что думаю.~ */ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.1
  SAY #63676 /* ~Тогда давай посмотрим на этот «дневник». Собственные записи Гарна покажут нам, где правда. ~ */
  IF ~~ THEN REPLY #63677 /* ~Вот, держи.~ */ DO ~TakePartyItem("BDMISC44")
DestroyItem("BDMISC44")
~ GOTO 48
  IF ~  !Race(Player1,DWARF)
~ THEN REPLY #63678 /* ~Тебе придется поверить мне на слово.~ */ GOTO 45
  IF ~  Race(Player1,DWARF)
~ THEN REPLY #63678 /* ~Тебе придется поверить мне на слово.~ */ GOTO 47
END

IF ~~ THEN BEGIN 45 // from: 44.1 47.1
  SAY #63679 /* ~Ты позоришь имя моего друга и хочешь, чтобы я поверил тебе на слово? Нет, нет, так не пойдет. Я прочитаю этот дневник так или иначе. Защищайся!~ */
  IF ~  !Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
~ THEN EXTERN ~BDSEMAHL~ 0
  IF ~  OR(2)
Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
~ THEN DO ~AddJournalEntry(64415,INFO)
Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 46 // from:
  SAY #64531 /* ~Ох, Семал, бедная ты чёртова зверушка. Я не хочу в это верить, но ты ведь не лжёшь, да? По крайней мере убедительно...~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",1)
AddJournalEntry(64416,INFO)
~ GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 44.2 72.2
  SAY #63680 /* ~Если бы ты не был дварфом, я бы раздавил твой череп, как яйцо! Отдай дневник, пока я не забыл, что у нас общая кровь.~ */
  IF ~~ THEN REPLY #63681 /* ~Вот, держи. Посмотри на доказательства предательства Колдхерта, написанные его же рукой.~ */ DO ~TakePartyItem("BDMISC44")
DestroyItem("BDMISC44")
~ GOTO 48
  IF ~~ THEN REPLY #63682 /* ~Если ты не придержишь язык, вскоре прольется твоя кровь.~ */ GOTO 45
END

IF ~~ THEN BEGIN 48 // from: 43.0 44.0 46.0 47.0
  SAY #63683 /* ~О нет, нет, нет, нееееет... Этого не может быть! Колдхерт, ты мерзкий ублюдок, так ты мог со мной так поступить?~ */
  IF ~~ THEN REPLY #63684 /* ~Он последователь Аббатора. Ты и твои товарищи должны были стать жертвой его алчности.~ */ DO ~SetGlobal("BD_DOD_SAW_LLOP73","LOCALS",1)
AddJournalEntry(64415,INFO)
~ GOTO 49
  IF ~~ THEN REPLY #63685 /* ~Я спрошу у него, когда увижу.~ */ DO ~SetGlobal("BD_DOD_SAW_LLOP73","LOCALS",1)
AddJournalEntry(64415,INFO)
~ GOTO 51
  IF ~~ THEN REPLY #63686 /* ~Ты был слаб. Он воспользовался этой слабостью.~ */ DO ~SetGlobal("BD_DOD_SAW_LLOP73","LOCALS",1)
AddJournalEntry(64415,INFO)
~ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0 48.2
  SAY #63687 /* ~А теперь он изменится, отбросит свою смертную жизнь и станет личем! Этого не может быть! Не может!~ */
  IF ~~ THEN REPLY #63688 /* ~Не станет. Я позабочусь об этом.~ */ GOTO 51
  IF ~~ THEN REPLY #63689 /* ~Станет, если я не остановлю его. Я хочу 500 золотых и любые сокровище, которые найду в пещерах и вокруг них. Договорились?~ */ GOTO 50
  IF ~~ THEN REPLY #63690 /* ~Станет. Если ещё не стал. Прими этот факт и двигайся дальше.~ */ GOTO 55
END

IF ~~ THEN BEGIN 50 // from: 49.1 67.0 67.1
  SAY #63691 /* ~Да, да. Что хочешь, лишь бы увидеть этого лжеборода мертвым. Вот, держи. Это понадобится тебе в бою с личем.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_FIND_GURN","GLOBAL",2)
~ GOTO 52
END

IF ~~ THEN BEGIN 51 // from: 48.1 49.0 63.0
  SAY #63692 /* ~Я недостаточно силен, чтобы встретиться с ним как со смертным, а уж тем более как с нежитью. Но ты, возможно, сможешь его сразить, особенно здесь.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_FIND_GURN","GLOBAL",2)
~ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 50.0 51.0
  SAY #63693 /* ~Мы называем это Раскрытый Секрет. Его свет ослепляет и жжет всех неживых созданий. Это может помочь тебе победить лича, но не трать понапрасну, эффект не долог.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDMISC47",Player1,3,0,0)
AddJournalEntry(64422,QUEST)
~ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #64753 /* ~Если не получится, принеси его назад - я могу заставить его работать ещё раз или два, прежде чем сила Секрета иссякнет.~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #63694 /* ~Теперь иди, найди Колдхерта и убей предателя, пока он не достиг своих целей!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from: 49.2 67.2
  SAY #63695 /* ~Двигайся дальше, ты говоришь. Да, я буду двигаться дальше. Когда я восстановлю силы, я пойду в эти пещеры и то, что осталось от Колдхерта, встретится с возмездием Дипвейна. Если не хочешь помочь, проваливай. Мне нужно отдохнуть и собраться перед грядущей битвой, а твоя рожа меня бесит.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 56 // from: 34.5 34.7 41.3 41.5
  SAY #64527 /* ~Он лич, да? Даже зная то, что мы знаем, не хочу в это верить. Но, но, но, но...~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 57 // from: 34.4 34.6 41.2 41.4 42.1 42.4
  SAY #63696 /* ~Колдхерт — лич? Ты лжешь, наглая ложь! ~ */
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
!Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
~ THEN REPLY #63697 /* ~Пусть боги поразят меня, если я лгу. Колдхерт не твой друг, он пришел сюда, чтобы стать личем, и преуспел.~ */ DO ~SetGlobal("BD_DOD_ADD_ENTRY_64417","MYAREA",1)
~ EXTERN ~BDSEMAHL~ 1
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
CheckStatGT(Player1,9,CHR)
OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",1)
~ THEN REPLY #63697 /* ~Пусть боги поразят меня, если я лгу. Колдхерт не твой друг, он пришел сюда, чтобы стать личем, и преуспел.~ */ GOTO 63
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
!CheckStatGT(Player1,9,CHR)
OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",1)
~ THEN REPLY #63697 /* ~Пусть боги поразят меня, если я лгу. Колдхерт не твой друг, он пришел сюда, чтобы стать личем, и преуспел.~ */ GOTO 65
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
CheckStatGT(Player1,9,CHR)
~ THEN REPLY #64547 /* ~Пусть боги покарают меня, если так. Колдхерт пришёл сюда, чтобы превратиться в лича. Он преуспел. У меня не было выбора, кроме как уничтожить его.~ */ GOTO 63
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
!CheckStatGT(Player1,9,CHR)
~ THEN REPLY #64547 /* ~Пусть боги покарают меня, если так. Колдхерт пришёл сюда, чтобы превратиться в лича. Он преуспел. У меня не было выбора, кроме как уничтожить его.~ */ GOTO 62
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
PartyHasItem("BDMISC44")
~ THEN REPLY #64548 /* ~Я нашёл его дневник - он ясно показывает его намерения.~ */ GOTO 58
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
PartyHasItem("BDMISC44")
~ THEN REPLY #64549 /* ~Я нашёл его дневник - он ясно показывает его намерения. Говорю тебе, у меня не было выбора, кроме как уничтожить его.~ */ GOTO 72
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
Alignment(Player1,MASK_GOOD)
OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
!Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
~ THEN REPLY #63698 /* ~Как один человек верит другому, я клянусь, что мои слова правдивы.~ */ EXTERN ~BDSEMAHL~ 1
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
Alignment(Player1,MASK_GOOD)
OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",1)
~ THEN REPLY #63698 /* ~Как один человек верит другому, я клянусь, что мои слова правдивы.~ */ GOTO 63
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
Alignment(Player1,MASK_GOOD)
OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
!Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
~ THEN REPLY #64550 /* ~Как человек человеку, я клянусь, что говорю правду. Колдхерт стал личем. Он должен был быть уничтожен.~ */ EXTERN ~BDSEMAHL~ 2
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
Alignment(Player1,MASK_GOOD)
OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",1)
~ THEN REPLY #64550 /* ~Как человек человеку, я клянусь, что говорю правду. Колдхерт стал личем. Он должен был быть уничтожен.~ */ GOTO 62
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
Race(Player1,DWARF)
!Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
~ THEN REPLY #63699 /* ~Говорю тебе как дворф дворфу, Дипвейн, Колдхерта, которого ты знал, больше нет.~ */ EXTERN ~BDSEMAHL~ 1
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
Race(Player1,DWARF)
OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",1)
~ THEN REPLY #63699 /* ~Говорю тебе как дворф дворфу, Дипвейн, Колдхерта, которого ты знал, больше нет.~ */ GOTO 63
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
Race(Player1,DWARF)
!Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
~ THEN REPLY #64551 /* ~Как дворф дворфу, Дипвейн, я говорю тебе, Колдхерт был личем. Я должен был его уничтожить.~ */ EXTERN ~BDSEMAHL~ 2
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
Race(Player1,DWARF)
OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",1)
~ THEN REPLY #64551 /* ~Как дворф дворфу, Дипвейн, я говорю тебе, Колдхерт был личем. Я должен был его уничтожить.~ */ GOTO 77
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
!Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
~ THEN REPLY #63700 /* ~Веришь или нет, мне плевать. Но будь я на твоем месте, я бы молился, чтобы больше никогда не увидеть твоего друга Колдхерта.~ */ EXTERN ~BDSEMAHL~ 1
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",1)
~ THEN REPLY #63700 /* ~Веришь или нет, мне плевать. Но будь я на твоем месте, я бы молился, чтобы больше никогда не увидеть твоего друга Колдхерта.~ */ GOTO 66
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
!Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
~ THEN REPLY #64552 /* ~Веришь ты мне или нет, меня не волнует. Лич Колдхерт был уничтожен. Бесплатно.~ */ EXTERN ~BDSEMAHL~ 2
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",1)
~ THEN REPLY #64552 /* ~Веришь ты мне или нет, меня не волнует. Лич Колдхерт был уничтожен. Бесплатно.~ */ GOTO 62
  IF ~  Global("BD_DOD_KILL_CLERICS","GLOBAL",1)
~ THEN REPLY #63701 /* ~Через пару секунд ты умрешь, так что твое мнение обо мне не имеет большого значения.~ */ DO ~Enemy()
Shout(ASSIST)
~ GOTO 68
END

IF ~~ THEN BEGIN 58 // from: 57.5
  SAY #64553 /* ~Тогда дай посмотреть этот «дневник». Собственные слова Гарна скажут правду.~ */
  IF ~~ THEN REPLY #64554 /* ~Вот, возьми.~ */ DO ~TakePartyItem("BDMISC44")
DestroyItem("BDMISC44")
~ GOTO 60
  IF ~  Race(Player1,DWARF)
~ THEN REPLY #64555 /* ~Тебе придётся поверить мне на слово.~ */ GOTO 59
  IF ~  !Race(Player1,DWARF)
~ THEN REPLY #64555 /* ~Тебе придётся поверить мне на слово.~ */ GOTO 61
END

IF ~~ THEN BEGIN 59 // from: 58.1
  SAY #64556 /* ~Если б ты не был дварфом, я раздавил бы твой череп, как яичную скорлупу. Давай дневник, пока я не забыл, что мы с тобой одной крови.~ */
  IF ~~ THEN REPLY #64557 /* ~Тогда на. Вот доказательство вероломного предательства Колдхерта, написанные его собственной рукой.~ */ DO ~TakePartyItem("BDMISC44")
DestroyItem("BDMISC44")
~ GOTO 60
  IF ~~ THEN REPLY #64558 /* ~Скоро ты прольёшь кровь, если не придержишь свой язык.~ */ GOTO 75
END

IF ~~ THEN BEGIN 60 // from: 58.0 59.0
  SAY #64559 /* ~О, нет, нет, не-е-т... Этого не может быть! Колдхерт, ты негодяй, предатель, как ты мог так поступить со мной?~ */
  IF ~~ THEN GOTO 67
END

IF ~~ THEN BEGIN 61 // from: 58.2
  SAY #64560 /* ~Ты порочишь имя моего друга и хочешь, чтобы я поверил на слово? Нет, не бывать такому. Я прочитаю этот дневник так или иначе. Защищайся!~ */
  IF ~  Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
~ THEN EXTERN ~BDSEMAHL~ 2
  IF ~  OR(2)
Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 62 // from: 57.4 57.10 57.18
  SAY #64561 /* ~Ты порочишь имя моего друга и говоришь, что он умер как дешёвка? Ты предательский злодей, умри во имя Гарна Колдхерта!~ */
  IF ~  Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
~ THEN EXTERN ~BDSEMAHL~ 2
  IF ~  OR(2)
Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 63 // from: 56.0 57.1 57.3 57.8 57.12
  SAY #63702 /* ~Забери мои глаза Думатойн, если ты не говоришь правду. Колдхерт предал меня...~ */
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
~ THEN REPLY #63703 /* ~Физически, духовно и эмоционально ты не в состоянии встретиться лицом к лицу со своим другом. Останься здесь. Я постараюсь разобраться с ним.~ */ GOTO 51
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
~ THEN REPLY #64562 /* ~И заплатил за своё предательство. Я его уничтожил.~ */ GOTO 79
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
~ THEN REPLY #63704 /* ~Личи случаются.~ */ GOTO 67
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
~ THEN REPLY #63705 /* ~Предательство стало возможным из-за твоей собственной беспечности.~ */ GOTO 67
  IF ~  Global("BD_DOD_KILL_CLERICS","GLOBAL",1)
~ THEN REPLY #63706 /* ~Именно так. И неоднократно. И я - орудие его последнего предательства. Готовься к смерти.~ */ DO ~SetGlobal("BD_DOD_ADD_ENTRY_64417","MYAREA",0)
~ GOTO 68
END

IF ~~ THEN BEGIN 64 // from:
  SAY #64528 /* ~Ох, Семал, бедная ты чёртова зверушка. Я не хочу в это верить, но ты ведь не лжёшь, да? По крайней мере убедительно. Ладно, тогда. Ты, <CHARNAME>...~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_ADD_ENTRY_64418","MYAREA",1)
~ GOTO 67
END

IF ~~ THEN BEGIN 65 // from: 57.2
  SAY #63707 /* ~У богов не будет шанса поразить тебя, я сделаю это раньше, ты, предательский лжец! Во имя Гарна Колдхерта, умри!~ */
  IF ~~ THEN DO ~AddJournalEntry(64415,INFO)
Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 66 // from: 57.16
  SAY #63708 /* ~И лучше молись, чтобы не встретить меня вновь. Еще день отдыха, и я бы выбил тебе зубы за неуважение к моему другу!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from: 60.0 63.2 63.3 64.0
  SAY #63709 /* ~Ты должен помочь мне. Хоть он и предал меня, я не могу драться с Колдхертом. Он ... БЫЛ... моим старейшим другом...~ */
  IF ~~ THEN REPLY #63710 /* ~Друг не должен убивать друга, даже при таких темных обстоятельствах. Оставайся здесь. Я разберусь с Колдхертом - личем.~ */ GOTO 50
  IF ~~ THEN REPLY #63711 /* ~Я разберусь с проблемой - за плату. 1,000 золотых, когда дело будет сделано. Идет?~ */ GOTO 50
  IF ~~ THEN REPLY #63712 /* ~Если тебе не хватает храбрости встретиться с Колдхертом даже после того, что он сделал, убирайся из этого места. Двигайся дальше по жизни.~ */ DO ~SetGlobal("BD_DOD_ADD_ENTRY_64418","MYAREA",0)
~ GOTO 55
  IF ~  Global("BD_DOD_KILL_CLERICS","GLOBAL",1)
~ THEN REPLY #63713 /* ~Тебе не нужно сражаться с ним... ты умрёшь от моих рук задолго до его прихода.~ */ DO ~SetGlobal("BD_DOD_ADD_ENTRY_64418","MYAREA",0)
~ GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 57.19 63.4 67.3
  SAY #63714 /* ~Ты думаешь, нам хватит стали, чтобы убить слугу Хранителя? Что же, готовь всё, что у тебя есть. Давай покончим с этим раз и навсегда!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 69 // from: 34.8 41.6
  SAY #63715 /* ~Колдхерт лич! Проваливай отсюда! Ты лжешь!~ */
  IF ~  Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
!Dead("BDSEMAHL")
!Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
~ THEN REPLY #63716 /* ~Мне очень жаль, брат Дипвейн. Нет ничего, чего бы я не сделал ради его спасения - но спасать уже нечего. Он предал тебя, просто и легко.~ */ EXTERN ~BDSEMAHL~ 2
  IF ~  OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
CheckStatGT(Player1,11,CHR)
~ THEN REPLY #63716 /* ~Мне очень жаль, брат Дипвейн. Нет ничего, чего бы я не сделал ради его спасения - но спасать уже нечего. Он предал тебя, просто и легко.~ */ GOTO 77
  IF ~  OR(3)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
Global("BD_DOD_SAW_SEMAHL_INTERJECT","LOCALS",0)
!CheckStatGT(Player1,11,CHR)
~ THEN REPLY #63716 /* ~Мне очень жаль, брат Дипвейн. Нет ничего, чего бы я не сделал ради его спасения - но спасать уже нечего. Он предал тебя, просто и легко.~ */ GOTO 70
  IF ~  PartyHasItem("BDMISC44")
~ THEN REPLY #64563 /* ~Если не веришь мне, можешь увидеть признание, написанное его собственной рукой в его дневнике.~ */ GOTO 72
  IF ~  Alignment(Player1,MASK_GOOD)
OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
!Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
~ THEN REPLY #63717 /* ~Как один верующий другому, я клянусь, что сказанное мной - правда.~ */ EXTERN ~BDSEMAHL~ 2
  IF ~  Alignment(Player1,MASK_GOOD)
OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
OR(2)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
~ THEN REPLY #63717 /* ~Как один верующий другому, я клянусь, что сказанное мной - правда.~ */ GOTO 77
  IF ~  Race(Player1,DWARF)
!Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
~ THEN REPLY #63718 /* ~Как дварф дварфу говорю тебе, Дипвейн, Колдхерта, которого ты знал, больше нет.~ */ EXTERN ~BDSEMAHL~ 2
  IF ~  Race(Player1,DWARF)
OR(2)
Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
~ THEN REPLY #63718 /* ~Как дварф дварфу говорю тебе, Дипвейн, Колдхерта, которого ты знал, больше нет.~ */ GOTO 77
  IF ~  !Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
~ THEN REPLY #63719 /* ~Посмотри сам. Я нашел это на его останках.~ */ EXTERN ~BDSEMAHL~ 2
  IF ~  OR(2)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
~ THEN REPLY #63719 /* ~Посмотри сам. Я нашел это на его останках.~ */ GOTO 76
  IF ~  !Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
~ THEN REPLY #63720 /* ~Следи за языком, если не хочешь увидеть его за пределами своего рта.~ */ EXTERN ~BDSEMAHL~ 2
  IF ~  OR(2)
Dead("BDSEMAHL")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
~ THEN REPLY #63720 /* ~Следи за языком, если не хочешь увидеть его за пределами своего рта.~ */ GOTO 71
END

IF ~~ THEN BEGIN 70 // from: 69.2
  SAY #64564 /* ~Ты клевещешь на моего лучшего друга, подлый предатель! Умри во имя Гарна Колдхерта!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 71 // from: 69.11
  SAY #63721 /* ~Ты изливаешь на меня ложь о моём друге, а потом требуешь от МЕНЯ придержать язык? Думаешь, у тебя хватит стали встать против меня, мальчишка? Тогда посмотрим, на что ты способен!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 72 // from: 57.6 69.3
  SAY #64553 /* ~Тогда дай посмотреть этот «дневник». Собственные слова Гарна скажут правду.~ */
  IF ~~ THEN REPLY #64554 /* ~Вот, возьми.~ */ DO ~TakePartyItem("BDMISC44")
DestroyItem("BDMISC44")
~ GOTO 74
  IF ~  Race(Player1,DWARF)
~ THEN REPLY #64555 /* ~Тебе придётся поверить мне на слово.~ */ GOTO 75
  IF ~  !Race(Player1,DWARF)
~ THEN REPLY #64555 /* ~Тебе придётся поверить мне на слово.~ */ GOTO 47
END

IF ~~ THEN BEGIN 73 // from:
  SAY #64556 /* ~Если б ты не был дварфом, я раздавил бы твой череп, как яичную скорлупу. Давай дневник, пока я не забыл, что мы с тобой одной крови.~ */
  IF ~~ THEN REPLY #64557 /* ~Тогда на. Вот доказательство вероломного предательства Колдхерта, написанные его собственной рукой.~ */ DO ~TakePartyItem("BDMISC44")
DestroyItem("BDMISC44")
~ GOTO 74
  IF ~~ THEN REPLY #64558 /* ~Скоро ты прольёшь кровь, если не придержишь свой язык.~ */ GOTO 75
END

IF ~~ THEN BEGIN 74 // from: 72.0 73.0
  SAY #64559 /* ~О, нет, нет, не-е-т... Этого не может быть! Колдхерт, ты негодяй, предатель, как ты мог так поступить со мной?~ */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 75 // from: 59.1 72.1 73.1
  SAY #64560 /* ~Ты порочишь имя моего друга и хочешь, чтобы я поверил на слово? Нет, не бывать такому. Я прочитаю этот дневник так или иначе. Защищайся!~ */
  IF ~  OR(2)
Dead("bdsemahl")
Global("BD_DOD_SAVED_SEMAHL","GLOBAL",0)
~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
  IF ~  Global("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
~ THEN EXTERN ~BDSEMAHL~ 2
END

IF ~~ THEN BEGIN 76 // from: 69.9
  SAY #63722 /* ~Это ничего не доказывает, но он мертв, скорее всего, от твоей руки. Если бы у меня была сила, я бы убил тебя ДВАЖДЫ, первый раз за оскорбление моего друга, а второй раз за его убийство, вероломный навозный жук!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 77 // from: 57.14 69.1 69.5 69.7 74.0
  SAY #63723 /* ~Думатойн сохрани мои секреты. Ты ведь говоришь правду, не так ли? Этот проклятый лжец Колдхерт предал меня...~ */
  IF ~~ THEN REPLY #63724 /* ~Жаль что тебе пришлось узнать это таким образом.~ */ GOTO 79
  IF ~~ THEN REPLY #63725 /* ~Это может случиться и с лучшими из нас. Это почти всегда происходит с лучшими из нас - худшие не будут доверять, чтобы быть преданными в первую очередь.~ */ GOTO 79
  IF ~~ THEN REPLY #63726 /* ~Доверься кому-то - будешь разочарован.~ */ GOTO 79
END

IF ~~ THEN BEGIN 78 // from:
  SAY #63728 /* ~Семал? Что ты такое говоришь?~ */
  IF ~~ THEN EXTERN ~BDSEMAHL~ 3
END

IF ~~ THEN BEGIN 79 // from: 63.1 77.0 77.1 77.2
  SAY #63730 /* ~Лучше знать правду, чем жить в неведении. Последователи Думатойна знают цену тайн, и Колдхерт хранил свои тайны хорошо. Ты оказал мне добрую услугу. Вот, возьми это, пожалуйста. Я останусь здесь и очищу это место от скверны, а потом...~ */
  IF ~~ THEN DO ~GiveItem("BDHELM09",LastTalkedToBy)
GiveItemCreate("RESTORE",LastTalkedToBy,1,0,0)
SetGlobal("BD_DOD_FIND_GURN","GLOBAL",3)
~ GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 79.0 92.0
  SAY #63731 /* ~...Я не знаю что будет потом.~ */
  IF ~~ THEN REPLY #63732 /* ~Нам бы пригодились умелые бойцы на нашей стороне, когда мы встретимся с освободителями в Драконьем Копье.~ */ DO ~AddJournalEntry(67500,QUEST_DONE)
AddJournalEntry(64419,INFO)
~ GOTO 81
  IF ~~ THEN REPLY #63733 /* ~Если тебе нужно куда-то выплеснуть разочарование, я знаю кое-кого достойного твоей ярости - Сияющую Леди.~ */ DO ~AddJournalEntry(67500,QUEST_DONE)
AddJournalEntry(64419,INFO)
~ GOTO 81
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #63734 /* ~Не ищи у меня ответов. У меня их нет.~ */ DO ~AddJournalEntry(67500,QUEST_DONE)
AddJournalEntry(64669,INFO)
~ EXTERN ~BDCORWIJ~ 329
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #63734 /* ~Не ищи у меня ответов. У меня их нет.~ */ DO ~AddJournalEntry(67500,QUEST_DONE)
AddJournalEntry(64670,INFO)
~ GOTO 82
END

IF ~~ THEN BEGIN 81 // from: 80.0 80.1
  SAY #63735 /* ~В этом есть смысл. Хорошо. Когда мы закончим здесь, я направлюсь в Драконье Копьё. А до того, <PRO_BROTHERSISTER>, держи топор наготове.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
SetGlobal("bd_deepvein_troops","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 82 // from: 80.3
  SAY #63737 /* ~Справедливо. Не могу просить ничего большего. А сейчас оставь меня, чтобы я мог помянуть тех, кого мы потеряли. Топор наготове, мой друг. Топор наготове.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ EXIT
END

IF ~  Global("BD_DOD_FIND_GURN","GLOBAL",0)
~ THEN BEGIN 83 // from:
  SAY #63738 /* ~О, ты вернулся вновь, не так ли?~ [BD63738] */
  IF ~~ THEN REPLY #63739 /* ~Я хотел бы узнать, как ты попал в это место.~ */ GOTO 17
  IF ~~ THEN REPLY #63740 /* ~И ты всё ещё здесь.~ */ GOTO 84
  IF ~~ THEN REPLY #63741 /* ~Да. А теперь я вновь ухожу.~ */ GOTO 87
END

IF ~~ THEN BEGIN 84 // from: 83.1
  SAY #63742 /* ~Я никуда не уйду, пока не очищу это темное место и не найду останки Гарна Колдхерта.~ */
  IF ~~ THEN REPLY #63743 /* ~Кого?~ */ GOTO 85
  IF ~~ THEN REPLY #63744 /* ~Понятно. Что же, если я найду его тело, я могу вернуть его тебе - если это будет стоить усилий.~ */ GOTO 86
END

IF ~~ THEN BEGIN 85 // from: 84.0
  SAY #63745 /* ~Гарна Колдхерта, моего старейшего и ближайшего друга. Он принес себя в жертву ради спасения меня и моих парней. Я не вернусь, пока не найду его тело.~ */
  IF ~~ THEN REPLY #63746 /* ~Ни один дворф чести, и ни один мужчина чести не позволит тебе делать это в одиночку. Я отправлюсь в пещеры и найду Гарна для тебя.~ */ GOTO 86
  IF ~~ THEN REPLY #63747 /* ~Сколько останки Гарна стоят для тебя? 500 золотых?~ */ GOTO 88
  IF ~~ THEN REPLY #63748 /* ~Желаю удачи. Она тебе понадобится.~ */ GOTO 87
END

IF ~~ THEN BEGIN 86 // from: 84.1 85.0 88.0
  SAY #63749 /* ~Так ты пойдешь в пещеры? Удачи тебе, она понадобится в этой дыре. Если найдешь тело Гарна, принеси его мне - я в долгу не останусь. А пока держи топор наготове.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_FIND_GURN","GLOBAL",1)
AddJournalEntry(64421,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 87 // from: 83.2 85.2 90.2
  SAY #63750 /* ~Тогда проваливай петуниевая собачья отрыжка!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 88 // from: 85.1
  SAY #63751 /* ~Я готов дать тебе столько, если ты избавишь меня от нужды идти глубже в пещеры и лизать гланды Преисподней.~ */
  IF ~~ THEN GOTO 86
END

IF ~  Global("BD_DOD_FIND_GURN","GLOBAL",2)
~ THEN BEGIN 89 // from:
  SAY #63752 /* ~<CHARNAME>, ты вернулся. Колдхерт мертв? Скажи, что ты сорвал башку этого ублюдка с плеч!~ [BD63752] */
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
~ THEN REPLY #63753 /* ~Колдхерта больше нет.~ */ GOTO 92
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",0)
~ THEN REPLY #63754 /* ~Если бы я мог.~ */ GOTO 91
  IF ~  !Race(Player1,DWARF)
!Race(Player1,HALFLING)
!Race(Player1,GNOME)
~ THEN REPLY #63755 /* ~Не хочу этого делать. Последний раз, когда я пытался оторвать дварфу голову, я повредил спину. Не мог двигаться пару недель.~ */ GOTO 90
  IF ~  GlobalLT("BD_DOD_NUM_TIMES_CHARGED_SECRET","LOCALS",2)
PartyHasItem("BDMISX47")
~ THEN REPLY #64754 /* ~Раскрытый Секрет потерял свою силу. Можешь ли ты снова заставить его работать?~ */ DO ~TakePartyItem("BDMISX47")
GiveItemCreate("BDMISC47",Player1,3,0,0)
IncrementGlobal("BD_DOD_NUM_TIMES_CHARGED_SECRET","LOCALS",1)
~ GOTO 93
  IF ~  !GlobalLT("BD_DOD_NUM_TIMES_CHARGED_SECRET","LOCALS",2)
PartyHasItem("BDMISX47")
~ THEN REPLY #64754 /* ~Раскрытый Секрет потерял свою силу. Можешь ли ты снова заставить его работать?~ */ GOTO 94
  IF ~~ THEN REPLY #63756 /* ~Следи за своим тоном, Дипвейн. Когда с Колдхертом будет покончено, я дам тебе знать.~ */ GOTO 91
END

IF ~~ THEN BEGIN 90 // from: 89.2
  SAY #63757 /* ~Оставь свои шуточки для приёмов, ты, мерзкий плешивец! Ты прикончил Колдхерта или нет?~ */
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
~ THEN REPLY #63758 /* ~Колдхерт больше не отравляет Торил. Я уничтожил его.~ */ GOTO 92
  IF ~~ THEN REPLY #63759 /* ~Ещё нет. Но собираюсь.~ */ GOTO 91
  IF ~~ THEN REPLY #63760 /* ~Твои требования утомляют меня, Дипвейн. Придержи язык, пока я не занялся вместо Колдхерта тобой.~ */ GOTO 87
END

IF ~~ THEN BEGIN 91 // from: 89.1 89.5 90.1 93.2 93.3 94.1 94.2
  SAY #63761 /* ~Ну так поторопись! Я не вынесу, что этот предательский анкег ходит по этому миру ещё секунду! Я дал тебе Раскрытый Секрет! Найти лича и используй чёртову вещицу!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 92 // from: 89.0 90.0 93.0 93.1 94.0
  SAY #63762 /* ~Он повернулся спиной ко мне и к великому Думатойну. За это и поплатился. Ты оказал<PRO_HIMHER> мне добрую услугу и не прогадал<PRO_HIMHER>, <CHARNAME>. Вот, возьми это, пожалуйста. Я останусь здесь и очищу это место от нечестивых существ, а потом...~ */
  IF ~~ THEN DO ~GiveItem("BDHELM09",LastTalkedToBy)
GiveItemCreate("RESTORE",LastTalkedToBy,1,0,0)
SetGlobal("BD_DOD_FIND_GURN","GLOBAL",3)
~ GOTO 80
END

IF ~~ THEN BEGIN 93 // from: 89.3
  SAY #64755 /* ~Да, я могу. Позволь мне взглянуть, вот и всё. А теперь скажи, какие новости о дохлом проклятом Колдхарде?~ */
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
~ THEN REPLY #64756 /* ~Лича Колдхерта больше нет.~ */ GOTO 92
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
~ THEN REPLY #64757 /* ~Колдхерт мёртв. Стал ещё мертвее, чем раньше, и это кое о чём говорит. Он расплатился сполна за свою подлость.~ */ GOTO 92
  IF ~~ THEN REPLY #64758 /* ~Ничего такого, что ты не слышал раньше.~ */ GOTO 91
  IF ~~ THEN REPLY #64759 /* ~Когда я его уничтожу, я дам тебе знать. А пока дай мне делать свою работу.~ */ GOTO 91
END

IF ~~ THEN BEGIN 94 // from: 89.4
  SAY #64760 /* ~Что, ОПЯТЬ? Нет-нет-нет. Я дал Раскрытый Секрет, ты ушёл, потратил зря. Пожалуйста, скажи, что ты, хотя бы, уложил сына дохлой гусеницы Колдхерта.~ */
  IF ~  Global("BD_DOD_COLDH_DEFEATED","GLOBAL",1)
~ THEN REPLY #64761 /* ~Колдхерт больше не отравляет Торил. Я его уничтожил.~ */ GOTO 92
  IF ~~ THEN REPLY #64762 /* ~Ещё нет. Но не сомневайся, я это сделаю.~ */ GOTO 91
  IF ~~ THEN REPLY #64763 /* ~Когда я его уничтожу, я дам тебе знать. А пока позволь мне делать свою работу.~ */ GOTO 91
END

IF ~  Global("BD_DOD_FIND_GURN","GLOBAL",3)
Global("BD_DOD_STOP_BOTHERING","LOCALS",0)
~ THEN BEGIN 95 // from:
  SAY #64940 /* ~А? Что тебе нужно, ты бесстрашный овод, да?~ [BD64940] */
  IF ~~ THEN REPLY #64941 /* ~Как проходит освящение ямы ужасов Колдхерта?~ */ GOTO 96
  IF ~~ THEN REPLY #64942 /* ~Не мог бы ты помочь мне с исцелением?~ */ GOTO 97
  IF ~~ THEN REPLY #64943 /* ~Мне ни от кого ничего не нужно. А даже если бы и было, только не от тебя.~ */ GOTO 98
END

IF ~~ THEN BEGIN 96 // from: 95.0
  SAY #64944 /* ~Было бы намного быстрее, если бы я не отвечал на глупые вопросы, вот что я тебе скажу. А теперь, если ты меня извинишь, многое ещё надо сделать. Выше топоры!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 97 // from: 95.1
  SAY #64945 /* ~Я мог бы. Я могу это, да. Чего ты хочешь?~ */
  IF ~~ THEN DO ~StartStore("bddeep",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 98 // from: 95.2
  SAY #64946 /* ~Тогда иди своей дорогой и перестань меня беспокоить, потаскушье занудство! Я работаю.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_STOP_BOTHERING","LOCALS",1)
~ EXIT
END

IF ~  Global("BD_DOD_FIND_GURN","GLOBAL",3)
Global("BD_DOD_STOP_BOTHERING","LOCALS",1)
~ THEN BEGIN 99 // from:
  SAY #64947 /* ~Разве я не сказал тебе идти своей дорогой? Сказал. Вот и ступай своей долбаной дорогой, и не доводи меня!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 100 // from:
  SAY #64707 /* ~Семал, чёрт возьми, великий грязекопатель! Ты жив! Как я рад тебя видеть, парень. Рад знать, что, всё же, не все погибли. Пока что, во всяком случае.~ */
  IF ~~ THEN EXTERN ~BDSEMAHL~ 10
  IF ~  Range("BDDCLER1",15)
!Dead("BDDCLER1")
~ THEN EXTERN ~BDDCLER~ 9
  IF ~  Range("BDDCLER2",15)
!Dead("BDDCLER2")
~ THEN EXTERN ~BDDCLER~ 9
  IF ~  Range("BDDCLER3",15)
!Dead("BDDCLER3")
~ THEN EXTERN ~BDDCLER~ 9
END
