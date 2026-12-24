// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RASAADJ.DLG
// source   : override/RASAADJ.dlg
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RASAADJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #28674 /* ~Будь осторожнее, <PRO_GIRLBOY>. Это те же, кто напал на нас с Гамазом в Аткатле.~ [RSC104] */
  IF ~~ THEN DO ~ActionOverride("RSDMNK01",Enemy())
ActionOverride("RSDMNK02",Enemy())
ActionOverride("RSDMNK03",Enemy())
~ EXIT
END

IF WEIGHT #0 ~  Global("RASAAD_PLOT","GLOBAL",3)
Global("DARK_MOON_AMBUSH_START","LOCALS",2)
~ THEN BEGIN 1 // from:
  SAY #28675 /* ~Они били... и уклонялись сложнейшими приемами! В Аткатле на нас с Гамазом напали не Теневые Воры... это были монахи Темной Луны! Наверное, они и здесь меня выследили.~ [RSD101] */
  IF ~~ THEN REPLY #28676 /* ~Что им от тебя было нужно?~ */ DO ~SetGlobal("DARK_MOON_AMBUSH_START","LOCALS",3)
~ GOTO 2
  IF ~~ THEN REPLY #28677 /* ~Ты был должен им денег, или что-то типа того?~ */ DO ~SetGlobal("DARK_MOON_AMBUSH_START","LOCALS",3)
~ GOTO 3
  IF ~~ THEN REPLY #28678 /* ~Не нравится мне, что ты втягиваешь меня в это дело.~ */ DO ~SetGlobal("DARK_MOON_AMBUSH_START","LOCALS",3)
~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #28679 /* ~Одна из основных целей этого культа — уничтожить монахов Солнечной Души и всех последователей Селуне. Они не успокоятся, пока их темные замыслы не затмят наши старания. Мы должны остановить их.~ [RSD102] */
  IF ~  !InParty("VICONIA")
~ THEN GOTO 8
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 9
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #28680 /* ~Как бы я ни ценил твое легкомыслие, это не повод для шуток. Монахи Темной Луны хотят уничтожить всех, кто поклоняется Селуне, включая членов моего Ордена.~ [RSD103] */
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 9
  IF ~  !InParty("VICONIA")
~ THEN GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #28681 /* ~Понимаю тебя, <PRO_BROTHERSISTER>. Жаль, что мое присутствие привело к тебе этих врагов, но кто как не ты еще сможет противостоять их зловещим планам? Один я никогда не сумею одолеть их. Вместе мы сможем остановить их раз и навсегда.~ [RSD104] */
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 9
  IF ~  !InParty("VICONIA")
~ THEN GOTO 8
END

IF ~~ THEN BEGIN 5 // from:
  SAY #28682 /* ~Спасибо тебе, <PRO_BROTHERSISTER>. Я бы не решился противостоять Ордену Темной Луны без твоей помощи.~ [RSD106] */
  IF ~~ THEN EXTERN ~VICONJ~ 10
END

IF ~~ THEN BEGIN 6 // from:
  SAY #28683 /* ~Я никогда не обращусь к Шар. Во тьме сокрыта лишь одна ложь.~ [RSD108] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #28684 /* ~Хоть я и опечален тем, что мне придется уйти, я понимаю, что подверг тебя опасности. Если я еще понадоблюсь, я вернуть туда, где мы встретились впервые.~ [RSD109] */
  IF ~~ THEN DO ~Activate("KERRACHUS")
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.0 3.1 4.1 6.0
  SAY #28685 /* ~Мы должны быть готовы к новой атаке в любой момент. Члены Темной Луны наблюдают, выжидают и нападают из теней. Они сказали, некто по имени «Соррем» направил их ко мне.~ [RSD112] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #28686 /* ~Когда я некоторое время обитал во Вратах Балдура, парень по имени Соррем приходил на мои демонстрации боевых навыков. Пару раз я замечал, как он возвращался в гостиницу «Клинок и звезды».~ [RSD113] */
  IF ~~ THEN REPLY #28687 /* ~Хорошо, давай найдем этого Соррема и дадим бой Ордену Темной Луны.~ */ DO ~Activate("KERRACHUS")
~ EXIT
  IF ~~ THEN REPLY #28688 /* ~Лучше не создавать себе новых проблем, у нас их и так хватает. Для начала нанесем визит этому Соррему.~ */ DO ~Activate("KERRACHUS")
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #28689 /* ~Я хоть и презираю необоснованное насилие, пожалуй, в этом случае можно сделать исключение.~ [RSE103] */
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 11
  IF ~  !InParty("MINSC")
~ THEN EXTERN ~RSSORREM~ 2
END

