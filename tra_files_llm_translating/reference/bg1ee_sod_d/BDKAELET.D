// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKAELET.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKAELET~

IF ~  Dead("BDANKH01")
AreaCheck("BD5100")
Global("bd_sdd318_drow_teens","bd5100",0)
~ THEN BEGIN 0 // from:
  SAY #41801 /* ~Балда! Нас могли убить, пока тебя занимал тот монстр.~ [BD41801] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",1)
~ EXTERN ~BDUMAR~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41806 /* ~Неужели нам придется говорить как поверхностные жители? Что ж, сейчас бы они выразили благодарность. Как утомительно. Ну, ладно, «благодарю» за спасение.~ [BD41806] */
  IF ~~ THEN REPLY #41807 /* ~Пожалуйста.~ */ EXTERN ~BDUMAR~ 1
  IF ~~ THEN REPLY #41808 /* ~Приятно спасти жизнь, а заодно преподать урок этикета на поверхности.~ */ EXTERN ~BDUMAR~ 1
  IF ~  GlobalGT("bd_sdd318_plot","bd5100",0)
~ THEN REPLY #41809 /* ~Я так понимаю, это вас ищет встреченная мною поисковая группа дроу.~ */ EXTERN ~BDUMAR~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66046 /* ~Идём отсюда!~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",3)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41833 /* ~Я — дочь одного из великих домов, а Умар — простой слуга. Тем не менее, он такой милый и забавный, что я решила, что он будет моим. Моя мать никогда не позволила бы нам быть вместе, поэтому мы сбежали. На поверхности мы создадим новый дом, и я могу делать с ним, что захочу.~ [BD41833] */
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",1)
~ THEN REPLY #69492 /* ~Вы свободны. Я уничтожил боевой отряд, который искал вас.~ */ DO ~SetGlobal("bd_sdd318_young_love","bd5100",1)
~ GOTO 13
  IF ~~ THEN REPLY #41834 /* ~Вы молоды, а юношеская любовь... или что-то у вас там еще... обычно мимолетна. Если вы будете следовать своему плану, то скорей всего пожалеете об этом.~ */ DO ~SetGlobal("bd_sdd318_young_love","bd5100",1)
~ GOTO 9
  IF ~~ THEN REPLY #41835 /* ~Это хуже всего.~ */ DO ~SetGlobal("bd_sdd318_young_love","bd5100",1)
~ GOTO 9
  IF ~~ THEN REPLY #41836 /* ~Любовь дурманит слабаков, которые ей поддаются.~ */ DO ~SetGlobal("bd_sdd318_young_love","bd5100",1)
~ EXTERN ~BDUMAR~ 10
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #41837 /* ~Баэлот, есть ли у тебя какой-либо совет для этой молодой пары?~ */ DO ~SetGlobal("bd_sdd318_young_love","bd5100",1)
~ EXTERN ~BDBAELOJ~ 26
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41838 /* ~Викония, ты можешь вразумить их?~ */ DO ~SetGlobal("bd_sdd318_young_love","bd5100",1)
~ EXTERN ~BDVICONJ~ 34
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41840 /* ~Баэлот? Колдун?~ */
  IF ~~ THEN EXTERN ~BDBAELOJ~ 27
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41849 /* ~Серьезно? Значит на поверхности мы тоже добьемся успеха, как и ты.~ */
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",1)
~ THEN REPLY #69493 /* ~Идите своей дорогой. Я уничтожил боевой отряд, который искал вас.~ */ GOTO 13
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #41869 /* ~Я не позволю вам умереть в темноте. Вы должны вернуться к своим семьям — так будет правильно.~ */ EXTERN ~BDUMAR~ 8
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #41869 /* ~Я не позволю вам умереть в темноте. Вы должны вернуться к своим семьям — так будет правильно.~ */ EXTERN ~BDUMAR~ 10
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #41870 /* ~Нет, так не пойдет, вы немедленно вернетесь к Шапур. Заканчивайте ныть и отправляйтесь к ней в северную пещеру.~ */ EXTERN ~BDUMAR~ 8
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
!CheckStatGT(Player1,13,STR)
~ THEN REPLY #41870 /* ~Нет, так не пойдет, вы немедленно вернетесь к Шапур. Заканчивайте ныть и отправляйтесь к ней в северную пещеру.~ */ EXTERN ~BDUMAR~ 10
  IF ~~ THEN REPLY #66049 /* ~Если ты не хочешь возвращаться домой, ты не должна этого делать. Я подумаю, как тебе помочь.~ */ EXTERN ~BDUMAR~ 10
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41856 /* ~Но ты это сделала, не так ли? У тебя получилось?~ */
  IF ~~ THEN EXTERN ~BDVICONJ~ 35