IF WEIGHT #3 /* Triggers after states #: 191 24 even though they appear after this state */
~  Dead("RSSORREM")
Global("ATTACKED_SORREM","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #28690 /* ~Жаль, что до этого дошло, но он действительно поделился некоторой информацией перед своим... поражением. Похоже, Культ Темной Луны расположен в Облачных Вершинах. Надо добраться туда как можно скорее.~ [RSE117] */
  IF ~~ THEN DO ~SetGlobal("ATTACKED_SORREM","GLOBAL",3)
SetGlobal("RS_NOTE2","LOCALS",0)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #28691 /* ~Надо быть осторожнее, <PRO_BROTHERSISTER>. Я чувствую какую-то опасность в этом месте.~ [RSF201] */
  IF ~  InParty("MINSC")
~ THEN REPLY #28692 /* ~И не только ты, Расаад.~ */ EXTERN ~MINSCJ~ 12
  IF ~  InParty("MINSC")
~ THEN REPLY #28693 /* ~Ты уверен, что твой монастырь не был Орденом Невероятно Очевидного?~ */ EXTERN ~MINSCJ~ 12
  IF ~  InParty("MINSC")
~ THEN REPLY #28694 /* ~Тише. Мы же не хотим предупредить...~ */ EXTERN ~MINSCJ~ 12
  IF ~  !InParty("MINSC")
~ THEN REPLY #28692 /* ~И не только ты, Расаад.~ */ EXTERN ~MINSCJ~ 12
  IF ~  !InParty("MINSC")
~ THEN REPLY #28693 /* ~Ты уверен, что твой монастырь не был Орденом Невероятно Очевидного?~ */ EXTERN ~MINSCJ~ 12
  IF ~  !InParty("MINSC")
~ THEN REPLY #28694 /* ~Тише. Мы же не хотим предупредить...~ */ EXTERN ~MINSCJ~ 12
END

IF WEIGHT #4 /* Triggers after states #: 191 24 even though they appear after this state */
~  Global("RS_NOTE2","LOCALS",1)
RealGlobalTimerExpired("RSNOTE2","LOCALS")
~ THEN BEGIN 13 // from:
  SAY #28695 /* ~<CHARNAME>, давай отправимся к Облачным Вершинам и предстанем пред Культом Темной Луны. Один я никогда бы не смог одолеть их, но вместе у нас есть шанс положить конец их убийственным замыслам.~ [RSG101] */
  IF ~  InParty("VICONIA")
~ THEN DO ~SetGlobal("RS_NOTE2","LOCALS",2)
~ EXTERN ~VICONJ~ 13
  IF ~  !InParty("VICONIA")
~ THEN DO ~SetGlobal("RS_NOTE2","LOCALS",2)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #28696 /* ~И хотя я никогда не забуду смерть Гамаза, мое желание основывается не на мести. Я хочу лишь помешать Ордену Темной Луны забрать жизни еще большего числа жертв.~ [RSG102] */
  IF ~  InParty("AJANTIS")
~ THEN EXTERN ~AJANTJ~ 8
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 8
  IF ~  !InParty("AJANTIS")
!InParty("KHALID")
~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #28697 /* ~Что скажешь, <PRO_BROTHERSISTER>? Прижмем ли мы этих убийц в их же логове?~ [RSG106] */
  IF ~~ THEN REPLY #28698 /* ~Прижмем. Их зло больше не омрачит эту землю, пока я здесь и в состоянии остановить его.~ */ GOTO 16
  IF ~~ THEN REPLY #28699 /* ~А что мне с этого, Расаад? Ты ведь знаешь, как говорят: «Если делаешь что-то хорошо, не делай это задаром».~ */ GOTO 17
  IF ~~ THEN REPLY #28700 /* ~Похоже, эти монахи Темной Луны очень могущественны. Возможно, они были бы рады принять в свой орден кого-то с моими талантами.~ */ GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #28701 /* ~Твои слова придают мне смелости, <PRO_BROTHERSISTER>. Благодарю тебя.~ [RSG107] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #28702 /* ~Если удовольствие от избавления мира от зла — для тебя недостаточный стимул, представь, какие запасы сокровищ, добытых нечестным путем, они накопили.~ [RSG108] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 15.2
  SAY #28703 /* ~Порой я не улавливаю тонкости твоих шуток.~ [RSG109] */
  IF ~~ THEN REPLY #28704 /* ~Ты прав, Расаад. Это дело нешуточное. Скоро мы разберемся с этими монахами Темной Луны.~ */ GOTO 20
  IF ~~ THEN REPLY #28705 /* ~Ха-ха! На этот раз ты повелся, да? Это ведь была шутка, не более того.~ */ GOTO 20
  IF ~~ THEN REPLY #28706 /* ~Какие еще шутки? Мне бы не помешало научиться их смертоносным навыкам.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.2
  SAY #28707 /* ~Те, кто обращаются к тьме, редко возвращаются к свету. Прошу тебя, хорошенько подумать над этим, <CHARNAME>.~ [RSG110] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.0 18.1
  SAY #28708 /* ~Рад это слышать, <CHARNAME>. Как бы я ни пытался, у меня не получается заглушить смехом злодеяния Ордена Темной Луны.~ [RSG111] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #28709 /* ~Видишь, как служители Шар относятся к своим послушникам? Они даже своих угнетают.~ [RSH107] */
  IF ~  InParty("VICONIA")
~ THEN DO ~AddJournalEntry(30776,QUEST)
~ EXTERN ~VICONJ~ 14
  IF ~  !InParty("VICONIA")
~ THEN DO ~AddJournalEntry(30776,QUEST)
~ EXTERN ~RSDMNK06~ 2
END

IF ~~ THEN BEGIN 22 // from:
  SAY #28710 /* ~Ты поступаешь очень благородно, <CHARNAME>. Пусть сияние Селуне всегда освещает твой путь.~ [RSI102] */
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 15
  IF ~  !InParty("VICONIA")
~ THEN EXTERN ~RSDAPPSU~ 1
END

IF ~~ THEN BEGIN 23 // from:
  SAY #28711 /* ~Будет ли это правильно, <PRO_BROTHERSISTER>? Поощрять надо справедливость, а не месть.~ [RSI107] */
  IF ~~ THEN REPLY #28712 /* ~Верно говоришь, Расаад. Давай добьемся справедливости.~ */ EXTERN ~RSDAPPSU~ 6
END

IF WEIGHT #1 ~  Global("APPLICANTS_CHARGE","GLOBAL",1)
Global("rsdmnk09_rasaad","OH3000",1)
AreaCheck("OH3000")
~ THEN BEGIN 24 // from:
  SAY #28713 /* ~Гляди! Монахи Темной Луны убили тех, кто хотел присоединиться к ним.~ [RSK101] */
  IF ~~ THEN REPLY #28714 /* ~Это низко, но их смерти не останутся безнаказанными.~ */ EXTERN ~RSDMNK09~ 0
  IF ~~ THEN REPLY #28715 /* ~Думаю, Монахи Темной Луны отвергли их не просто так.~ */ EXTERN ~RSDMNK09~ 0
  IF ~~ THEN REPLY #28716 /* ~Вы выбрали не ту сторону и получите то, что заслужили.~ */ EXTERN ~RSDMNK09~ 0
END

IF ~~ THEN BEGIN 25 // from:
  SAY #28717 /* ~<CHARNAME>, он обращается ко мне. Гамаз! Брат мой! Как тебе удалось выжить?~ [RSM105] */
  IF ~~ THEN DO ~AddJournalEntry(30777,QUEST)
~ EXTERN ~RSGAMAZ~ 4
END

IF ~~ THEN BEGIN 26 // from:
  SAY #28718 /* ~Я не хотел бросать тебя, брат. Городские стражники арестовали меня. Они сказали, что ты мертв, убит Теневыми Ворами.~ [RSM107] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 5
END

IF ~~ THEN BEGIN 27 // from:
  SAY #28719 /* ~Я не верю, что это так, Викония. И ты, и Гамаз, вы оба были обольщены ложью.~ [RSM115] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #28720 /* ~Тебя ввели в заблуждение, Гамаз. У Шар нет истины, только ложь. Что этот Алоргот называет силой — лишь ловушка, чтобы отвернуть тебя от света. Не отворачивайся от меня, Гамаз. Ты не можешь убить меня. Я твой брат.~ [RSM116] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 10
END

IF WEIGHT #5 /* Triggers after states #: 191 even though they appear after this state */
~  AreaCheck("OH3010")
~ THEN BEGIN 29 // from:
  SAY #28721 /* ~Гамаз, послушай меня. Шар соблазнила тебя ложью. Сила, которую она предлагает — сила разрушения. И ты знаешь, что это правда.~ [RSO102] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 12
END

IF ~~ THEN BEGIN 30 // from:
  SAY #28722 /* ~Как ты мог забыть всё, что мы изучали? Темное колдовство может только разрушать, а не оберегать. Обещания Шар так же пусты, как пусто ее сердце.~ [RSO104] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 13
END

IF ~~ THEN BEGIN 31 // from:
  SAY #28723 /* ~Тебе не нужна такая сила, Гамаз. В Ордене Солнечной Души ты всегда был самым сильным среди нас.~ [RSO106] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 14
END

IF ~~ THEN BEGIN 32 // from:
  SAY #28724 /* ~Я... я...~ [RSO108] */
  IF ~~ THEN REPLY #28725 /* ~Давай, Расаад. Скажи ему правду. Он должен это услышать.~ */ GOTO 33
  IF ~~ THEN REPLY #28726 /* ~Осторожней, Расаад! Некоторые слышат только то, что хотят услышать.~ */ GOTO 33
  IF ~~ THEN REPLY #28727 /* ~Это твой брат? Монах Темной Луны? Он не заслуживает правды. Он заслуживает только смерти.~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0 32.1 32.2
  SAY #28728 /* ~Я не могу тебя обманывать, Гамаз. Во время наших тренировок, иногда я не выкладывался на полную силу. Как мне казалось, победа всегда была более важной для тебя.~ [RSO109] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 15
END

IF ~~ THEN BEGIN 34 // from:
  SAY #28729 /* ~Я не желаю иметь силу, которая служит только своему владельцу. Я отвергаю ложь Шар, Гамаз. Умоляю тебя, сделать то же самое.~ [RSO112] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 17
END

IF WEIGHT #6 /* Triggers after states #: 191 even though they appear after this state */
~  AreaCheck("OH3100")
Global("GAMAZ_DEFEATED","GLOBAL",0)
~ THEN BEGIN 35 // from:
  SAY #28730 /* ~Гамаз, мой любимый брат, не вынуждай меня останавливать тебя.~ [RSP101] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 18
END

IF ~~ THEN BEGIN 36 // from:
  SAY #28731 /* ~Нет, я знал, что ты сделал это больше для меня, чем для себя. Я понял, что ты...~ [RSP103] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 19
END

IF ~~ THEN BEGIN 37 // from:
  SAY #28732 /* ~Нет, я не верю в это. Тебя обманули, брат мой. Отвергни ложные обещания полной тени, пока еще не слишком поздно.~ [RSP107] */
  IF ~~ THEN REPLY #28733 /* ~Послушай своего брата, Гамаз. Расаад знает, о чём говорит.~ */ EXTERN ~RSGAMAZ~ 21
  IF ~~ THEN REPLY #28734 /* ~Это бесполезно, Расаад. Гамаза уже не вернуть.~ */ EXTERN ~RSGAMAZ~ 21
  IF ~~ THEN REPLY #28735 /* ~Уж не знаю, Расаад. Похоже, Гамаз кое-чему обучился с тех пор как лишился тебя. Возможно, ты станешь сильнее, присоединившись к его ордену.~ */ GOTO 38
  IF ~~ THEN REPLY #28736 /* ~А мне казалось, что мы договорились не обсуждать политику и религию.~ */ EXTERN ~RSGAMAZ~ 21
END

IF ~~ THEN BEGIN 38 // from: 37.2
  SAY #28737 /* ~Нет. Я никогда не отвернусь от света Селуне.~ [RSP108] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 21
END

IF ~~ THEN BEGIN 39 // from:
  SAY #28738 /* ~Нет, Гамаз. Хватит прятаться за своими приспешниками. Если желаешь моей смерти, ты должен сойтись со мной лицом к лицу.~ [RSP111] */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 23
END

IF WEIGHT #7 /* Triggers after states #: 191 even though they appear after this state */
~  Global("GAMAZ_DEFEATED","GLOBAL",1)
~ THEN BEGIN 40 // from:
  SAY #28739 /* ~Гамаз!~ [RSQ101] */
  IF ~~ THEN DO ~SetGlobal("GAMAZ_DEFEATED","GLOBAL",2)
~ EXTERN ~RSGAMAZ~ 24
END

IF ~~ THEN BEGIN 41 // from:
  SAY #28740 /* ~Спасибо тебе, <CHARNAME>. Все это время я думал, что мой брат мертв. Какая же злая участь свела нас снова только лишь для того, чтобы еще раз доказать, что он был потерян для меня?~ [RSQ103] */
  IF ~~ THEN REPLY #28741 /* ~Возможно, эта злая участь была испытанием твоей веры.~ */ GOTO 45
  IF ~~ THEN REPLY #28742 /* ~Вряд ли это злая участь, скорее судьба. Как только Гамаз принял тьму Шар, ваша встреча стала неизбежна.~ */ GOTO 46
  IF ~~ THEN REPLY #28743 /* ~Не надо забывать, что Гамаз уже давно был потерян во тьме. А сегодня благодаря тебе он наконец-то обрел покой.~ */ GOTO 47
  IF ~~ THEN REPLY #28744 /* ~Понятия не имею. Скажи, а отсюда видно побережье? Давай-ка посмотрим.~ */ GOTO 48
END

IF ~~ THEN BEGIN 42 // from:
  SAY #28745 /* ~Твоя завидная попытка поднять мой дух своим легкомыслием сейчас неуместна.~ [RSQ104] */
  IF ~~ THEN DO ~AddJournalEntry(30778,QUEST_DONE)
EraseJournalEntry(29023)
EraseJournalEntry(30775)
EraseJournalEntry(30773)
EraseJournalEntry(30774)
EraseJournalEntry(29022)
EraseJournalEntry(30776)
EraseJournalEntry(30777)
DestroyItem("mihp1")
ActionOverride(LastHitter("RSGAMAZ"),ApplyDamagePercent("RSGAMAZ",100,CRUSHING))
~ EXIT
END

IF ~~ THEN BEGIN 43 // from:
  SAY #28746 /* ~Не знаю. Я не смогу обобрать труп своего брата.~ [RSQ105] */
  IF ~~ THEN DO ~AddJournalEntry(30778,QUEST_DONE)
EraseJournalEntry(29023)
EraseJournalEntry(30775)
EraseJournalEntry(30773)
EraseJournalEntry(30774)
EraseJournalEntry(29022)
EraseJournalEntry(30776)
EraseJournalEntry(30777)
DestroyItem("mihp1")
ActionOverride(LastHitter("RSGAMAZ"),ApplyDamagePercent("RSGAMAZ",100,CRUSHING))
~ EXIT
END

IF ~~ THEN BEGIN 44 // from:
  SAY #28747 /* ~Я тоже на это надеюсь, <CHARNAME>. Никогда я еще не чувствовал себя таким несчастным.~ [RSQ106] */
  IF ~~ THEN DO ~AddJournalEntry(30778,QUEST_DONE)
EraseJournalEntry(29023)
EraseJournalEntry(30775)
EraseJournalEntry(30773)
EraseJournalEntry(30774)
EraseJournalEntry(29022)
EraseJournalEntry(30776)
EraseJournalEntry(30777)
DestroyItem("mihp1")
ActionOverride(LastHitter("RSGAMAZ"),ApplyDamagePercent("RSGAMAZ",100,CRUSHING))
~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 41.0
  SAY #28748 /* ~«Полная луна сияет ярче, ведь мы так ждали ее света в темноте». Спасибо, <PRO_BROTHERSISTER>, за напоминание о том, какое утешение может принести учение Селуне.~ [RSQ107] */
  IF ~~ THEN DO ~AddJournalEntry(30778,QUEST_DONE)
EraseJournalEntry(29023)
EraseJournalEntry(30775)
EraseJournalEntry(30773)
EraseJournalEntry(30774)
EraseJournalEntry(29022)
EraseJournalEntry(30776)
EraseJournalEntry(30777)
DestroyItem("mihp1")
ActionOverride(LastHitter("RSGAMAZ"),ApplyDamagePercent("RSGAMAZ",100,CRUSHING))
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 41.1
  SAY #28749 /* ~«Меж господством света и тьмы иногда появляется луна. Остальное — это вечная борьба». Не в каждом учении Селуне можно найти утешение, но мудрость есть во всех.~ [RSQ108] */
  IF ~~ THEN DO ~AddJournalEntry(30778,QUEST_DONE)
EraseJournalEntry(29023)
EraseJournalEntry(30775)
EraseJournalEntry(30773)
EraseJournalEntry(30774)
EraseJournalEntry(29022)
EraseJournalEntry(30776)
EraseJournalEntry(30777)
DestroyItem("mihp1")
ActionOverride(LastHitter("RSGAMAZ"),ApplyDamagePercent("RSGAMAZ",100,CRUSHING))
~ EXIT
END

IF ~~ THEN BEGIN 47 // from: 41.2
  SAY #28750 /* ~«Старая усталая луна держит в руках молодую луну, пока она не взойдет». Смерть приносит как печаль, так и облегчение. Спасибо тебе за напоминание, <PRO_BROTHERSISTER>.~ [RSQ109] */
  IF ~~ THEN DO ~AddJournalEntry(30778,QUEST_DONE)
EraseJournalEntry(29023)
EraseJournalEntry(30775)
EraseJournalEntry(30773)
EraseJournalEntry(30774)
EraseJournalEntry(29022)
EraseJournalEntry(30776)
EraseJournalEntry(30777)
DestroyItem("mihp1")
ActionOverride(LastHitter("RSGAMAZ"),ApplyDamagePercent("RSGAMAZ",100,CRUSHING))
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 41.3
  SAY #28751 /* ~...да, конечно. Как скажешь.~ [RSQ110] */
  IF ~~ THEN DO ~AddJournalEntry(30778,QUEST_DONE)
EraseJournalEntry(29023)
EraseJournalEntry(30775)
EraseJournalEntry(30773)
EraseJournalEntry(30774)
EraseJournalEntry(29022)
EraseJournalEntry(30776)
EraseJournalEntry(30777)
DestroyItem("mihp1")
ActionOverride(LastHitter("RSGAMAZ"),ApplyDamagePercent("RSGAMAZ",100,CRUSHING))
~ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 191 even though they appear after this state */
~  InParty("RASAAD")
GlobalLT("RASAAD_CDEV","LOCALS",1)
GlobalTimerExpired("RASAAD_CDEV1_TIMER","GLOBAL")
~ THEN BEGIN 49 // from:
  SAY #28752 /* ~Кажется, тебя что-то беспокоит. Не падает ли тень на твою душу, <CHARNAME>?~ [RST101] */
  IF ~~ THEN REPLY #28753 /* ~Мне хотелось бы узнать о тебе больше. Как ты стал монахом Солнечной Души?~ */ DO ~SetGlobal("RASAAD_CDEV","LOCALS",1)
SetGlobal("RASAAD_CDEV1_MONK","LOCALS",1)
~ GOTO 53
  IF ~~ THEN REPLY #28754 /* ~Почему ты первым делом пришел в Нашкель?~ */ DO ~SetGlobal("RASAAD_CDEV","LOCALS",1)
SetGlobal("RASAAD_CDEV1_BG","LOCALS",1)
~ GOTO 62
  IF ~~ THEN REPLY #28755 /* ~Нет, просто в желудке после еды как-то не очень.~ */ DO ~SetGlobal("RASAAD_CDEV","LOCALS",1)
~ GOTO 50
  IF ~~ THEN REPLY #28756 /* ~Нет времени на разговоры, Расаад.~ */ DO ~SetGlobal("RASAAD_CDEV","LOCALS",0)
SetGlobalTimer("RASAAD_CDEV1_TIMER","GLOBAL",THIRTY_DAYS)
~ EXIT
END

IF ~~ THEN BEGIN 50 // from: 49.2
  SAY #28757 /* ~При различных затруднениях, я вспоминаю слова наших наставников из монастыря: «Как и полная луна, это тоже пройдет».~ [RST102] */
  IF ~~ THEN DO ~SetGlobalTimer("RASAAD_CDEV2_TIMER","GLOBAL",SEVEN_DAYS)
~ EXIT
END

IF ~~ THEN BEGIN 51 // from:
  SAY #28758 /* ~Как луна постоянно меняет свой облик, так и всё остальное меняется со временем.~ [RST103] */
  IF ~~ THEN DO ~SetGlobalTimer("RASAAD_CDEV2_TIMER","GLOBAL",SEVEN_DAYS)
~ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 191 even though they appear after this state */
~  Global("RASAAD_CDEV","LOCALS",1)
GlobalTimerNotExpired("RASAAD_CDEV2_TIMER","GLOBAL")
Global("RASAAD_ENLIGHTEN","LOCALS",0)
!Global("RASAAD_ROMANCE","GLOBAL",1)
~ THEN BEGIN 52 // from: 59.0 60.0 61.0 67.0 68.0 68.1 68.2
  SAY #28759 /* ~В чём я могу просветить тебя?~ [RST104] */
  IF ~  !Global("RASAAD_CDEV1_MONK","LOCALS",1)
~ THEN REPLY #28760 /* ~Как ты стал монахом Солнечной Души?~ */ DO ~SetGlobal("RASAAD_CDEV1_MONK","LOCALS",1)
SetGlobal("RASAAD_ENLIGHTEN","LOCALS",1)
~ GOTO 53
  IF ~  !Global("RASAAD_CDEV1_BG","LOCALS",1)
~ THEN REPLY #28761 /* ~Зачем ты пришел в Нашкель?~ */ DO ~SetGlobal("RASAAD_CDEV1_BG","LOCALS",1)
SetGlobal("RASAAD_ENLIGHTEN","LOCALS",1)
~ GOTO 62
  IF ~~ THEN REPLY #28762 /* ~Не будем ворошить прошлое. Поговорим позже.~ */ DO ~SetGlobalTimer("RASAAD_CDEV2_TIMER","GLOBAL",SEVEN_DAYS)
SetGlobal("RASAAD_ENLIGHTEN","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 53 // from: 49.0 52.0
  SAY #28763 /* ~Кажется, это было так давно, когда вступил в орден. Думая о тех днях, меня посещают воспоминания о том дорогом, что я когда-то потерял.~ [RST105] */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #28764 /* ~Моя мать отдала свою жизнь, чтобы дать жизнь мне. Без ее помощи, мой отец старался изо всех сил, чтобы вырастить меня и моего старшего брата, Гамаза. Жизнь в Калимпорте тяжела для тех, кто не рожден в богатстве и не имеет привилегий.~ [RST106] */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #28765 /* ~Когда мой отец уже не мог выплачивать свои постоянно растущие долги, его осудили и отправили на Арену Ифритум, где он сражался и умер ради развлечения публики.~ [RST107] */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #28766 /* ~Его смерть заставила нас с Гамазом перебиваться на улицах, чтобы выжить. Мы помогали друг другу, как могли, прося, услуживая и да... иногда подворовывая.~ [RST108] */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #28767 /* ~Однажды Гамаза поймали за руку, когда он пытался стащить кошелек у одного из монахов Солнечной Души. Вместо того чтобы наказать нас, этот монах привел нас в монастырь, где нас помыли, накормили и одели, как посвященных.~ [RST109] */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #28768 /* ~С этого дня мы познали тайны Селуне, тренировали свое тело, разум и душу, чтобы донести ее просвещение до других.~ [RST110] */
  IF ~~ THEN REPLY #28769 /* ~Похоже, у тебя было тяжелое детство, но потом, кажется, все наладилось.~ */ GOTO 59
  IF ~~ THEN REPLY #28770 /* ~Почему ты не сказал этого раньше? Подумай о деньгах, которые мне удалось бы сэкономить на факелах и масляных лампах.~ */ GOTO 60
  IF ~~ THEN REPLY #28771 /* ~Вам повезло. Не многие бывают так снисходительны к карманникам.~ */ GOTO 61
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #28772 /* ~Так и есть. Селуне благословила нас с Гамазом в тот день, когда мы повстречали этого монаха. И с того момента свет богини стал озарять наше существование.~ [RST111] */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 60 // from: 58.1
  SAY #28773 /* ~Твои шутки озаряют своим светом тех, кто окружает тебя. Спасибо за принесенную мне радость за прошедшие несколько дней.~ [RST112] */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 61 // from: 58.2
  SAY #28774 /* ~Да, это так. Проявив к нам милосердие, монахи ордена оградили нас с Гамазом от того, что могло бы стать жизнью без надежды в будущее. Я никогда не забуду, каким прозрением они одарили нас.~ [RST113] */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 62 // from: 49.1 52.1
  SAY #28775 /* ~Хотя разные подразделения Ордена Солнечной Души разделены расстояниями и поклоняются трем разным богам, все они содействуют между собой в Фаэруне.~ [RST114] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #28776 /* ~Когда подразделение в Аткатле перестало отвечать на сообщения, мои наставники в Калимпорте отправили десятерых монахов для расследования. Мы с Гамазом были среди избранных, что отплыли в Амн.~ [RST115] */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 63.0
  SAY #28777 /* ~Мы обнаружили монастырь покинутым. Жители близлежащих поселений, которых мы расспрашивали о тайне исчезновения монахов, либо меняли тему, либо сбегали. В течение нескольких недель мы продолжали расследование.~ [RST116] */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #28778 /* ~В конце концов, скрытностью, хитростью и терпением мы разузнали, что агенты Шар, Хозяйки Ночи, убили всех монахов Солнечной Души в Аткатле.~ [RST117] */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #28779 /* ~Местные жители слишком боялись Шар, чтобы говорить с нами. Но снова и снова, мы слышали только одно имя, произносимое робким шепотом: Алоргот.~ [RST118] */
  IF ~~ THEN REPLY #28780 /* ~Кто этот Алоргот?~ */ GOTO 67
  IF ~~ THEN REPLY #28781 /* ~Звучит, как имя злодея. Так зловеще! АЛ-ОР-ГОТ!~ */ GOTO 67
  IF ~~ THEN REPLY #28782 /* ~Так значит твоя миссия — это месть, да? Кажется, мне уже доводилось слышать это раньше.~ */ GOTO 68
END

IF ~~ THEN BEGIN 67 // from: 66.0 66.1
  SAY #28783 /* ~Кто он, что сделал с монахами в Аткатле и куда исчез, я не знаю. След был потерян, разве что однажды я снова не наткнусь на это имя.~ [RST119] */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 68 // from: 66.2
  SAY #28784 /* ~Нет, месть — это всего лишь тень в сердце. Но мои мольбы за ответы и справедливость в отношении пропавших монахов — это правда.~ [RST120] */
  IF ~~ THEN REPLY #28785 /* ~Завидное отношение. Надеюсь, ты найдешь справедливость, Расаад.~ */ GOTO 52
  IF ~~ THEN REPLY #28786 /* ~Тень в сердце? А мне всегда говорили, что это блюдо, которое подают холодным. Может, спросим об этом какого-нибудь мудреца?~ */ GOTO 52
  IF ~~ THEN REPLY #28787 /* ~Чушь! Справедливость — это слово, которое используют те, кто слишком слаб, чтобы взять реванш.~ */ GOTO 52
END

IF WEIGHT #10 /* Triggers after states #: 191 even though they appear after this state */
~  GlobalTimerExpired("RASAAD_CDEV2_TIMER","GLOBAL")
GlobalLT("RASAAD_CDEV","LOCALS",3)
Global("RASAAD_CDEV2_END","LOCALS",0)
~ THEN BEGIN 69 // from:
  SAY #28788 /* ~Ищешь ли ты просветления?~ [RST201] */
  IF ~~ THEN REPLY #28789 /* ~Мне бы хотелось узнать больше о твоих поисках пропавших монахов Солнечной Души.~ */ DO ~SetGlobal("RASAAD_CDEV","LOCALS",2)
SetGlobal("RASAAD_CDEV2_END","LOCALS",1)
~ GOTO 71
  IF ~~ THEN REPLY #28790 /* ~Расскажи мне больше о своем обучении с монахами Солнечной Души.~ */ DO ~SetGlobal("RASAAD_CDEV","LOCALS",2)
SetGlobal("RASAAD_CDEV2_END","LOCALS",1)
~ GOTO 87
  IF ~~ THEN REPLY #28791 /* ~Не сейчас, Расаад.~ */ DO ~SetGlobalTimer("RASAAD_CDEV2_TIMER","GLOBAL",THIRTY_DAYS)
~ EXIT
END

IF ~~ THEN BEGIN 70 // from: 86.0 97.0
  SAY #28792 /* ~Что еще рассказать тебе?~ [RST202] */
  IF ~~ THEN REPLY #28789 /* ~Мне бы хотелось узнать больше о твоих поисках пропавших монахов Солнечной Души.~ */ GOTO 71
  IF ~~ THEN REPLY #28790 /* ~Расскажи мне больше о своем обучении с монахами Солнечной Души.~ */ GOTO 87
  IF ~~ THEN REPLY #28793 /* ~На сейчас это всё. Поговорим позже.~ */ DO ~SetGlobal("RASAAD_CDEV2_END","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 71 // from: 69.0 70.0
  SAY #28794 /* ~Обнаружив исчезновение наших собратьев-монахов Солнечной Души из монастыря, мы чувствовали, что истина кроется за именем Алоргота. Мы разделились на пары для дальнейшего расследования. Привыкшие к жизни на улицах Калимпорта, мы с Гамазом принялись разузнавать слухи на улицах Аткатлы.~ [RST203] */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #28795 /* ~Большую часть своих расследований мы вели ночью под пристальным взглядом Селуне. Понимаешь, хоть солнце и светит ярче, свет луны позволяет видеть истины, сокрытые во тьме.~ [RST204] */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #28796 /* ~Однажды ночью на улице мы стали свидетелями, как несколько призрачных фигур напали на одинокого мужчину. Мы помчались к нему на помощь. Лунная Дева благословила нас, и мы разогнали нападавших.~ [RST205] */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #28797 /* ~Несмотря на наше вмешательство, мужчина был тяжело ранен. Я остался с ним, удерживая его раны и призывая на помощь. Но Гамаз погнался за нападавшими.~ [RST206] */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #28798 /* ~Я закричал, чтобы он вернулся, но Гамаз не слушал. Иногда я спрашиваю себя, сложилось бы всё иначе, если бы я побежал за Гамазом, а не остался с раненым.~ [RST207] */
  IF ~~ THEN REPLY #28799 /* ~Нет, оставшись с раненым, ты поступил правильно. Ведь твой Орден учит помогать другим, разве нет?~ */ GOTO 76
  IF ~~ THEN REPLY #28800 /* ~Ну, ты ведь его окликнул. Гамаз сам решил не возвращаться.~ */ GOTO 77
  IF ~~ THEN REPLY #28801 /* ~Ты позволил своему брату одному погнаться за опасными злоумышленниками? Напомни мне, никогда не давать тебе прикрыть мою спину.~ */ GOTO 76
  IF ~~ THEN REPLY #28802 /* ~Что было дальше?~ */ GOTO 76
END

IF ~~ THEN BEGIN 76 // from: 75.0 75.2 75.3
  SAY #28803 /* ~Думаю, побеги я за ним, могло бы быть еще хуже. Но мне всё равно жаль, что той ночью, я не мог раздвоиться, один я остался бы с пострадавшим, а второй последовал бы за братом.~ [RST208] */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 75.1 76.0
  SAY #28804 /* ~Когда помощь, наконец, прибыла, я побежал за Гамазом. Я догнал его через несколько улиц оттуда. Мой брат сражался храбро, убив троих нападающих, прежде чем его свалили.~ [RST209] */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 77.0
  SAY #28805 /* ~И снова я закричал, взывая о помощи. Стражники появились быстро, но не для того, чтобы помочь. Вместо этого они арестовали меня за уличные драки, бросив Гамаза умирать в луже собственной крови.~ [RST210] */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 78.0
  SAY #28806 /* ~Когда на следующий день стражники освободили меня, Гамаз умер. Сказали, что он был убит Теневыми Ворами. Они даже не смогли отдать мне его тело, поскольку сожгли его вместе с остальными убитыми.~ [RST211] */
  IF ~~ THEN REPLY #28807 /* ~Это ужасно. Я сожалею о твоей утрате, Расаад.~ */ GOTO 80
  IF ~~ THEN REPLY #28808 /* ~Досадно, но, по крайней мере, ты выжил, оказав помощь пострадавшему.~ */ GOTO 81
  IF ~~ THEN REPLY #28809 /* ~Бьюсь об заклад, ты чувствуешь себя виноватым за это, да?~ */ GOTO 82
  IF ~~ THEN REPLY #21253 /* ~Продолжай.~ */ GOTO 83
  IF ~~ THEN REPLY #28810 /* ~Это гораздо печальнее, чем мне казалось. Не хочу больше об этом слышать.~ */ DO ~SetGlobal("RASAAD_CDEV2_END","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #28811 /* ~Благодарю тебя за доброту.~ [RST212] */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 81 // from: 79.1
  SAY #28812 /* ~Ты верно рассуждаешь, раз видишь в этом как хорошее, так и плохое.~ [RST213] */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 82 // from: 79.2
  SAY #28813 /* ~Не проходит и дня без сожаления, что я мог бы его спасти.~ [RST214] */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 79.3 80.0 81.0 82.0
  SAY #28814 /* ~Обескураженные трагедией, мои сотоварищи-монахи вернулись в Калимпорт. Мы с Гамазом вступали в монастырь вместе, как братья. И я не мог вернуться без него.~ [RST215] */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #28815 /* ~При всём этом не мог я остаться и в Аткатле, в городе, с которым у меня навсегда останутся плохие воспоминания. Я отправился на север. Сначала я задумал посетить Монастырь Солнца в Вотердипе, так называемом Городе Роскоши.~ [RST216] */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 84.0
  SAY #28816 /* ~Но я не торопился туда. Каждый день, начиная с вступления в орден Солнечной Души, я стремился заполнить свое сердце сиянием, которым смогу поделиться с другими. После смерти Гамаза я ощущал только тени горя и отчаяния.~ [RST217] */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 85.0
  SAY #28817 /* ~Но, возможно, я слишком долго жил этими воспоминаниями. Я бы хотел поделиться с тобой своим внутренним светом, а не внутренней тьмой.~ [RST218] */
  IF ~~ THEN GOTO 70
END

IF ~~ THEN BEGIN 87 // from: 69.1 70.1
  SAY #28818 /* ~Мое обучение в монастыре Солнечной Души началось с момента, когда любезный монах привел нас с Гамазом в его стены. Как ты уже можешь предположить, там было много физических тренировок.~ [RST219] */
  IF ~~ THEN GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #28819 /* ~Сначала мы занимались хозяйственной работой и теорией. Мы с завистью смотрели на старших посвященных, отрабатывающих боевые приемы, пока сами подметали полы и готовили еду для вышестоящих монахов.~ [RST220] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 88.0
  SAY #28820 /* ~Монахи учили нас читать и писать, а ведь и то и другое требовало от нас предельного внимания. Мы тренировались в дискуссиях, изучали историю и отвечали на бесконечные тесты о девяти тысячах тайн Селуне.~ [RST221] */
  IF ~~ THEN GOTO 90
END

IF ~~ THEN BEGIN 90 // from: 89.0
  SAY #28821 /* ~Мы учились медитировать на луну, звезды, шарды Селуне. Мы также учились медитировать на тьму между ними. Ведь на нас выпала доля противостоять слугам темной сестры Селуне, Шар.~ [RST222] */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 91 // from: 90.0
  SAY #28822 /* ~И, в конце концов, мы научились сочетать свои знания, преданность и физическую силу, чтобы направлять свое внутреннее восприятие наружу. С помощью этого, мы боремся с тьмой внутри или вокруг других.~ [RST223] */
  IF ~~ THEN REPLY #28823 /* ~Должно быть, ты неплохо преуспел в этом, раз наставники отправили тебя с миссией в Амн.~ */ GOTO 92
  IF ~~ THEN REPLY #28824 /* ~Всё это звучит для меня слишком мистически.~ */ GOTO 93
  IF ~~ THEN REPLY #28825 /* ~Зачем всё так усложнять, если можно просто взять острый клинок, призвать силу бога или научиться произносить заклинания?~ */ GOTO 94
END

IF ~~ THEN BEGIN 92 // from: 91.0
  SAY #28826 /* ~Мы все прилагали много усилий, но Гамаз был лучшим среди нас.~ [RST224] */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 93 // from: 91.1
  SAY #28827 /* ~Сначала и мне так казалось, но Гамаз подал хороший пример, а дальше всё было просто.~ [RST225] */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 94 // from: 91.2
  SAY #28828 /* ~Все эти пути достойные, но мы объединяем элементы каждого из них в одну единую дисциплину. Гамаз был первым, кто научил меня этому.~ [RST226] */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 95 // from: 92.0 93.0 94.0
  SAY #28829 /* ~Никто из других монахов не мог победить его в бою. Только я был близок к этому, но каждый раз победа ускользала из моих рук, он отбрасывал любого каким-то стремительным ударом.~ [RST227] */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 96 // from: 95.0
  SAY #28830 /* ~Даже для старших учеников Гамаз был образцом соблюдения традиций и проявления высокого мастерства. Его смерть стала большой потерей, не только для меня, как его брата, но и для всего Ордена Солнечной Души.~ [RST228] */
  IF ~~ THEN REPLY #28831 /* ~Мне жаль, что пришлось затронуть такую печальную тему. Спасибо, что поделился.~ */ GOTO 97
  IF ~~ THEN REPLY #28832 /* ~Кажется, несчастья многому тебя научили.~ */ GOTO 97
  IF ~~ THEN REPLY #28833 /* ~Вот такую историю надо рассказывать, если соберешься попрошайничать. Я уже прямо сейчас практически хочу дать тебе денег, лишь бы ты перестал говорить об этом.~ */ GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.0 96.1 96.2
  SAY #28834 /* ~Я подумал, тебе лучше знать мое прошлое, поскольку мы путешествуем вместе.~ [RST229] */
  IF ~~ THEN GOTO 70
END

IF WEIGHT #11 /* Triggers after states #: 191 even though they appear after this state */
~  Global("RASAAD_CDEV","LOCALS",3)
~ THEN BEGIN 98 // from:
  SAY #28835 /* ~Прости меня, <PRO_BROTHERSISTER>. Я думал, что мой брат умер и даже не подозревал, что он присоединился к Культу Темной Луны.~ [RST301] */
  IF ~~ THEN REPLY #28836 /* ~Так это был действительно твой брат, а не кто-то в его обличии?~ */ DO ~SetGlobal("RASAAD_CDEV","LOCALS",4)
~ GOTO 99
  IF ~~ THEN REPLY #28837 /* ~Стоит ли мне беспокоиться насчет тебя, Расаад? Если один из братьев примкнул к Культу Темной Луны, как я могу доверять другому?~ */ DO ~SetGlobal("RASAAD_CDEV","LOCALS",4)
~ GOTO 100
  IF ~~ THEN REPLY #28838 /* ~Пожалуй, если ты присоединишься к Культу Темной Луны, станешь гораздо сильнее, чем сейчас.~ */ DO ~SetGlobal("RASAAD_CDEV","LOCALS",4)
~ GOTO 101
END

IF ~~ THEN BEGIN 99 // from: 98.0
  SAY #28839 /* ~Это однозначно был Гамаз. Ошибки быть не может.~ [RST302] */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 100 // from: 98.1
  SAY #28840 /* ~Нет, <PRO_BROTHERSISTER>. Обещаю, что никогда не присоединюсь к Культу Темной Луны.~ [RST303] */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 101 // from: 98.2
  SAY #28841 /* ~Никакая сила не стоит того, чтобы позволить тьме омрачить твою душу.~ [RST304] */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 102 // from: 99.0 100.0 101.0
  SAY #28842 /* ~Не могу себе представить, какая сила убедила Гамаза отвернуться от света Селуне и принять пустоту Шар.~ [RST305] */
  IF ~~ THEN REPLY #28843 /* ~Наверное, он просто желал большей силы.~ */ GOTO 103
  IF ~~ THEN REPLY #28844 /* ~Возможно, у него не было выбора.~ */ GOTO 104
  IF ~~ THEN REPLY #28845 /* ~Возможно, он был в обиде на тебя.~ */ GOTO 105
  IF ~  CheckStatGT(Player1,14,WIS)
~ THEN REPLY #28846 /* ~Гамаз сказал, что якобы из-за тебя он стал слабым.~ */ GOTO 106
END

IF ~~ THEN BEGIN 103 // from: 102.0
  SAY #28847 /* ~Возможно, но Гамаз всегда выделялся в монастыре. Среди всех учеников он был лучшим. Кроме...~ [RST306] */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 104 // from: 102.1
  SAY #28848 /* ~Если это так, почему он не сказал мне об этом? Он знал, что я сделаю всё, чтобы помочь ему. Еще когда мы были в монастыре...~ [RST307] */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 105 // from: 102.2
  SAY #28849 /* ~В обиде на меня? Но по какой причине? Разве что...~ [RST308] */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 106 // from: 102.3 103.0 104.0 105.0
  SAY #28850 /* ~Селуне, озари своим светом этого несчастного глупца! Возможно ли такое, что это я завел собственного брата в объятия Темной Луны?~ [RST309] */
  IF ~~ THEN REPLY #28851 /* ~Гамаз сам виноват в этом, конечно же, а не ты.~ */ GOTO 107
  IF ~~ THEN REPLY #28852 /* ~Чуяло мое сердце! Всё это время ты был шпионом Темной Луны!~ */ GOTO 107
  IF ~~ THEN REPLY #28853 /* ~Погоди секунду. О чём это ты говоришь?~ */ GOTO 107
END

IF ~~ THEN BEGIN 107 // from: 106.0 106.1 106.2
  SAY #28854 /* ~Даже когда мы воровали хлеб, чтобы выжить в трущобах Калимпорта, Гамаз был моим героем. А когда его поймали при попытке стащить кошелек у монаха, мне казалось, это он сотворил то чудо, которое позволило нам жить в монастыре.~ [RST310] */
  IF ~~ THEN GOTO 108
END

IF ~~ THEN BEGIN 108 // from: 107.0
  SAY #28855 /* ~Приступив к обучению с монахами, я видел разочарование Гамаза всякий раз, когда кто-либо из учеников был на тренировках лучше него. Но Гамаз очень быстро учился. И вскоре уже никто не мог его превзойти. Кроме...~ [RST311] */
  IF ~~ THEN REPLY #28856 /* ~Ты был лучше Гамаза, так ведь?~ */ GOTO 109
  IF ~~ THEN REPLY #28857 /* ~Ты хитрюга! Это отличная уловка, скрывать свою полную силу.~ */ GOTO 109
  IF ~~ THEN REPLY #28858 /* ~Ты сдерживался, чтобы не уязвить его, но в итоге ты же и сделал его слабым, не испытав всех его возможностей.~ */ GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 108.0 108.1 108.2
  SAY #28859 /* ~Мы всегда были равными противниками. Но если для меня победа мало что значила, то для Гамаза она была всем. Когда настоятели храма выставляли нас друг против друга, я, конечно, выкладывался на полную... но до определенного момента.~ [RST312] */
  IF ~~ THEN REPLY #28860 /* ~И потом ты давал Гамазу победить?~ */ GOTO 110
  IF ~~ THEN REPLY #28861 /* ~И ты специально проигрывал поединок? Надеюсь, ты вначале хоть делал пару ставок.~ */ GOTO 110
  IF ~~ THEN REPLY #28862 /* ~То есть твой брат присоединился к Культу Темной Луны по твоей вине?~ */ GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 109.0 109.1 109.2
  SAY #28863 /* ~Это я виноват в стремлении своего брата к большей силе.~ [RST313] */
  IF ~~ THEN REPLY #28864 /* ~Возможно, ты совершил ошибку из-за любви к Гамазу, но не твоя вина, что он присоединился к Культу Темной Луны.~ */ GOTO 111
  IF ~~ THEN REPLY #28865 /* ~Главное, что ты всё еще можешь надрать ему задницу, так ведь?~ */ GOTO 112
  IF ~~ THEN REPLY #28866 /* ~Объясни, как твоя жалость к самому себе поможет нам одолеть культ.~ */ GOTO 113
END

IF ~~ THEN BEGIN 111 // from: 110.0
  SAY #28867 /* ~Спасибо, <PRO_BROTHERSISTER>, за такое снисходительное отношение к моей неудаче. Я постараюсь не повторять подобных ошибок.~ [RST314] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 112 // from: 110.1
  SAY #28868 /* ~Может когда-то я и мог победить Гамаза, но Шар зачастую предоставляет своим новообращенным огромную силу прямо из Теневого Сплетения. Вполне возможно, что Гамаз сможет одолеть нас всех.~ [RST315] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 113 // from: 110.2
  SAY #28869 /* ~Верно говоришь, спору нет. Я слишком много размышляю над своими недостатками и очень мало над решением нашей задачи.~ [RST316] */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 /* Triggers after states #: 191 even though they appear after this state */
~  !InParty("RASAAD")
Global("RASAAD_IN_PARTY","GLOBAL",1)
~ THEN BEGIN 114 // from:
  SAY #29019 /* ~Как убывает и исчезает полная луна, так и наш союз подошел к концу. Молюсь, чтобы настал тот день, когда мы снова вместе будем путешествовать по королевствам. Я вернусь в Нашкель, и если ты когда-нибудь захочешь узнать больше про Орден Солнечной Души, прошу, обращайся ко мне не стесняясь.~ [RSADD1] */
  IF ~  AreaCheckObject("AR4800","RASAAD")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",0)
SetDialogue("RASAADP")
LeaveParty()
MoveToPoint([1100.782])
~ EXIT
  IF ~  !AreaCheckObject("AR4800","RASAAD")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("RASAAD_IN_PARTY","GLOBAL",0)
SetDialogue("RASAADP")
LeaveParty()
EscapeAreaMove("AR4800",1100,782,S)
~ EXIT
END

IF ~~ THEN BEGIN 115 // from:
  SAY #30419 /* ~Уверяю тебя, я не вынашиваю никаких мыслей о предательстве.~ [DN_30419] */
  IF ~~ THEN EXTERN ~DORNJ~ 203
END

IF ~~ THEN BEGIN 116 // from:
  SAY #30566 /* ~Я не понял этой шутки. Я не говорил ниче...~ [DN_30566] */
  IF ~~ THEN EXTERN ~DORNJ~ 254
END

IF WEIGHT #13 /* Triggers after states #: 191 even though they appear after this state */
~  Global("RASAAD_ROMANCE","GLOBAL",1)
GlobalTimerExpired("RASAAD_ROMANCE_TIMER1","LOCALS")
~ THEN BEGIN 117 // from:
  SAY #30833 /* ~Ты когда-нибудь останавливаешься, чтобы полюбоваться, как лунный свет отражается в воде?~ [RSR101] */
  IF ~~ THEN REPLY #30834 /* ~Конечно же. Это прекрасное зрелище.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",2)
~ GOTO 118
  IF ~~ THEN REPLY #30835 /* ~У меня нет столько времени, чтобы останавливаться и разглядывать каждый водоем.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",2)
~ GOTO 119
  IF ~~ THEN REPLY #30836 /* ~Это загадка или что-то подобное?~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",2)
~ GOTO 120
  IF ~~ THEN REPLY #30837 /* ~Сейчас не самое подходящее время для этого, Расаад.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",1)
SetGlobalTimer("RASAAD_ROMANCE_TIMER1","LOCALS",ONE_DAY)
~ EXIT
END

IF ~~ THEN BEGIN 118 // from: 117.0
  SAY #30838 /* ~Действительно очень красиво, еще и освещается всегда по-разному.~ [RSR102] */
  IF ~~ THEN GOTO 121
END

IF ~~ THEN BEGIN 119 // from: 117.1
  SAY #30839 /* ~Даже когда нет времени, надо сделать паузу, чтобы мысли отразить... прошу прощения за игру слов.~ [RSR103] */
  IF ~~ THEN GOTO 121
END

IF ~~ THEN BEGIN 120 // from: 117.2
  SAY #30840 /* ~В некотором роде это загадка, ведь луна не излучает своего света.~ [RSR104] */
  IF ~~ THEN GOTO 121
END

IF ~~ THEN BEGIN 121 // from: 118.0 119.0 120.0
  SAY #30841 /* ~То, что мы видим, как лунный свет изначально идет от солнца. От луны этот свет отражается на воде и только потом доходит до нас.~ [RSR105] */
  IF ~~ THEN REPLY #30842 /* ~И что же в этом такого особенного?~ */ GOTO 122
  IF ~  CheckStatGT(Player1,11,WIS)
~ THEN REPLY #30843 /* ~Ты же сам говорил, что всё взаимосвязано между собой.~ */ GOTO 123
  IF ~~ THEN REPLY #30844 /* ~Ты начинаешь больше походить на астронома, а не монаха.~ */ GOTO 124
END

IF ~~ THEN BEGIN 122 // from: 121.0
  SAY #30845 /* ~В конце концов, свет объединяет всех нас.~ [RSR106] */
  IF ~  !InParty("Viconia")
~ THEN GOTO 132
  IF ~  InParty("Viconia")
~ THEN EXTERN ~VICONJ~ 20
END

IF ~~ THEN BEGIN 123 // from: 121.1
  SAY #30846 /* ~Я знал, что ты поймешь. В конце концов, свет объединяет всех нас.~ [RSR107] */
  IF ~  !InParty("Viconia")
~ THEN GOTO 132
  IF ~  InParty("Viconia")
~ THEN EXTERN ~VICONJ~ 20
END

IF ~~ THEN BEGIN 124 // from: 121.2
  SAY #30847 /* ~Мое обучение в монастыре Солнечной Души включало в себя частое созерцание неба. Наблюдая за движением звезд, луны, шардов Селуне, я смог осознать, что свет объединяет всех нас.~ [RSR108] */
  IF ~  !InParty("Viconia")
~ THEN GOTO 132
  IF ~  InParty("Viconia")
~ THEN EXTERN ~VICONJ~ 20
END

IF ~~ THEN BEGIN 125 // from:
  SAY #30849 /* ~Нет, нет, конечно же, нет. Ведь обитатели Андердарка обделены как солнечным, так и лунным светом.~ [RSR108b] */
  IF ~~ THEN EXTERN ~VICONJ~ 21
END

IF ~~ THEN BEGIN 126 // from:
  SAY #30851 /* ~Тьма — это пустота, отсутствие тепла, понимания и человечности.~ [RSR108d] */
  IF ~~ THEN EXTERN ~VICONJ~ 22
END

IF ~~ THEN BEGIN 127 // from:
  SAY #30859 /* ~Если ты имеешь в виду ее точку зрения о человеческой высокомерности, я согласен, что все мы в какой-то степени поражены этим недостатком. Что же касается ее поклонения Шар, я никогда не склонюсь перед пустотой.~ [RSR108g] */
  IF ~~ THEN EXTERN ~VICONJ~ 24
END

IF ~~ THEN BEGIN 128 // from:
  SAY #30861 /* ~Я... я думаю, пришло время для моих медитаций.~ [RSR108j] */
  IF ~~ THEN EXTERN ~VICONJ~ 25
END

IF ~~ THEN BEGIN 129 // from:
  SAY #30876 /* ~Сексуального?.. Но ничего же не было... хм...~ [RSR108r] */
  IF ~~ THEN GOTO 130
END

IF ~~ THEN BEGIN 130 // from: 129.0
  SAY #30877 /* ~Я говорил о лунном свете... и... и отражении...~ [RSR109] */
  IF ~~ THEN REPLY #30878 /* ~Разговор окончен.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ EXIT
  IF ~~ THEN REPLY #30879 /* ~Продолжай. Рассказывай дальше.~ */ GOTO 132
  IF ~~ THEN REPLY #30880 /* ~Кажется, ты растерялся. Думаю, тебе надо помедитировать, прежде чем продолжить снова.~ */ GOTO 131
END

IF ~~ THEN BEGIN 131 // from: 130.2
  SAY #30881 /* ~Да, конечно. Прости за неловкие слова.~ [RSR110] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 132 // from: 122.0 123.0 124.0 130.1
  SAY #30882 /* ~Как говорят монахи Суни, солнце посылает луне воздушный поцелуй, а луна посылает этот поцелуй нам. С этим мой Орден согласен: самый приятный свет — это тот, который мы отражаем от других.~ [RSR111] */
  IF ~~ THEN REPLY #30883 /* ~А что насчет твоего собственного света?~ */ GOTO 133
  IF ~~ THEN REPLY #30884 /* ~Хочешь сказать, что я сияю?~ */ GOTO 138
  IF ~~ THEN REPLY #30885 /* ~Если собираешься вскружить мне голову всей этой поэзией, то мне сейчас не до этого, пора заняться делами.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 134
END

IF ~~ THEN BEGIN 133 // from: 132.0
  SAY #30886 /* ~Я стараюсь жить по догматам монахов Солнечной Души. Я молюсь, чтобы мой свет раскрывал истину во тьме, помогал нуждающимся и подчинялся лишь справедливой власти.~ [RSR112] */
  IF ~~ THEN REPLY #30887 /* ~Это достойно восхищения. А ты видишь, какой свет исходит от меня?~ */ GOTO 137
  IF ~~ THEN REPLY #30888 /* ~Погоди-ка. Ты пытаешься заманить меня в этот свой культ?~ */ GOTO 135
  IF ~~ THEN REPLY #30889 /* ~*зевает* Прости, это всё?~ */ GOTO 136
END

IF ~~ THEN BEGIN 134 // from: 132.2
  SAY #30890 /* ~Что? Нет! Я не это... Ты меня дразнишь, да?~ [RSR113] */
  IF ~~ THEN REPLY #30891 /* ~Да, просто дразню. Ты вроде собирался что-то рассказать про мой внутренний свет.~ */ GOTO 137
  IF ~~ THEN REPLY #30892 /* ~Погоди-ка. Ты пытаешься заманить меня в этот свой культ?~ */ GOTO 135
  IF ~~ THEN REPLY #30893 /* ~*зевает* Прости, это всё?~ */ GOTO 136
END

IF ~~ THEN BEGIN 135 // from: 133.1 134.1
  SAY #30894 /* ~Заманить тебя?.. В культ? Нет, я... Прости, что произвел на тебя неправильное впечатление. Мне просто было интересно... неважно. Пожалуйста, забудь всё, что я сказал.~ [RSR114] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 136 // from: 133.2 134.2
  SAY #30895 /* ~Да, я, э-э... Думаю, это всё. Прости, что утомил тебя.~ [RSR115] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 137 // from: 133.0 134.0
  SAY #30896 /* ~Твой внутренний свет? Честно говоря, я думал об этом, и я, э-э...~ [RSR120] */
  IF ~  !CheckStatGT(Player1,13,WIS)
!CheckStatGT(Player1,13,INT)
!CheckStatGT(Player1,13,CHR)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 142
  IF ~  !CheckStatGT(Player1,15,CHR)
!CheckStatGT(Player1,13,WIS)
!CheckStatGT(Player1,13,INT)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 141
  IF ~  !CheckStatGT(Player1,15,INT)
!CheckStatGT(Player1,15,CHR)
!CheckStatGT(Player1,13,WIS)
CheckStatGT(Player1,13,INT)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 140
  IF ~  !CheckStatGT(Player1,15,WIS)
!CheckStatGT(Player1,15,INT)
!CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,13,WIS)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 139
  IF ~  !CheckStatGT(Player1,17,CHR)
!CheckStatGT(Player1,15,WIS)
!CheckStatGT(Player1,15,INT)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 141
  IF ~  !CheckStatGT(Player1,17,INT)
!CheckStatGT(Player1,17,CHR)
!CheckStatGT(Player1,15,WIS)
CheckStatGT(Player1,15,INT)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 140
  IF ~  !CheckStatGT(Player1,17,WIS)
!CheckStatGT(Player1,17,INT)
!CheckStatGT(Player1,17,CHR)
CheckStatGT(Player1,15,WIS)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 139
  IF ~  !CheckStatGT(Player1,17,WIS)
!CheckStatGT(Player1,17,INT)
CheckStatGT(Player1,17,CHR)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 141
  IF ~  !CheckStatGT(Player1,17,WIS)
CheckStatGT(Player1,17,INT)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 140
  IF ~  CheckStatGT(Player1,17,WIS)
~ THEN REPLY #30898 /* ~Да?~ */ GOTO 139
END

IF ~~ THEN BEGIN 138 // from: 132.1
  SAY #30907 /* ~Нет! То есть, да! В смысле я говорил образно, но ты также очень... очень... э-э...~ [RSR121] */
  IF ~  !CheckStatGT(Player1,13,WIS)
!CheckStatGT(Player1,13,INT)
!CheckStatGT(Player1,13,CHR)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 142
  IF ~  !CheckStatGT(Player1,15,CHR)
!CheckStatGT(Player1,13,WIS)
!CheckStatGT(Player1,13,INT)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 141
  IF ~  !CheckStatGT(Player1,15,INT)
!CheckStatGT(Player1,15,CHR)
!CheckStatGT(Player1,13,WIS)
CheckStatGT(Player1,13,INT)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 140
  IF ~  !CheckStatGT(Player1,15,WIS)
!CheckStatGT(Player1,15,INT)
!CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,13,WIS)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 139
  IF ~  !CheckStatGT(Player1,17,CHR)
!CheckStatGT(Player1,15,WIS)
!CheckStatGT(Player1,15,INT)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 141
  IF ~  !CheckStatGT(Player1,17,INT)
!CheckStatGT(Player1,17,CHR)
!CheckStatGT(Player1,15,WIS)
CheckStatGT(Player1,15,INT)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 140
  IF ~  !CheckStatGT(Player1,17,WIS)
!CheckStatGT(Player1,17,INT)
!CheckStatGT(Player1,17,CHR)
CheckStatGT(Player1,15,WIS)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 139
  IF ~  !CheckStatGT(Player1,17,WIS)
!CheckStatGT(Player1,17,INT)
CheckStatGT(Player1,17,CHR)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 141
  IF ~  !CheckStatGT(Player1,17,WIS)
CheckStatGT(Player1,17,INT)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 140
  IF ~  CheckStatGT(Player1,17,WIS)
~ THEN REPLY #30908 /* ~Да?~ */ GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 137.3 137.6 137.9 138.3 138.6 138.9
  SAY #30918 /* ~Твоя проницательность открывает во тьме путь, которым должны следовать все остальные.~ [RSR122] */
  IF ~~ THEN REPLY #30919 /* ~Я нравлюсь тебе за свою проницательность?~ */ GOTO 146
  IF ~~ THEN REPLY #30920 /* ~Но ты также не мог не отметить мою ослепительную красоту, верно?~ */ GOTO 143
  IF ~~ THEN REPLY #30921 /* ~Спасибо, Расаад. Ты тоже ничего.~ */ GOTO 144
  IF ~~ THEN REPLY #30922 /* ~А теперь, когда ты вот так подмазался ко мне, говори, чего ты на самом деле хочешь?~ */ GOTO 145