END

IF ~~ THEN BEGIN 7 // from:
  SAY #41860 /* ~Ох. Я понимаю.~ */
  IF ~~ THEN REPLY #41861 /* ~Викония говорит мудро.~ */ GOTO 8
  IF ~~ THEN REPLY #41862 /* ~Даже если я не вполне доверяю Виконии, теперь ты понимаешь, как тяжело ей было.~ */ GOTO 8
  IF ~~ THEN REPLY #41863 /* ~Довольно.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #41864 /* ~Возможно, мы не обдумали всё как следует.~ */
  IF ~~ THEN REPLY #41865 /* ~Любовь мешает здраво мыслить. Думаю, ты знаешь, что стоит делать.~ */ EXTERN ~BDUMAR~ 8
  IF ~~ THEN REPLY #41866 /* ~Я бы сказал<PRO_HIMHER>. Может мы уже пойдем?~ */ EXTERN ~BDUMAR~ 8
  IF ~~ THEN REPLY #41867 /* ~Наконец-то ты поняла.~ */ EXTERN ~BDUMAR~ 8
END

IF ~~ THEN BEGIN 9 // from: 3.1 3.2
  SAY #41868 /* ~Мне всё равно. Я не отдам Умара. Он будет рядом и сделает то, что я скажу.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #41869 /* ~Я не позволю вам умереть в темноте. Вы должны вернуться к своим семьям — так будет правильно.~ */ EXTERN ~BDUMAR~ 8
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #41869 /* ~Я не позволю вам умереть в темноте. Вы должны вернуться к своим семьям — так будет правильно.~ */ EXTERN ~BDUMAR~ 10
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #41870 /* ~Нет, так не пойдет, вы немедленно вернетесь к Шапур. Заканчивайте ныть и отправляйтесь к ней в северную пещеру.~ */ EXTERN ~BDUMAR~ 8
  IF ~  Global("bd_sdd318_plot","bd5100",3)
Global("bd_sdd318_drows_hostile","bd5100",0)
!CheckStatGT(Player1,13,STR)
~ THEN REPLY #41870 /* ~Нет, так не пойдет, вы немедленно вернетесь к Шапур. Заканчивайте ныть и отправляйтесь к ней в северную пещеру.~ */ EXTERN ~BDUMAR~ 10
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",1)
~ THEN REPLY #62574 /* ~Шапур и её отряд мертвы. Вы свободны.~ */ GOTO 13
  IF ~~ THEN REPLY #41872 /* ~Если это правда, то я не встану на пути у настоящей любви. Но убежать от тех, кто ищет вас, будет непросто.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41874 /* ~Это раздражает. Ладно, мы вернемся к нашим семьям, пока я не придумаю другой план. Будь готов, когда я тебя позову.~ */
  IF ~~ THEN EXTERN ~BDUMAR~ 9
END

IF ~~ THEN BEGIN 11 // from: 9.5
  SAY #41883 /* ~Должен быть способ сбежать от Шапур... ах! Придумала. Слушай... у каждого из нас есть эмблемы своего дома. Отнеси их Шапур и скажи, что мы погибли. После этой новости она должна вернуться в Андердарк.~ */
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",1)
~ THEN REPLY #69494 /* ~Нет нужды что-то докладывать Шапур. Я убил её, прежде чем нашёл вас.~ */ GOTO 13
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41884 /* ~Ты уверена, что выбрала правильный путь? На поверхности вам будет нелегко... Хорошо. Дайте мне эмблемы и уходите. Удачи вам.~ */ DO ~GiveItem("bdinsigr",LastTalkedToBy(Myself))
~ EXTERN ~BDUMAR~ 11
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41885 /* ~Ну, это лучше, чем ничего. Может быть, мне стоит их сначала окунуть в желудочный сок анкега.~ */ DO ~GiveItem("bdinsigr",LastTalkedToBy(Myself))
~ EXTERN ~BDUMAR~ 11
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
~ THEN REPLY #41886 /* ~Очень хорошо. Тогда идите и убедитесь, что Шапур и другие не смогут проследить за вами.~ */ DO ~GiveItem("bdinsigr",LastTalkedToBy(Myself))
~ EXTERN ~BDUMAR~ 11
END

IF ~~ THEN BEGIN 12 // from:
  SAY #41887 /* ~Мы готовы.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",2)
AddJournalEntry(61921,QUEST)
ActionOverride("bdumar",EscapeAreaMove("bd5100",1750,485,S))
EscapeAreaMove("bd5100",1700,485,S)
~ EXIT
  IF ~  Global("bd_sdd318_drows_hostile","bd5100",1)