END

IF ~~ THEN BEGIN 140 // from: 137.2 137.5 137.8 138.2 138.5 138.8
  SAY #30923 /* ~Твой яркий ум, как путеводная звезда, за которой должны следовать все остальные.~ [RSR123] */
  IF ~~ THEN REPLY #30924 /* ~Я нравлюсь тебе за свой ум?~ */ GOTO 146
  IF ~~ THEN REPLY #30925 /* ~Но ты также не мог не отметить мою ослепительную красоту, верно?~ */ GOTO 143
  IF ~~ THEN REPLY #30926 /* ~Спасибо, Расаад. Ты тоже ничего.~ */ GOTO 144
  IF ~~ THEN REPLY #30927 /* ~А теперь, когда ты вот так подмазался ко мне, говори, чего ты на самом деле хочешь?~ */ GOTO 145
END

IF ~~ THEN BEGIN 141 // from: 137.1 137.4 137.7 138.1 138.4 138.7
  SAY #30928 /* ~Твое обаяние притягивает к тебе всех еще ближе.~ [RSR124] */
  IF ~~ THEN REPLY #30929 /* ~Я нравлюсь тебе за свое обаяние?~ */ GOTO 146
  IF ~~ THEN REPLY #30930 /* ~Но ты также не мог не отметить мою ослепительную красоту, верно?~ */ GOTO 143
  IF ~~ THEN REPLY #30931 /* ~Спасибо, Расаад. Ты тоже ничего.~ */ GOTO 144
  IF ~~ THEN REPLY #30932 /* ~А теперь, когда ты вот так подмазался ко мне, говори, чего ты на самом деле хочешь?~ */ GOTO 145
END

IF ~~ THEN BEGIN 142 // from: 137.0 138.0
  SAY #30933 /* ~Доброта и милосердие, которое ты проявляешь к другим, намного прекраснее лунного света.~ [RSR125] */
  IF ~~ THEN REPLY #30934 /* ~Я нравлюсь тебе за свою доброту?~ */ GOTO 146
  IF ~~ THEN REPLY #30935 /* ~Но ты также не мог не отметить мою ослепительную красоту, верно?~ */ GOTO 143
  IF ~~ THEN REPLY #30936 /* ~Спасибо, Расаад. Ты тоже ничего.~ */ GOTO 144
  IF ~~ THEN REPLY #30937 /* ~А теперь, когда ты вот так подмазался ко мне, говори, чего ты на самом деле хочешь?~ */ GOTO 145
END

IF ~~ THEN BEGIN 143 // from: 139.1 140.1 141.1 142.1
  SAY #30938 /* ~Что? Я... Ты опять дразнишь меня, да?~ [RSR126] */
  IF ~~ THEN REPLY #30939 /* ~Только потому, что ты нравишься мне, Расаад.~ */ GOTO 147
  IF ~~ THEN REPLY #30940 /* ~Ты действительно не можешь различить, когда я шучу, а когда нет?~ */ GOTO 148
  IF ~~ THEN REPLY #30941 /* ~Может, да. А может, нет. Вопрос в том, поймешь ли ты это, прежде чем я успею запрыгнуть на тебя!~ */ GOTO 149