~ THEN DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",2)
AddJournalEntry(69495,QUEST)
ActionOverride("bdumar",EscapeAreaMove("bd5100",1750,485,S))
EscapeAreaMove("bd5100",1700,485,S)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 3.0 5.0 9.4 11.0
  SAY #62575 /* ~Правда? Это невероятно. Я никогда не думала, что кто-то может противостоять такой сильной, как Шапур. Я, наверное, повторяюсь... что это было, Умар?~ */
  IF ~~ THEN EXTERN ~BDUMAR~ 12
END

IF ~  Global("bd_sdd318_drow_teens","bd5100",2)
Global("bd_sdd318_drows_hostile","bd5100",1)
AreaCheck("BD5100")
~ THEN BEGIN 14 // from:
  SAY #66050 /* ~Что тут происходит? Это тело Шапур? Я не могу поверить, что она мертва. Я не думала, что у кто-то хватит силы убить её.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_shapur_dead","bd5100",1)
~ EXTERN ~BDUMAR~ 13
END

IF ~~ THEN BEGIN 15 // from:
  SAY #66058 /* ~Что? Ты не можешь этого сделать!~ */
  IF ~~ THEN EXTERN ~BDTHERLI~ 10
END

IF ~~ THEN BEGIN 16 // from:
  SAY #66060 /* ~Теперь мы и вправду свободны. Пошли, Умар. Следуй за мной и повинуйся.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",3)
SetGlobal("bd_sdd318_crusaders_leave","bd5100",1)
AddJournalEntry(61928,QUEST_DONE)
~ EXIT
END

IF ~  GlobalLT("bd_sdd318_drow_teens","bd5000",4)
AreaCheck("BD5000")
~ THEN BEGIN 17 // from:
  SAY #41268 /* ~Опять ты. Не ожидала увидеть тебя здесь.~ [BD41268] */
  IF ~~ THEN REPLY #41269 /* ~Каэлет? Умар? Что вы оба тут делаете?~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5000",4)
~ GOTO 18
  IF ~~ THEN REPLY #41270 /* ~Я тоже. Я всегда оказываюсь в самых странных местах...~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5000",4)
~ GOTO 18
  IF ~~ THEN REPLY #41271 /* ~Вы оба еще живы? Я полагала, что вы уже стали едой анкега.~ */ DO ~SetGlobal("bd_sdd318_drow_teens","bd5000",4)
~ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.1 17.2
  SAY #41272 /* ~Нам трудно было найти выход из туннелей. Мы начали сомневаться в нашем решении. Затем мы увидели дневной свет. Настолько яркий, что он почти ослепил нас! Сначала Умар испугался, но я сказал ему, что мы должны быть храбрыми, если хотим начать новую жизнь.~ [BD41272] */
  IF ~~ THEN EXTERN ~BDUMAR~ 15
END

IF ~~ THEN BEGIN 19 // from:
  SAY #41275 /* ~И ТЫ моя настоящая любовь навсегда.~ */
  IF ~~ THEN EXTERN ~BDUMAR~ 16
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 84
END

IF ~~ THEN BEGIN 20 // from:
  SAY #42868 /* ~Со смертью Мурса, я понятия не имею, что мы будем делать дальше. Но мы кое-что придумаем. Любовь будет направлять нас.~ */
  IF ~~ THEN REPLY #42869 /* ~Я уверен<PRO_HIMHER>, что так и будет, Каэлет. Всё будет хорошо.~ */ GOTO 22
  IF ~~ THEN REPLY #42870 /* ~Ага. Сожалею об этом. Я постараюсь больше не убивать твоих союзников.~ */ GOTO 22
  IF ~~ THEN REPLY #42871 /* ~Любовь делает глупцами своих жертв.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from:
  SAY #41282 /* ~Безусловно. Мы уже видели много нового, и огры говорят, что мы можем оставаться с ними, пока вносим свою долю.~ */
  IF ~~ THEN EXTERN ~BDUMAR~ 17
END

IF ~  Global("bd_sdd318_drow_teens","bd5000",4)
AreaCheck("BD5000")
~ THEN BEGIN 22 // from: 20.0 20.1 20.2
  SAY #41287 /* ~Думаю, что у тебя есть более важные дела вместо того, чтобы болтать с нами, поэтому не будем тебя отвлекать. Всего хорошего, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,1)
~ THEN BEGIN 23 // from:
  SAY #70617 /* ~Какой из проходов ведет на поверхность?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 24 // from:
  SAY #70618 /* ~Ты безнадежен.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 25 // from:
  SAY #70619 /* ~Дела пошли не так, как предполагалось.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 26 // from:
  SAY #70620 /* ~Помоги мне!~ */
  IF ~~ THEN EXIT
END