END

IF ~~ THEN BEGIN 144 // from: 139.2 140.2 141.2 142.2
  SAY #30942 /* ~Я... э-э... спасибо, <CHARNAME>. Значит ли услышанное от тебя... Ты опять дразнишь меня, да?~ [RSR127] */
  IF ~~ THEN REPLY #30943 /* ~Только потому, что ты нравишься мне, Расаад.~ */ GOTO 147
  IF ~~ THEN REPLY #30944 /* ~Ты действительно не можешь различить, когда я шучу, а когда нет?~ */ GOTO 148
  IF ~~ THEN REPLY #30945 /* ~Может, да. А может, нет. Вопрос в том, поймешь ли ты это, прежде чем я успею запрыгнуть на тебя!~ */ GOTO 149
END

IF ~~ THEN BEGIN 145 // from: 139.3 140.3 141.3 142.3
  SAY #30946 /* ~Подмазался к тебе?.. Уверяю, у меня нет никаких скрытых... Ты опять дразнишь меня, да?~ [RSR128] */
  IF ~~ THEN REPLY #30947 /* ~Только потому, что ты нравишься мне, Расаад.~ */ GOTO 147
  IF ~~ THEN REPLY #30948 /* ~Ты действительно не можешь различить, когда я шучу, а когда нет?~ */ GOTO 148
  IF ~~ THEN REPLY #30949 /* ~Может, да. А может, нет. Вопрос в том, поймешь ли ты это, прежде чем я успею запрыгнуть на тебя!~ */ GOTO 149
END

IF ~~ THEN BEGIN 146 // from: 139.0 140.0 141.0 142.0
  SAY #30950 /* ~Помимо остальных твоих качеств, да. Для меня благословение быть знакомым с кем-то вроде тебя.~ [RSR129] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 147 // from: 143.0 144.0 145.0
  SAY #30951 /* ~Потому что нравлюсь тебе? Это еще одна причина, почему для меня благословение быть знакомым с кем-то вроде тебя.~ [RSR130] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 148 // from: 143.1 144.1 145.1
  SAY #30952 /* ~Нет, ты постоянно чем-то удивляешь меня. Думаю, это одна из многих причин, почему для меня благословение быть знакомым с кем-то вроде тебя.~ [RSR131] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 149 // from: 143.2 144.2 145.2
  SAY #30953 /* ~Ха-ха! Теперь ты точно дразнишься. Ты... ВЕДЬ дразнишься, да? Да?~ [RSR132] */
  IF ~~ THEN EXIT
END

IF WEIGHT #14 /* Triggers after states #: 191 even though they appear after this state */
~  Global("RASAAD_ROMANCE","GLOBAL",2)
GlobalTimerExpired("RASAAD_ROMANCE_TIMER2","LOCALS")
~ THEN BEGIN 150 // from:
  SAY #30954 /* ~Этот Соррем хотел присоединиться к монахам Темной Луны, убийцам, погубившим моего брата. И как бы я ни старался успокоить свое сердце, оно всё равно колотится от ярости.~ [RSR201] */
  IF ~~ THEN REPLY #30955 /* ~Мне жаль, Расаад. Я догадываюсь, что ты чувствуешь.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",3)
~ GOTO 151
  IF ~~ THEN REPLY #30956 /* ~И естественно ты хочешь отомстить.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",3)
~ GOTO 152
  IF ~~ THEN REPLY #30957 /* ~Смирись с этим. Нам есть чем заняться.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 153
END

IF ~~ THEN BEGIN 151 // from: 150.0
  SAY #30958 /* ~Из-за своего гнева я и забыл, что ты тоже сирота. Пожалуйста, прости меня за такой эгоизм.~ [RSR202] */
  IF ~~ THEN REPLY #30959 /* ~Ты не эгоистичен. Ты имеешь полное право на гнев. Важно лишь не позволить этому гневу изменить тебя в худшую сторону.~ */ GOTO 154
  IF ~~ THEN REPLY #30960 /* ~Может мы и потеряли своих родных, но пока есть друзья, мы никогда не будем одиноки в этом мире.~ */ GOTO 155
  IF ~~ THEN REPLY #30961 /* ~Ладно, прощаю, но только на этот раз. Не все вокруг тебя вертится, знаешь ли.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 153
END

IF ~~ THEN BEGIN 152 // from: 150.1
  SAY #30962 /* ~Нет! Месть только снова нарушит равновесие. Мне нужно время, чтобы разобраться со своими чувствами. Эти убийцы из Культа Темной Луны погубили Гамаза, моего единственного брата.~ [RSR203] */
  IF ~~ THEN REPLY #30963 /* ~Выжди сколько тебе нужно, Расаад. Если бы...~ */ GOTO 156
  IF ~~ THEN REPLY #30964 /* ~Если хочешь поговорить о своем брате...~ */ GOTO 156
  IF ~~ THEN REPLY #30965 /* ~Раз всё обсудили, пошли дальше.~ */ EXIT
END

IF ~~ THEN BEGIN 153 // from: 150.2 151.2
  SAY #30966 /* ~Я... Конечно же, ты всё говоришь верно. Я здесь, чтобы помогать тебе, а не отвлекать своими эгоистичными желаниями.~ [RSR204] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 154 // from: 151.0
  SAY #30967 /* ~Твои... твои слова напомнили мне об одном уроке, о котором никогда не следует забывать, даже в гневе. Спасибо, <CHARNAME>. Ты даже не представляешь, как я ценю твою дружбу.~ [RSR205] */
  IF ~~ THEN REPLY #30968 /* ~Я всегда рядом, если захочешь поговорить...~ */ GOTO 156
  IF ~~ THEN REPLY #30969 /* ~Если хочешь поговорить о своем брате...~ */ GOTO 156
  IF ~~ THEN REPLY #30970 /* ~Раз всё обсудили, пошли дальше.~ */ EXIT
END

IF ~~ THEN BEGIN 155 // from: 151.1
  SAY #30971 /* ~Так и есть, ну конечно. Я не должен поддаваться отчаянию. Пусть полная тень Шар и охватывает луну каждый месяц, но улыбка Селуне всегда появляется вновь.~ [RSR206] */
  IF ~~ THEN REPLY #30972 /* ~Выговориться иногда помогает...~ */ GOTO 156
  IF ~~ THEN REPLY #30973 /* ~Если хочешь поговорить о своем брате...~ */ GOTO 156
  IF ~~ THEN REPLY #30974 /* ~Раз всё обсудили, пошли дальше.~ */ EXIT
END

IF ~~ THEN BEGIN 156 // from: 152.0 152.1 154.0 154.1 155.0 155.1
  SAY #30975 /* ~Если бы я просто одолел Гамаза, он был бы еще жив!~ [RSR207] */
  IF ~~ THEN REPLY #30976 /* ~Не вини себя... Погоди-ка. Ты сказал: «Если бы ты просто одолел его»?~ */ GOTO 157
  IF ~~ THEN REPLY #30977 /* ~Это какой-то мистический парадокс, который ты изучил в монастыре?~ */ GOTO 157
  IF ~~ THEN REPLY #30978 /* ~Что ты скрываешь от меня?~ */ GOTO 157
END

IF ~~ THEN BEGIN 157 // from: 156.0 156.1 156.2
  SAY #30979 /* ~Я имел в виду, что должен был больше помогать Гамазу. Он всегда стремился быть лучшим. Будь я лучше своего брата, он бы больше тренировался и возможно смог бы отбиться от нападавших.~ [RSR208] */
  IF ~~ THEN REPLY #30980 /* ~Ты можешь делиться со мной чем угодно, Расаад, в любое время, когда захочешь об этом поговорить.~ */ GOTO 158
  IF ~~ THEN REPLY #30981 /* ~В этом уж точно нет твоей вины. Не сомневаюсь, ты был лучшим братом и знал, как...~ */ GOTO 159
  IF ~~ THEN REPLY #30982 /* ~Это не может быть вся история. Рассказывай остальное. Прямо сейчас.~ */ GOTO 160
END

IF ~~ THEN BEGIN 158 // from: 157.0
  SAY #30983 /* ~Кажется, ты всегда всё понимаешь прежде, чем я что-то скажу. Спасибо тебе, <CHARNAME>.~ [RSR209] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 159 // from: 157.1
  SAY #30984 /* ~Ты ничего не знаешь об этом! Я... прости меня, <CHARNAME>. Воспоминания о моем брате заводят меня лишь в тень. Мне надо помедитировать и восстановить свой внутренний свет.~ [RSR210] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 160 // from: 157.2
  SAY #30985 /* ~Нет. Мне нелегко отказать тебе в этом, <CHARNAME>, но я должен поразмыслить над тенями в своей душе.~ [RSR211] */
  IF ~~ THEN EXIT
END

IF WEIGHT #15 /* Triggers after states #: 191 even though they appear after this state */
~  Global("RASAAD_ROMANCE","GLOBAL",3)
GlobalTimerExpired("RASAAD_ROMANCE_TIMER3","LOCALS")
~ THEN BEGIN 161 // from:
  SAY #30986 /* ~Даже в тени смерти моего брата я чувствую, что действительно благословлен светом Селуне.~ [RSR301] */
  IF ~~ THEN REPLY #30987 /* ~Потому что сила твоей богини позволила тебе победить Гамаза?~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",4)
~ GOTO 162
  IF ~~ THEN REPLY #30988 /* ~Потому что ты путешествуешь со мной, верно?~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",4)
~ GOTO 162
  IF ~~ THEN REPLY #30989 /* ~Почему?~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",4)
~ GOTO 162
END

IF ~~ THEN BEGIN 162 // from: 161.0 161.1 161.2
  SAY #30990 /* ~Даже учитывая всё, чему меня обучили в Монастыре Луны, я не смог бы победить Гамаза и его монахов Темной Луны без тебя.~ [RSR302] */
  IF ~~ THEN REPLY #30991 /* ~Так ты ценишь меня за боевые качества?~ */ GOTO 163
  IF ~~ THEN REPLY #30992 /* ~Тебе повезло, что мне оказался нужен монах.~ */ GOTO 164
  IF ~~ THEN REPLY #30993 /* ~Это получилось само собой. Не стоит на этом заострять внимание.~ */ GOTO 164
END

IF ~~ THEN BEGIN 163 // from: 162.0
  SAY #30994 /* ~Твои боевые навыки невероятны, но еще больше я восхищаюсь твоей помощью всем тем, кто не имеет такой же силы. Ты вдохновляешь меня.~ [RSR303] */
  IF ~~ THEN REPLY #30995 /* ~Ты тоже меня вдохновляешь, Расаад.~ */ GOTO 165
  IF ~~ THEN REPLY #30996 /* ~Да, именно так я воздействую на окружающих.~ */ GOTO 164
  IF ~~ THEN REPLY #30997 /* ~Потрясающе. А теперь, более важное есть что сказать?~ */ GOTO 166
END

IF ~~ THEN BEGIN 164 // from: 162.1 162.2 163.1
  SAY #30998 /* ~Я уже начинаю ценить твое чувство юмора. Только встретив тебя, я понял, что смогу казаться более... ну...~ [RSR304] */
  IF ~~ THEN REPLY #30999 /* ~Решительным?~ */ GOTO 167
  IF ~~ THEN REPLY #31000 /* ~Высокомерным?~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 168
  IF ~~ THEN REPLY #31001 /* ~Самодовольным?~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 169
END

IF ~~ THEN BEGIN 165 // from: 163.0
  SAY #31002 /* ~Я? И чем же?~ [RSR305] */
  IF ~~ THEN REPLY #31003 /* ~Своим стремлением всегда делать другим добро, даже когда это трудно.~ */ GOTO 187
  IF ~~ THEN REPLY #31004 /* ~Своим эффектным ответным ударом с разворота. Можешь показать мне, как он делается?~ */ GOTO 185
  IF ~~ THEN REPLY #31005 /* ~Своей чистоплотностью. Мне не доводилось видеть, чтобы ты брился, но твоя лысая голова всегда гладкая, как яйцо!~ */ GOTO 186
END

IF ~~ THEN BEGIN 166 // from: 163.2
  SAY #31006 /* ~Думаю, нет. Прости, что беспокою тебя.~ [RSR306] */
  IF ~~ THEN DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ EXIT
END

IF ~~ THEN BEGIN 167 // from: 164.0
  SAY #31007 /* ~Верно. Я не знал покоя с тех пор, как счел Гамаза убитым. Это ведь неправильно, что его смерть доставила мне нечто вроде облегчения?~ [RSR307] */
  IF ~~ THEN REPLY #31008 /* ~Не знать судьбу своего брата должно быть гораздо хуже, чем узнать правду.~ */ GOTO 170
  IF ~~ THEN REPLY #31009 /* ~Понятия не имею. Самоанализом пусть монахи занимаются. Разве это не ваша специализация?~ */ GOTO 171
  IF ~~ THEN REPLY #31010 /* ~Нет, Расаад. Гамаз перешел на сторону зла. Его смерть — это благо.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 172
END

IF ~~ THEN BEGIN 168 // from: 164.1
  SAY #31011 /* ~Считаешь меня высокомерным? Никогда не замечал в своем характере именно этого недостатка.~ [RSR308] */
  IF ~~ THEN REPLY #31012 /* ~Это очевидно для всех. Я не говорю, что кто-то смеется за твоей спиной. Просто говорю, что такие разговоры были.~ */ GOTO 171
  IF ~~ THEN REPLY #31013 /* ~Я же шучу! Твой единственный настоящий недостаток — это твое чувство юмора. То есть его полное отсутствие.~ */ GOTO 171
  IF ~~ THEN REPLY #31014 /* ~Возможно, тебе стоит немного подумать над этим.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 173
END

IF ~~ THEN BEGIN 169 // from: 164.2
  SAY #31015 /* ~Я правда кажусь самодовольным? Не только ты так считаешь, но я никогда не слышал такой критики от друзей.~ [RSR309] */
  IF ~~ THEN REPLY #31016 /* ~Ты самый самовлюбленный монах, который мне когда-либо встречался.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 174
  IF ~~ THEN REPLY #31017 /* ~Пожалуй, «самодовольный» слишком сильно сказано, но тебе не помешает немного развеяться. Мир состоит не только из света и тьмы. Между ними тоже много чего есть.~ */ GOTO 175
  IF ~~ THEN REPLY #31018 /* ~Возможно, тебе стоит немного подумать над этим.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 173
END

IF ~~ THEN BEGIN 170 // from: 167.0
  SAY #31019 /* ~Верно говоришь. Неуверенность сбила с толку мою душу даже больше, чем осознание того, что мой брат перешел на сторону зла.~ [RSR310] */
  IF ~~ THEN REPLY #31020 /* ~Теперь, когда всё кончено, можешь дальше жить своей жизнью.~ */ GOTO 188
  IF ~~ THEN REPLY #31021 /* ~Забудь о прошлом. Пора жить настоящим, и даже возможно немного развлечься.~ */ GOTO 188
  IF ~~ THEN REPLY #31022 /* ~Теперь, когда всё улажено, можешь перестать горевать.~ */ GOTO 174
END

IF ~~ THEN BEGIN 171 // from: 167.1 168.0 168.1
  SAY #31023 /* ~Пожалуй, это дельное замечание. Я... Ты ведь снова шутишь, да?~ [RSR311] */
  IF ~~ THEN REPLY #31024 /* ~Да.~ [RS_31024] */ GOTO 176
  IF ~~ THEN REPLY #31025 /* ~Нет.~ */ GOTO 176
  IF ~~ THEN REPLY #31026 /* ~Возможно.~ */ GOTO 176
END

IF ~~ THEN BEGIN 172 // from: 167.2
  SAY #31027 /* ~Я не могу в это поверить. Хотя Гамаз и примкнул к Культу Темной Луны, большая часть его жизни была посвящена добру. Это, несомненно, всё еще имеет значение.~ [RSR312] */
  IF ~~ THEN REPLY #31028 /* ~Если только ты должен сказать это самому себе... *пожимает плечами*~ */ GOTO 174
  IF ~~ THEN REPLY #31029 /* ~Откуда мне знать? У меня вроде не было опыта общения со злыми кровными братьями.~ */ GOTO 174
  IF ~~ THEN REPLY #31030 /* ~Гамаз перечеркнул все свои добрые дела, перейдя на сторону зла. Теперь он проклят.~ */ DO ~SetGlobal("RASAAD_ROMANCE","GLOBAL",-1)
~ GOTO 174
END

IF ~~ THEN BEGIN 173 // from: 168.2 169.2 175.2 185.2 186.2
  SAY #31031 /* ~Да, конечно. Я поразмыслю над этим.~ [RSR313] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 174 // from: 169.0 170.2 172.0 172.1 172.2
  SAY #31032 /* ~Раз ты так считаешь... Я должен поразмыслить над этим.~ [RSR314] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 175 // from: 169.1
  SAY #31033 /* ~Ты говоришь мудро. Я считаю точно так же, но возможно, мои действия не совсем верно отражают мои мысли.~ [RSR315] */
  IF ~~ THEN REPLY #31034 /* ~У всех свои недостатки.~ */ GOTO 177
  IF ~~ THEN REPLY #31035 /* ~Но с другой стороны кто я, чтобы тебя судить? У меня своих недостатков полно.~ */ GOTO 177
  IF ~~ THEN REPLY #31036 /* ~Возможно, тебе стоит немного подумать над этим.~ */ GOTO 173
END

IF ~~ THEN BEGIN 176 // from: 171.0 171.1 171.2 185.0 185.1 186.0 186.1 187.0 187.1 188.0
  SAY #31037 /* ~На сей раз ты явно шутишь! Возможно, с твоей помощью я еще смогу развить свое чувство юмора.~ [RSR316] */
  IF ~~ THEN REPLY #31038 /* ~С удовольствием помогу тебе в этом.~ */ GOTO 180
  IF ~~ THEN REPLY #31039 /* ~Договорились. Для начала хочу посмотреть, как ты сделаешь по 100 отжиманий и приседаний. И прежде всего тебе лучше снять рубашку.~ */ GOTO 181
  IF ~~ THEN REPLY #31040 /* ~Даже не знаю. Ты мог бы добиться больших успехов, присоединившись к какому-нибудь цирку и поучившись этому у клоунов.~ */ GOTO 182
END

IF ~~ THEN BEGIN 177 // from: 175.0 175.1
  SAY #31041 /* ~Среди всех, кого я встречал на своем пути, у тебя, безусловно, меньше всего недостатков.~ [RSR317] */
  IF ~~ THEN REPLY #31042 /* ~Не знай я тебя лучше, Расаад, мне бы почудилось, что ты влюбился в меня.~ */ GOTO 178
  IF ~~ THEN REPLY #31043 /* ~Лестью ты ничего не добьешься, мой собрат по оружию.~ */ GOTO 179
  IF ~~ THEN REPLY #31044 /* ~Лестью ты ничего... Хотя, дай-ка подумать над этим.~ */ GOTO 179
END

IF ~~ THEN BEGIN 178 // from: 177.0
  SAY #31045 /* ~Ну, мне... Вдруг стало очень жарко. Тебе... тебе не жарко? Думаю, нам пора идти дальше.~ [RSR318] */
  IF ~~ THEN REPLY #31046 /* ~Хорошая идея. Пошли.~ */ EXIT
  IF ~~ THEN REPLY #31047 /* ~*вздыхает*~ */ EXIT
END

IF ~~ THEN BEGIN 179 // from: 177.1 177.2 187.2 188.2
  SAY #31048 /* ~Я не хотел показаться неискренним! Я лишь хотел сказать...~ [RSR319] */
  IF ~~ THEN REPLY #31049 /* ~Не волнуйся, Расаад. Я знаю, что ты хотел сказать.~ */ GOTO 183
  IF ~~ THEN REPLY #31050 /* ~Расслабься, Расаад. Я не собираюсь к тебе докапываться. Пока что.~ */ GOTO 184
END

IF ~~ THEN BEGIN 180 // from: 176.0
  SAY #31051 /* ~Превосходно! Когда придумаю что-нибудь смешное, обязательно поделюсь с тобой.~ [RSR320] */
  IF ~~ THEN REPLY #31052 /* ~Отлично!~ */ EXIT
  IF ~~ THEN REPLY #31053 /* ~Ох-ох-ох.~ */ EXIT
END

IF ~~ THEN BEGIN 181 // from: 176.1
  SAY #31054 /* ~Не понимаю, как... Ах! Ты само остроумие. Когда придумаю что-нибудь смешное, обязательно поделюсь с тобой.~ [RSR321] */
  IF ~~ THEN REPLY #31055 /* ~Отлично!~ */ EXIT
  IF ~~ THEN REPLY #31056 /* ~Ох-ох-ох.~ */ EXIT
END

IF ~~ THEN BEGIN 182 // from: 176.2
  SAY #31057 /* ~Но я всегда считал клоунов страшноватыми... Нет, я понял! Это еще одна из твоих великолепных шуток. Когда придумаю что-нибудь смешное, обязательно поделюсь с тобой.~ [RSR322] */
  IF ~~ THEN REPLY #31055 /* ~Отлично!~ */ EXIT
  IF ~~ THEN REPLY #31056 /* ~Ох-ох-ох.~ */ EXIT
END

IF ~~ THEN BEGIN 183 // from: 179.0
  SAY #31060 /* ~Знаешь? Хм.~ [RSR323] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 184 // from: 179.1
  SAY #31061 /* ~Конечно. Всё время в твоем распоряжении. Хм.~ [RSR324] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 185 // from: 165.1
  SAY #31062 /* ~О чём речь! Сначала надо принять стойку лошади, то есть твои ноги должны быть вот в таком положении. После этого ты... Почему ты смеешься?~ [RSR325] */
  IF ~~ THEN REPLY #31063 /* ~А если тебе скажут прыгнуть в озеро, ты прыгнешь?~ */ GOTO 176
  IF ~~ THEN REPLY #31064 /* ~А мне казалось, одна известная воровка уже присвоила себе титул «сама наивность».~ */ GOTO 176
  IF ~~ THEN REPLY #31065 /* ~Ох, просто так.~ */ GOTO 173
END

IF ~~ THEN BEGIN 186 // from: 165.2
  SAY #31066 /* ~Ну, естественно. Чистоплотность — это одно из самых важн... Почему ты смеешься?~ [RSR326] */
  IF ~~ THEN REPLY #31067 /* ~Задаюсь вопросом, что бы произошло, если бы кто-нибудь сказал тебе прыгнуть в озеро.~ */ GOTO 176
  IF ~~ THEN REPLY #31068 /* ~А мне казалось, одна известная воровка уже присвоила себе титул «сама наивность».~ */ GOTO 176
  IF ~~ THEN REPLY #31069 /* ~Ох, просто так.~ */ GOTO 173
END

IF ~~ THEN BEGIN 187 // from: 165.0
  SAY #31070 /* ~Гораздо легче понять, что правильно, когда путешествуешь с кем-то вроде тебя. Твой внутренний свет направляет меня, когда я сомневаюсь.~ [RSR327] */
  IF ~~ THEN REPLY #31071 /* ~Это я, луч надежды и славы. Меня стоило бы вкопать в землю как фонарь.~ */ GOTO 176
  IF ~~ THEN REPLY #31072 /* ~Ты тоже меня направляешь. Мы по очереди направляем друг друга.~ */ GOTO 176
  IF ~~ THEN REPLY #31073 /* ~Тебе не кажется, что ты всё слишком преувеличиваешь?~ */ GOTO 179
END

IF ~~ THEN BEGIN 188 // from: 170.0 170.1
  SAY #31074 /* ~Хоть я никогда и не забуду прошлого, лучше жить настоящим. И возможно вскоре... я начну задумываться о будущем.~ [RSR328] */
  IF ~~ THEN REPLY #31075 /* ~Смотри не запутайся во всех этих временах. А то еще перевозбудишься. Ты понял? Понял?~ */ GOTO 176
  IF ~~ THEN REPLY #31076 /* ~Каким бы ни было будущее, я точно знаю, что мы сможем встретить его вместе.~ */ GOTO 189
  IF ~~ THEN REPLY #31077 /* ~Не торопи события, Расаад. Ты начинаешь казаться каким-то прожигателем жизни.~ */ GOTO 179
END

IF ~~ THEN BEGIN 189 // from: 188.1
  SAY #31078 /* ~Зная это, во мне теплится надежда, что после недавнего противостояния тьме, скоро мы будем наслаждаться сиянием полной луны... вместе.~ [RSR329] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 190 // from:
  SAY #31909 /* ~Я считаю, что в принципе не важно, как пишется то или иное слово, главное с какой поразительной ловкостью он это произнес.~ [RS_31909] */
  IF ~~ THEN EXTERN ~BAELOTH~ 18
END

IF WEIGHT #2 ~  Global("bd_rsu101","OH3020",0)
~ THEN BEGIN 191 // from:
  SAY #32754 /* ~Видишь эти клетки? Судя по всему, их открыли совсем недавно.~ [RSU101] */
  IF ~~ THEN DO ~SetGlobal("bd_rsu101","OH3020",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Branwen")
~ THEN EXTERN ~BRANWJ~ 7
END
