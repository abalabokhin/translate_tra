// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTHRIX.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTHRIX~

IF ~  Global("bd_thrix_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #44254 /* ~Ты далеко зашёл, <CHARNAME>. Но повелитель Трикса Осквернителя не даст тебе пройти дальше... пока.~ [BD44254] */
  IF ~~ THEN REPLY #44255 /* ~О каком повелителе ты говоришь?~ */ DO ~SetGlobal("bd_thrix_plot","global",1)
~ GOTO 3
  IF ~~ THEN REPLY #44256 /* ~Боюсь, что на данный момент у меня жёсткий график, поэтому, если бы ты был так любезен отойти в сторону, я был бы очень благодарен.~ */ DO ~SetGlobal("bd_thrix_plot","global",1)
~ GOTO 4
  IF ~~ THEN REPLY #44257 /* ~Ты думаешь, что можешь остановить меня?~ */ DO ~SetGlobal("bd_thrix_plot","global",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #44258 /* ~Трикс не хочет останавливать тебя, маленький <PRO_RACE>. Триксу просто хочется увидеть, из чего ты сделан.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0
  SAY #44259 /* ~Коллеги дьяволы! Помогите Триксу! Разорвите его на части, чтобы я смог увидеть, из чего он сделан!~ */
  IF ~~ THEN DO ~SetGlobal("BD_THRIX_ALLIES_A","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #44260 /* ~Ты встретишься с ним сам, как только он покончит с Аргент. Конечно, если ты протянешь так долго.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #44262 /* ~Ты издеваешься над Триксом Осквернителем?~ */
  IF ~~ THEN REPLY #44263 /* ~Я просто хочу пройти через дверь. Можно?~ */ GOTO 5
  IF ~~ THEN REPLY #44264 /* ~Немного.~ */ GOTO 6
  IF ~~ THEN REPLY #44265 /* ~Я сделаю ещё хуже, до того, как этот день закончится.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #44266 /* ~Нет, нельзя! Трикс только что тебе сказал это!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1 4.2
  SAY #44267 /* ~Коллеги дьяволы! Разорвите-ка этого шута на части. Этот <PRO_RACE> остался в дураках. Трикс будет смеяться последним.~ */
  IF ~~ THEN DO ~SetGlobal("BD_THRIX_ALLIES_A","GLOBAL",1)
~ EXIT
END

IF ~  Global("BD_THRIX_ALLIES_A","GLOBAL",2)
Global("BD_THRIX_TALK","MYAREA",0)
~ THEN BEGIN 7 // from:
  SAY #38875 /* ~Ты хорошо сражаешься, <CHARNAME>. Трикс Осквернитель впечатлен.~ [BD38875] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #38876 /* ~Хозяин Трикса приказал ему на время не пускать никого, кроме Аргент. Трикс не хочет разочаровать своего господина. РАЗВЕ ЧТО...~ [BD38876] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #38877 /* ~Если Трикс сможет быть уверен, что его хозяин еще недолго будет таковым... если он поверит, что ТЫ сможешь убить хозяина... тогда Трикс пустит тебя. С тех пор, как хозяин стал вести дела с Креншинибоном, он стал просто несносным. Трикс устал.~ [BD38877] */
  IF ~~ THEN REPLY #38878 /* ~У меня нет времени слушать твой бред, дьявол. Ты дашь мне пройти или нет?~ */ DO ~SetGlobal("bd_thrix_plot","global",5)
SetGlobal("BD_THRIX_TALK","MYAREA",1)
~ GOTO 13
  IF ~~ THEN REPLY #38879 /* ~Если Трикс И ВПРАВДУ желает смерти своему хозяину, он должен оказать большее содействие, нежели просто отойти в сторонку.~ */ DO ~SetGlobal("bd_thrix_plot","global",5)
SetGlobal("BD_THRIX_TALK","MYAREA",1)
~ GOTO 13
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #38880 /* ~Открой ворота, дьявол! Мне нужно убить Каэлар.~ */ DO ~SetGlobal("bd_thrix_plot","global",5)
SetGlobal("BD_THRIX_TALK","MYAREA",1)
~ EXTERN ~BDDORNJ~ 61
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #38880 /* ~Открой ворота, дьявол! Мне нужно убить Каэлар.~ */ DO ~SetGlobal("bd_thrix_plot","global",5)
SetGlobal("BD_THRIX_TALK","MYAREA",1)
~ GOTO 12
  IF ~~ THEN REPLY #38881 /* ~Теперь тобой повелевает <CHARNAME>, дьявол.~ */ DO ~SetGlobal("bd_thrix_plot","global",5)
SetGlobal("BD_THRIX_TALK","MYAREA",1)
~ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.4 18.1 18.2 20.5 21.0 22.0 23.0 24.0 25.1 25.2 26.0 27.0 28.0 29.0 30.0 31.0 32.0 33.0 34.0 35.0 36.0 37.0 38.0 39.0 40.0 41.0 42.0 43.0 44.0 45.0 46.0 47.0 48.0 49.0 50.0 51.0 52.0 53.0 54.0 55.0 56.0 57.0 58.0 59.0 60.0 61.0 62.0 63.0 64.0 65.0 66.0 67.0 68.0 69.0 70.0 71.0 72.0 73.0 74.0 75.0 76.0 77.0 78.0 79.0 80.0 81.0 82.0 83.0 84.0 85.0 86.0 87.0 88.0 89.0 90.0 91.0 92.0 93.0 123.2 124.2 125.2 126.1 127.1 128.2 129.2 131.2 132.2 133.2 134.1 135.1 136.1 137.1 137.2 140.1
  SAY #38883 /* ~Трикс сражается где и когда пожелает. Ты выбрал<PRO_HIMHER> насилие, и оно не заставит себя ждать. Следи за своей тенью, дитя убийства. Однажды там скроется Трикс.~ */
  IF ~~ THEN DO ~Unlock("door01")
SetGlobal("bd_thrix_plot","global",20)
SetGlobal("BD_THRIX_ANGERED","GLOBAL",1)
SetGlobal("BD_THRIX_ALLIES_B","GLOBAL",1)
AddJournalEntry(69988,QUEST_DONE)
AddJournalEntry(59846,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #38884 /* ~Если хозяин Трикса прознает о его предательстве, Трикс найдет тебя раньше, чем хозяин найдет его. Страдания, который вытерпит Трикс, ничто по сравнению с тем, как ты будешь мучиться в когтях Трикса. Не разочаруй Трикса.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
Unlock("door01")
AddJournalEntry(59846,QUEST)
SetGlobal("BD_Thrix_Leaves","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.3 96.3 98.3 100.3 102.3 103.3 104.3 105.3 106.3 107.3 108.3 109.3 110.3 111.3 112.3
  SAY #38885 /* ~Трикс сражается где и когда пожелает. Ты выбрал<PRO_HIMHER> насилие, и оно не заставит себя ждать. Следи за своей тенью, дитя убийства. Однажды там скроется Трикс.~ */
  IF ~~ THEN DO ~Unlock("door01")
SetGlobal("bd_thrix_plot","global",20)
SetGlobal("BD_THRIX_ANGERED","GLOBAL",1)
SetGlobal("BD_THRIX_ALLIES_C","GLOBAL",1)
AddJournalEntry(69988,QUEST_DONE)
AddJournalEntry(59846,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.0 9.1
  SAY #38886 /* ~Ты находишься на первом и величайшем Круге Ада, маленькое создание. Ничто здесь не достается задаром. Но, возможно, тебя заинтересует пари?~ [BD38886] */
  IF ~  !Global("BD_THRIX_WON","GLOBAL",1)
~ THEN GOTO 14
  IF ~  Global("BD_THRIX_WON","GLOBAL",1)
~ THEN GOTO 147
  IF ~  !IsValidForPartyDialogue("Rasaad")
!IsValidForPartyDialogue("SAFANA")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("BAELOTH")
!IsValidForPartyDialogue("MKHIIN")
!IsValidForPartyDialogue("GLINT")
!IsValidForPartyDialogue("DORN")
!IsValidForPartyDialogue("NEERA")
!IsValidForPartyDialogue("VICONIA")
!IsValidForPartyDialogue("VOGHILN")
!IsValidForPartyDialogue("DYNAHEIR")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("KHALID")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #38887 /* ~У Трикса есть три вещи, которые очень пригодятся тому, кто захочет штурмовать базальтовую башню. Этот клинок, чья сталь режет лучше громчайшего из воплей. Этот шлем, укрывающий голову нежнее, чем мать пеленает младенца.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #38888 /* ~Этот посох корявый и уродливый, но отнюдь не бесполезный. Если ты выиграешь пари, то получишь его или что-либо другое из моей коллекции.~ */
  IF ~  NumInPartyAliveGT(1)
NumInPartyAliveLT(3)
~ THEN REPLY #38889 /* ~Хорошо, если я выигрываю пари, то получаю одну из твоих вещей. А если проиграю?~ */ DO ~SetGlobal("BD_NumInParty","bd4500",5)
~ GOTO 20
  IF ~  NumInPartyAliveGT(2)
NumInPartyAliveLT(4)
~ THEN REPLY #38889 /* ~Хорошо, если я выигрываю пари, то получаю одну из твоих вещей. А если проиграю?~ */ DO ~SetGlobal("BD_NumInParty","bd4500",4)
~ GOTO 20
  IF ~  NumInPartyAliveGT(3)
NumInPartyAliveLT(5)
~ THEN REPLY #38889 /* ~Хорошо, если я выигрываю пари, то получаю одну из твоих вещей. А если проиграю?~ */ DO ~SetGlobal("BD_NumInParty","bd4500",3)
~ GOTO 20
  IF ~  NumInPartyAliveGT(4)
NumInPartyAliveLT(6)
~ THEN REPLY #38889 /* ~Хорошо, если я выигрываю пари, то получаю одну из твоих вещей. А если проиграю?~ */ DO ~SetGlobal("BD_NumInParty","bd4500",2)
~ GOTO 20
  IF ~  NumInPartyAlive(6)
~ THEN REPLY #38889 /* ~Хорошо, если я выигрываю пари, то получаю одну из твоих вещей. А если проиграю?~ */ DO ~SetGlobal("BD_NumInParty","bd4500",1)
~ GOTO 20
  IF ~  NumInPartyAlive(1)
~ THEN REPLY #38889 /* ~Хорошо, если я выигрываю пари, то получаю одну из твоих вещей. А если проиграю?~ */ GOTO 25
  IF ~  NumInPartyAliveGT(1)
NumInPartyAliveLT(3)
~ THEN REPLY #38890 /* ~Я соглашаюсь на пари.~ */ DO ~SetGlobal("BD_NumInParty","bd4500",5)
~ GOTO 19
  IF ~  NumInPartyAliveGT(2)
NumInPartyAliveLT(4)
~ THEN REPLY #38890 /* ~Я соглашаюсь на пари.~ */ DO ~SetGlobal("BD_NumInParty","bd4500",4)
~ GOTO 19
  IF ~  NumInPartyAliveGT(3)
NumInPartyAliveLT(5)
~ THEN REPLY #38890 /* ~Я соглашаюсь на пари.~ */ DO ~SetGlobal("BD_NumInParty","bd4500",3)
~ GOTO 19
  IF ~  NumInPartyAliveGT(4)
NumInPartyAliveLT(6)
~ THEN REPLY #38890 /* ~Я соглашаюсь на пари.~ */ DO ~SetGlobal("BD_NumInParty","bd4500",2)
~ GOTO 19
  IF ~  NumInPartyAlive(6)
~ THEN REPLY #38890 /* ~Я соглашаюсь на пари.~ */ DO ~SetGlobal("BD_NumInParty","bd4500",1)
~ GOTO 19
  IF ~  NumInPartyAlive(1)
~ THEN REPLY #38890 /* ~Я соглашаюсь на пари.~ */ GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 13.2
  SAY #38887 /* ~У Трикса есть три вещи, которые очень пригодятся тому, кто захочет штурмовать базальтовую башню. Этот клинок, чья сталь режет лучше громчайшего из воплей. Этот шлем, укрывающий голову нежнее, чем мать пеленает младенца.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #38888 /* ~Этот посох корявый и уродливый, но отнюдь не бесполезный. Если ты выиграешь пари, то получишь его или что-либо другое из моей коллекции.~ */
  IF ~~ THEN REPLY #38889 /* ~Хорошо, если я выигрываю пари, то получаю одну из твоих вещей. А если проиграю?~ */ GOTO 25
  IF ~~ THEN REPLY #38890 /* ~Я соглашаюсь на пари.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 15.11 17.1
  SAY #39812 /* ~Триксу приятно это слышать, хотя тебе стоило бы дождаться, пока Трикс закончит озвучивать условия, прежде чем соглашаться. Если ты проиграешь пари, то Трикс Осквернитель заберет твою душу!~ */
  IF ~~ THEN REPLY #38897 /* ~Отлично. Меня устраивают твои условия.~ */ GOTO 113
  IF ~~ THEN REPLY #61416 /* ~А... Ну когда ты говоришь в таком ключе, это уже не кажется таким привлекательным. Точнее, совсем не кажется. Я пас.~ */ GOTO 10
  IF ~~ THEN REPLY #38898 /* ~Жаждешь заполучить мою душу, дьявол? Тогда сразись за нее... для тебя это единственный шанс забрать ее.~ */ GOTO 10
END

IF ~~ THEN BEGIN 19 // from: 15.6 15.7 15.8 15.9 15.10
  SAY #38891 /* ~Трикс рад это слышать, но позволь ему сначала полностью огласить условия пари. Если ты проиграешь, один из твоих компаньонов станет слугой Трикса.~ */
  IF ~  RandomNum(4,1)
~ THEN REPLY #38892 /* ~Что? Нет, однозначно, я не могу согласиться на это. Я пас.~ */ GOTO 21
  IF ~  RandomNum(4,2)
~ THEN REPLY #38892 /* ~Что? Нет, однозначно, я не могу согласиться на это. Я пас.~ */ GOTO 22
  IF ~  RandomNum(4,3)
~ THEN REPLY #38892 /* ~Что? Нет, однозначно, я не могу согласиться на это. Я пас.~ */ GOTO 23
  IF ~  RandomNum(4,4)
~ THEN REPLY #38892 /* ~Что? Нет, однозначно, я не могу согласиться на это. Я пас.~ */ GOTO 24
  IF ~~ THEN REPLY #38893 /* ~Хорошо, мне всё ясно. Кого из них?~ */ GOTO 26
  IF ~  RandomNum(4,1)
~ THEN REPLY #38894 /* ~Глупая тварь! Ты держишь меня за идиота, думая, что я пожертвую товарищами? Я разрываю наше соглашение!~ */ GOTO 21
  IF ~  RandomNum(4,2)
~ THEN REPLY #38894 /* ~Глупая тварь! Ты держишь меня за идиота, думая, что я пожертвую товарищами? Я разрываю наше соглашение!~ */ GOTO 22
  IF ~  RandomNum(4,3)
~ THEN REPLY #38894 /* ~Глупая тварь! Ты держишь меня за идиота, думая, что я пожертвую товарищами? Я разрываю наше соглашение!~ */ GOTO 23
  IF ~  RandomNum(4,4)
~ THEN REPLY #38894 /* ~Глупая тварь! Ты держишь меня за идиота, думая, что я пожертвую товарищами? Я разрываю наше соглашение!~ */ GOTO 24
END

IF ~~ THEN BEGIN 20 // from: 15.0 15.1 15.2 15.3 15.4
  SAY #41710 /* ~Трикс заберет одного из твоих друзей.~ */
  IF ~  RandomNum(4,1)
~ THEN REPLY #41711 /* ~Хорошо. Я сыграю в твою игру.~ */ GOTO 26
  IF ~  RandomNum(4,2)
~ THEN REPLY #41711 /* ~Хорошо. Я сыграю в твою игру.~ */ GOTO 27
  IF ~  RandomNum(4,3)
~ THEN REPLY #41711 /* ~Хорошо. Я сыграю в твою игру.~ */ GOTO 28
  IF ~  RandomNum(4,4)
~ THEN REPLY #41711 /* ~Хорошо. Я сыграю в твою игру.~ */ GOTO 29
  IF ~~ THEN REPLY #41712 /* ~Ты просишь меня рискнуть другом в дьявольской игре? Нет. Мы сыграем, но я поставлю на кон свою душу.~ */ GOTO 113
  IF ~~ THEN REPLY #41713 /* ~Так не пойдет.~ */ GOTO 10
END

IF ~~ THEN BEGIN 21 // from: 19.0 19.5
  SAY #38895 /* ~Ага. Трикс не знает, как это делается у вас, на Первичном Материальном Плане. Но у нас, в Авернусе, договор есть договор. Пари было заключено. Выиграй, и одна из моих вещей станет твоей. Проиграй, и один из твоих союзников станет моим.~ [BD38895] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 22 // from: 19.1 19.6
  SAY #38895 /* ~Ага. Трикс не знает, как это делается у вас, на Первичном Материальном Плане. Но у нас, в Авернусе, договор есть договор. Пари было заключено. Выиграй, и одна из моих вещей станет твоей. Проиграй, и один из твоих союзников станет моим.~ [BD38895] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 23 // from: 19.2 19.7
  SAY #38895 /* ~Ага. Трикс не знает, как это делается у вас, на Первичном Материальном Плане. Но у нас, в Авернусе, договор есть договор. Пари было заключено. Выиграй, и одна из моих вещей станет твоей. Проиграй, и один из твоих союзников станет моим.~ [BD38895] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 24 // from: 19.3 19.8
  SAY #38895 /* ~Ага. Трикс не знает, как это делается у вас, на Первичном Материальном Плане. Но у нас, в Авернусе, договор есть договор. Пари было заключено. Выиграй, и одна из моих вещей станет твоей. Проиграй, и один из твоих союзников станет моим.~ [BD38895] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 25 // from: 15.5 17.0
  SAY #38896 /* ~Тогда Трикс заберет твою душу.~ */
  IF ~~ THEN REPLY #38897 /* ~Отлично. Меня устраивают твои условия.~ */ GOTO 113
  IF ~~ THEN REPLY #61417 /* ~Заманчивое предложение... Стоп, нет. Какой антоним слова «заманчивый»? Неважно, каким бы он ни был, твоё предложение именно такое. А теперь отойди в сторону, дьявол. Я в любом случае попаду в эту башню.~ */ GOTO 10
  IF ~~ THEN REPLY #38898 /* ~Жаждешь заполучить мою душу, дьявол? Тогда сразись за нее... для тебя это единственный шанс забрать ее.~ */ GOTO 10
END

IF ~~ THEN BEGIN 26 // from: 19.4 20.0
  SAY #38899 /* ~Трикс полагает ты справишься. Но кто, кто из вас расплатится, когда... в смысле если... ты проиграешь?~ [BD38899] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 27 // from: 20.1
  SAY #38899 /* ~Трикс полагает ты справишься. Но кто, кто из вас расплатится, когда... в смысле если... ты проиграешь?~ [BD38899] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 28 // from: 20.2
  SAY #38899 /* ~Трикс полагает ты справишься. Но кто, кто из вас расплатится, когда... в смысле если... ты проиграешь?~ [BD38899] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 29 // from: 20.3
  SAY #38899 /* ~Трикс полагает ты справишься. Но кто, кто из вас расплатится, когда... в смысле если... ты проиграешь?~ [BD38899] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 30 // from:
  SAY #39814 /* ~Не расстанешься с монахом, да? Хорошо, тогда кого ты отдашь Триксу?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 31 // from:
  SAY #39814 /* ~Не расстанешься с монахом, да? Хорошо, тогда кого ты отдашь Триксу?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 32 // from:
  SAY #39814 /* ~Не расстанешься с монахом, да? Хорошо, тогда кого ты отдашь Триксу?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 33 // from:
  SAY #39814 /* ~Не расстанешься с монахом, да? Хорошо, тогда кого ты отдашь Триксу?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 34 // from:
  SAY #39816 /* ~Жаль. Трикс видит ее ценным пополнением его окружения. Кто еще тут? Пусть Трикс посмотрит...~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 35 // from:
  SAY #39816 /* ~Жаль. Трикс видит ее ценным пополнением его окружения. Кто еще тут? Пусть Трикс посмотрит...~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 36 // from:
  SAY #39816 /* ~Жаль. Трикс видит ее ценным пополнением его окружения. Кто еще тут? Пусть Трикс посмотрит...~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 37 // from:
  SAY #39816 /* ~Жаль. Трикс видит ее ценным пополнением его окружения. Кто еще тут? Пусть Трикс посмотрит...~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 38 // from:
  SAY #39818 /* ~Ах! Такое сладкое и острое высокомерие. У Трикса возник соблазн взять Красного Волшебника и покончить с ним. Но это противоречило бы духу игры. Кого Триксу выбрать, а?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 39 // from:
  SAY #39818 /* ~Ах! Такое сладкое и острое высокомерие. У Трикса возник соблазн взять Красного Волшебника и покончить с ним. Но это противоречило бы духу игры. Кого Триксу выбрать, а?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 40 // from:
  SAY #39818 /* ~Ах! Такое сладкое и острое высокомерие. У Трикса возник соблазн взять Красного Волшебника и покончить с ним. Но это противоречило бы духу игры. Кого Триксу выбрать, а?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 41 // from:
  SAY #39818 /* ~Ах! Такое сладкое и острое высокомерие. У Трикса возник соблазн взять Красного Волшебника и покончить с ним. Но это противоречило бы духу игры. Кого Триксу выбрать, а?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 42 // from:
  SAY #39820 /* ~Ох, а она эффектная, Триксу нравится. Но ты выразил<PRO_BROTHERSISTER> свои чувства, <CHARNAME>. Трикс прислушается к твоему решению.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 43 // from:
  SAY #39820 /* ~Ох, а она эффектная, Триксу нравится. Но ты выразил<PRO_BROTHERSISTER> свои чувства, <CHARNAME>. Трикс прислушается к твоему решению.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 44 // from:
  SAY #39820 /* ~Ох, а она эффектная, Триксу нравится. Но ты выразил<PRO_BROTHERSISTER> свои чувства, <CHARNAME>. Трикс прислушается к твоему решению.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 45 // from:
  SAY #39820 /* ~Ох, а она эффектная, Триксу нравится. Но ты выразил<PRO_BROTHERSISTER> свои чувства, <CHARNAME>. Трикс прислушается к твоему решению.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 46 // from:
  SAY #39822 /* ~Разве Трикс называет тебя дворфом, гном? Нет? Тогда зови Трикса дьяволом, потому что так и есть. Кого же забрать Триксу?..~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 47 // from:
  SAY #39822 /* ~Разве Трикс называет тебя дворфом, гном? Нет? Тогда зови Трикса дьяволом, потому что так и есть. Кого же забрать Триксу?..~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 48 // from:
  SAY #39822 /* ~Разве Трикс называет тебя дворфом, гном? Нет? Тогда зови Трикса дьяволом, потому что так и есть. Кого же забрать Триксу?..~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 49 // from:
  SAY #39822 /* ~Разве Трикс называет тебя дворфом, гном? Нет? Тогда зови Трикса дьяволом, потому что так и есть. Кого же забрать Триксу?..~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 50 // from:
  SAY #39824 /* ~Полагаю, это к лучшему. В последнюю очередь Триксу нужны проблемы с Ур-Готозом. Кто достанется Триксу Осквернителу, если <CHARNAME> проиграет пари?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 51 // from:
  SAY #39824 /* ~Полагаю, это к лучшему. В последнюю очередь Триксу нужны проблемы с Ур-Готозом. Кто достанется Триксу Осквернителу, если <CHARNAME> проиграет пари?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 52 // from:
  SAY #39824 /* ~Полагаю, это к лучшему. В последнюю очередь Триксу нужны проблемы с Ур-Готозом. Кто достанется Триксу Осквернителу, если <CHARNAME> проиграет пари?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 53 // from:
  SAY #39824 /* ~Полагаю, это к лучшему. В последнюю очередь Триксу нужны проблемы с Ур-Готозом. Кто достанется Триксу Осквернителу, если <CHARNAME> проиграет пари?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 54 // from:
  SAY #39826 /* ~Трикс считает, что пламя Авернуса слишком знакомо для тебя, и ты не получишь от него наслаждения. Но если не ты, то кто?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 55 // from:
  SAY #39826 /* ~Трикс считает, что пламя Авернуса слишком знакомо для тебя, и ты не получишь от него наслаждения. Но если не ты, то кто?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 56 // from:
  SAY #39826 /* ~Трикс считает, что пламя Авернуса слишком знакомо для тебя, и ты не получишь от него наслаждения. Но если не ты, то кто?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 57 // from:
  SAY #39826 /* ~Трикс считает, что пламя Авернуса слишком знакомо для тебя, и ты не получишь от него наслаждения. Но если не ты, то кто?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 58 // from:
  SAY #39828 /* ~Дроу слишком кислая даже на вкус Трикса. Лучше он возьмет кого-нибудь другого.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 59 // from:
  SAY #39828 /* ~Дроу слишком кислая даже на вкус Трикса. Лучше он возьмет кого-нибудь другого.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 60 // from:
  SAY #39828 /* ~Дроу слишком кислая даже на вкус Трикса. Лучше он возьмет кого-нибудь другого.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 61 // from:
  SAY #39828 /* ~Дроу слишком кислая даже на вкус Трикса. Лучше он возьмет кого-нибудь другого.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 62 // from:
  SAY #39830 /* ~Это Трикс преподаст тебе что-то, тучный хвастун! Ах-х-х, забудь скальда, он того не стоит. Но тогда кто?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 63 // from:
  SAY #39830 /* ~Это Трикс преподаст тебе что-то, тучный хвастун! Ах-х-х, забудь скальда, он того не стоит. Но тогда кто?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 64 // from:
  SAY #39830 /* ~Это Трикс преподаст тебе что-то, тучный хвастун! Ах-х-х, забудь скальда, он того не стоит. Но тогда кто?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 65 // from:
  SAY #39830 /* ~Это Трикс преподаст тебе что-то, тучный хвастун! Ах-х-х, забудь скальда, он того не стоит. Но тогда кто?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 66 // from:
  SAY #39836 /* ~Любитель аллитерации? Трикс благодарит тебя, <CHARNAME>. Ты избавил Осквернителя от раздражения во плоти.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 67 // from:
  SAY #39836 /* ~Любитель аллитерации? Трикс благодарит тебя, <CHARNAME>. Ты избавил Осквернителя от раздражения во плоти.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 68 // from:
  SAY #39836 /* ~Любитель аллитерации? Трикс благодарит тебя, <CHARNAME>. Ты избавил Осквернителя от раздражения во плоти.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 69 // from:
  SAY #39836 /* ~Любитель аллитерации? Трикс благодарит тебя, <CHARNAME>. Ты избавил Осквернителя от раздражения во плоти.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 70 // from:
  SAY #41664 /* ~Что ж, тогда Трикс выберет кого-то другого.~ [BD41664] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 71 // from:
  SAY #41664 /* ~Что ж, тогда Трикс выберет кого-то другого.~ [BD41664] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 72 // from:
  SAY #41664 /* ~Что ж, тогда Трикс выберет кого-то другого.~ [BD41664] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 73 // from:
  SAY #41664 /* ~Что ж, тогда Трикс выберет кого-то другого.~ [BD41664] */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 74 // from:
  SAY #41672 /* ~Да будет так. Трикс выберет другую душу для нашего пари.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 75 // from:
  SAY #41672 /* ~Да будет так. Трикс выберет другую душу для нашего пари.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 76 // from:
  SAY #41672 /* ~Да будет так. Трикс выберет другую душу для нашего пари.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 77 // from:
  SAY #41672 /* ~Да будет так. Трикс выберет другую душу для нашего пари.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 78 // from:
  SAY #41680 /* ~Ты всё усложняешь, <PRO_RACE>. Позволь Триксу взглянуть, кого он возьмет, если он победит?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 79 // from:
  SAY #41680 /* ~Ты всё усложняешь, <PRO_RACE>. Позволь Триксу взглянуть, кого он возьмет, если он победит?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 80 // from:
  SAY #41680 /* ~Ты всё усложняешь, <PRO_RACE>. Позволь Триксу взглянуть, кого он возьмет, если он победит?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 81 // from:
  SAY #41680 /* ~Ты всё усложняешь, <PRO_RACE>. Позволь Триксу взглянуть, кого он возьмет, если он победит?~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 82 // from:
  SAY #41688 /* ~Ах! Ладно. Кто еще у нас тут?..~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 83 // from:
  SAY #41688 /* ~Ах! Ладно. Кто еще у нас тут?..~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 84 // from:
  SAY #41688 /* ~Ах! Ладно. Кто еще у нас тут?..~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 85 // from:
  SAY #41688 /* ~Ах! Ладно. Кто еще у нас тут?..~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 86 // from: 94.11
  SAY #59729 /* ~Хм... Трикс думает, что тебе слишком нетерпится избавиться от неё. Если ты так мало её хочешь, Трикс не хочет её вовсе. Но в этом пруду есть больше, чем одна рыба...~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 87 // from: 94.12
  SAY #59729 /* ~Хм... Трикс думает, что тебе слишком нетерпится избавиться от неё. Если ты так мало её хочешь, Трикс не хочет её вовсе. Но в этом пруду есть больше, чем одна рыба...~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 88 // from: 94.13 94.14
  SAY #59729 /* ~Хм... Трикс думает, что тебе слишком нетерпится избавиться от неё. Если ты так мало её хочешь, Трикс не хочет её вовсе. Но в этом пруду есть больше, чем одна рыба...~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 89 // from:
  SAY #59729 /* ~Хм... Трикс думает, что тебе слишком нетерпится избавиться от неё. Если ты так мало её хочешь, Трикс не хочет её вовсе. Но в этом пруду есть больше, чем одна рыба...~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 90 // from: 94.0 94.5
  SAY #59730 /* ~Ладно, ладно, в этом пруду есть больше, чем одна рыба.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
END

IF ~~ THEN BEGIN 91 // from: 94.1 94.6
  SAY #59730 /* ~Ладно, ладно, в этом пруду есть больше, чем одна рыба.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
END

IF ~~ THEN BEGIN 92 // from: 94.2 94.7
  SAY #59730 /* ~Ладно, ладно, в этом пруду есть больше, чем одна рыба.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
END

IF ~~ THEN BEGIN 93 // from: 94.3 94.8
  SAY #59730 /* ~Ладно, ладно, в этом пруду есть больше, чем одна рыба.~ */
  IF ~~ THEN GOTO 10
  IF ~  Global("BD_Saved_Mkhiin","bd4500",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 107
  IF ~  Global("BD_Saved_Edwin","bd4500",0)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 105
  IF ~  Global("BD_Saved_Baeloth","bd4500",0)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 106
  IF ~  Global("BD_Saved_Jaheira","bd4500",0)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 99
  IF ~  Global("BD_Saved_Corwin","bd4500",0)
IsValidForPartyDialogue("CORWIN")
~ THEN GOTO 94
  IF ~  Global("BD_Saved_Rasaad","bd4500",0)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 103
  IF ~  Global("BD_Saved_Viconia","bd4500",0)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 111
  IF ~  Global("BD_Saved_Voghiln","bd4500",0)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 112
  IF ~  Global("BD_Saved_Minsc","bd4500",0)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 101
  IF ~  Global("BD_Saved_Khalid","bd4500",0)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 97
  IF ~  Global("BD_Saved_Glint","bd4500",0)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 108
  IF ~  Global("BD_Saved_Dorn","bd4500",0)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 109
  IF ~  Global("BD_Saved_Neera","bd4500",0)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 110
  IF ~  Global("BD_Saved_Dynaheir","bd4500",0)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 95
  IF ~  Global("BD_Saved_Safana","bd4500",0)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 104
END

IF ~~ THEN BEGIN 94 // from: 21.15 22.8 23.10 24.5 26.15 27.8 28.10 29.5 30.15 31.8 32.10 33.5 34.15 35.8 36.10 37.5 38.15 39.8 40.10 41.5 42.15 43.8 44.10 45.5 46.15 47.8 48.10 49.5 50.15 51.8 52.10 53.5 54.15 55.8 56.10 57.5 58.15 59.8 60.10 61.5 62.15 63.8 64.10 65.5 66.15 67.8 68.10 69.5 70.15 71.8 72.10 73.5 74.15 75.8 76.10 77.5 78.15 79.8 80.10 81.5 82.15 83.8 84.10 85.5 86.15 87.8 88.10 89.5 90.15 91.8 92.10 93.5
  SAY #59723 /* ~Трикс заберёт её - железную деву, вкованную в кулак пламени.~ */
  IF ~  RandomNum(4,1)
GlobalLT("BD_NumInParty","bd4500",5)
OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #59724 /* ~Ты хочешь, чтобы я оставил Шаэль в твоих руках? Скорее я сам сдамся... А сдаваться я не собираюсь.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 90
  IF ~  RandomNum(4,2)
GlobalLT("BD_NumInParty","bd4500",5)
OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #59724 /* ~Ты хочешь, чтобы я оставил Шаэль в твоих руках? Скорее я сам сдамся... А сдаваться я не собираюсь.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 91
  IF ~  RandomNum(4,3)
GlobalLT("BD_NumInParty","bd4500",5)
OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #59724 /* ~Ты хочешь, чтобы я оставил Шаэль в твоих руках? Скорее я сам сдамся... А сдаваться я не собираюсь.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 92
  IF ~  RandomNum(4,4)
GlobalLT("BD_NumInParty","bd4500",5)
OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
~ THEN REPLY #59724 /* ~Ты хочешь, чтобы я оставил Шаэль в твоих руках? Скорее я сам сдамся... А сдаваться я не собираюсь.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 93
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",1)
Global("bd_corwin_romanceactive","global",2)
!Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN REPLY #59724 /* ~Ты хочешь, чтобы я оставил Шаэль в твоих руках? Скорее я сам сдамся... А сдаваться я не собираюсь.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 114
  IF ~  RandomNum(4,1)
GlobalLT("BD_NumInParty","bd4500",5)
OR(2)
Global("bd_corwin_romanceactive","global",0)
Global("bd_corwin_romanceactive","global",3)
~ THEN REPLY #59725 /* ~Ты хочешь, чтобы я оставил Корвин в твоих руках? Этому не бывать, злодей.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 90
  IF ~  RandomNum(4,2)
GlobalLT("BD_NumInParty","bd4500",5)
OR(2)
Global("bd_corwin_romanceactive","global",0)
Global("bd_corwin_romanceactive","global",3)
~ THEN REPLY #59725 /* ~Ты хочешь, чтобы я оставил Корвин в твоих руках? Этому не бывать, злодей.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 91
  IF ~  RandomNum(4,3)
GlobalLT("BD_NumInParty","bd4500",5)
OR(2)
Global("bd_corwin_romanceactive","global",0)
Global("bd_corwin_romanceactive","global",3)
~ THEN REPLY #59725 /* ~Ты хочешь, чтобы я оставил Корвин в твоих руках? Этому не бывать, злодей.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 92
  IF ~  RandomNum(4,4)
GlobalLT("BD_NumInParty","bd4500",5)
OR(2)
Global("bd_corwin_romanceactive","global",0)
Global("bd_corwin_romanceactive","global",3)
~ THEN REPLY #59725 /* ~Ты хочешь, чтобы я оставил Корвин в твоих руках? Этому не бывать, злодей.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 93
  IF ~  OR(2)
Global("bd_corwin_romanceactive","global",0)
Global("bd_corwin_romanceactive","global",3)
!Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN REPLY #59725 /* ~Ты хочешь, чтобы я оставил Корвин в твоих руках? Этому не бывать, злодей.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 114
  IF ~~ THEN REPLY #59726 /* ~Ха! Ты хочешь Корвин? В самом деле? Ну, если ты думаешь, что справишься с ней, так и быть, бери её.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDCORWIJ~ 185
  IF ~  RandomNum(4,1)
GlobalLT("BD_NumInParty","bd4500",5)
~ THEN REPLY #59727 /* ~Да будет так.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 86
  IF ~  RandomNum(4,2)
GlobalLT("BD_NumInParty","bd4500",5)
~ THEN REPLY #59727 /* ~Да будет так.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 87
  IF ~  RandomNum(4,3)
GlobalLT("BD_NumInParty","bd4500",5)
~ THEN REPLY #59727 /* ~Да будет так.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 88
  IF ~  RandomNum(4,4)
GlobalLT("BD_NumInParty","bd4500",5)
~ THEN REPLY #59727 /* ~Да будет так.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 88
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN REPLY #59727 /* ~Да будет так.~ */ DO ~SetGlobal("BD_Saved_Corwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ GOTO 114
END

IF ~~ THEN BEGIN 95 // from: 21.11 22.4 23.8 24.14 26.11 27.4 28.8 29.14 30.11 31.4 32.8 33.14 34.11 35.4 36.8 37.14 38.11 39.4 40.8 41.14 42.11 43.4 44.8 45.14 46.11 47.4 48.8 49.14 50.11 51.4 52.8 53.14 54.11 55.4 56.8 57.14 58.11 59.4 60.8 61.14 62.11 63.4 64.8 65.14 66.11 67.4 68.8 69.14 70.11 71.4 72.8 73.14 74.11 75.4 76.8 77.14 78.11 79.4 80.8 81.14 82.11 83.4 84.8 85.14 86.11 87.4 88.8 89.14 90.11 91.4 92.8 93.14
  SAY #41657 /* ~Вичларан. Она должна надлежаще удовлетворить потребности Осквернителя.~ */
  IF ~~ THEN GOTO 96
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN DO ~SetGlobal("BD_Saved_Dynaheir","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDMINSCJ~ 97
END

IF ~~ THEN BEGIN 96 // from: 95.0
  SAY #41659 /* ~Что скажешь?~ */
  IF ~~ THEN REPLY #41660 /* ~Да будет так. Давай свою загадку. Если я не ошибусь с ответом — Динахейр твоя.~ */ DO ~SetGlobal("BD_Sacrifice_Dynaheir","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #41661 /* ~Я не отдам дорогую мне Динахейр такому, как ты, Осквернитель.~ */ DO ~SetGlobal("BD_Saved_Dynaheir","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDDYNAHJ~ 108
  IF ~~ THEN REPLY #41662 /* ~Только <PRO_MANWOMAN> без чести пожертвует таким другом. Если я не отгадаю твою загадку, забирай меня. Идет?~ */ GOTO 113
  IF ~~ THEN REPLY #41663 /* ~Я не собираюсь играть в твои игры, дьявол. Посторонись или поплатишься.~ */ GOTO 12
END

IF ~~ THEN BEGIN 97 // from: 21.13 22.6 23.4 24.10 26.13 27.6 28.4 29.10 30.13 31.6 32.4 33.10 34.13 35.6 36.4 37.10 38.13 39.6 40.4 41.10 42.13 43.6 44.4 45.10 46.13 47.6 48.4 49.10 50.13 51.6 52.4 53.10 54.13 55.6 56.4 57.10 58.13 59.6 60.4 61.10 62.13 63.6 64.4 65.10 66.13 67.6 68.4 69.10 70.13 71.6 72.4 73.10 74.13 75.6 76.4 77.10 78.13 79.6 80.4 81.10 82.13 83.6 84.4 85.10 86.13 87.6 88.4 89.10 90.13 91.6 92.4 93.10
  SAY #41665 /* ~Трусливый воин. Он подойдет. Трикс заберет его.~ */
  IF ~~ THEN GOTO 98
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN DO ~SetGlobal("BD_Saved_Khalid","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDJAHEIJ~ 59
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #41667 /* ~Ну же. Разумеется тебе будет легче без эт-т-того достающего заикания.~ */
  IF ~~ THEN REPLY #41668 /* ~Давай свою загадку. Если я не смогу ответить на нее — Кхалид твой.~ */ DO ~SetGlobal("BD_Sacrifice_Khalid","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #41669 /* ~Оставить Кхалида в копях? Ни за что и никогда!~ */ DO ~SetGlobal("BD_Saved_Khalid","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDKHALIJ~ 42
  IF ~~ THEN REPLY #41670 /* ~Только <PRO_MANWOMAN> без чести так пожертвует своим другом. Если я не смогу ответить на твою загадку, забирай мою душу. Согласен?~ */ GOTO 113
  IF ~~ THEN REPLY #41671 /* ~Мне надоела эта игра, дьявол. Впусти меня в башню. ЖИВО.~ */ GOTO 12
END

IF ~~ THEN BEGIN 99 // from: 21.14 22.7 23.9 24.4 26.14 27.7 28.9 29.4 30.14 31.7 32.9 33.4 34.14 35.7 36.9 37.4 38.14 39.7 40.9 41.4 42.14 43.7 44.9 45.4 46.14 47.7 48.9 49.4 50.14 51.7 52.9 53.4 54.14 55.7 56.9 57.4 58.14 59.7 60.9 61.4 62.14 63.7 64.9 65.4 66.14 67.7 68.9 69.4 70.14 71.7 72.9 73.4 74.14 75.7 76.9 77.4 78.14 79.7 80.9 81.4 82.14 83.7 84.9 85.4 86.14 87.7 88.9 89.4 90.14 91.7 92.9 93.4
  SAY #41673 /* ~Юная друидка выступит наградой. У нее замечательная сила духа. Трикс чувствует это. Осквернитель будет рад прикончить этот дух.~ */
  IF ~~ THEN GOTO 100
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN DO ~SetGlobal("BD_Saved_Jaheira","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDKHALIJ~ 41
END

IF ~~ THEN BEGIN 100 // from: 99.0
  SAY #41675 /* ~Что скажешь? Проиграешь пари, потеряешь друидку. Более чем справедливо.~ */
  IF ~~ THEN REPLY #41676 /* ~Извини, Джахейра. У меня нет другого выбора. Хорошо, Трикс. Ставка сделана.~ */ DO ~SetGlobal("BD_Sacrifice_Jaheira","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #41677 /* ~Рисковать душой Джахейры в пари с дьяволом? Я так не думаю. Выбирай другого.~ */ DO ~SetGlobal("BD_Saved_Jaheira","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDJAHEIJ~ 58
  IF ~~ THEN REPLY #41678 /* ~Только <PRO_MANWOMAN> без жалости пожертвует таким другом. Если я не отгадаю твою загадку, забирай меня. Согласен?~ */ GOTO 113
  IF ~~ THEN REPLY #41679 /* ~Вот мое предложение, дьявол. Ты позволишь мне пройти в башню, а я обещаю, что не разорву тебя на части. Это лучшее предложение.~ */ GOTO 12
END

IF ~~ THEN BEGIN 101 // from: 21.12 22.5 23.3 24.9 26.12 27.5 28.3 29.9 30.12 31.5 32.3 33.9 34.12 35.5 36.3 37.9 38.12 39.5 40.3 41.9 42.12 43.5 44.3 45.9 46.12 47.5 48.3 49.9 50.12 51.5 52.3 53.9 54.12 55.5 56.3 57.9 58.12 59.5 60.3 61.9 62.12 63.5 64.3 65.9 66.12 67.5 68.3 69.9 70.12 71.5 72.3 73.9 74.12 75.5 76.3 77.9 78.12 79.5 80.3 81.9 82.12 83.5 84.3 85.9 86.12 87.5 88.3 89.9 90.12 91.5 92.3 93.9
  SAY #41681 /* ~Следопыт. От него разит безумием. Он преуспеет на службе у Осквернителя. Проиграешь пари, и он достанется Триксу.~ */
  IF ~~ THEN GOTO 102
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN DO ~SetGlobal("BD_Saved_Minsc","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDDYNAHJ~ 109
END

IF ~~ THEN BEGIN 102 // from: 101.0
  SAY #41683 /* ~Минус маленький следопыт, если не ответишь на загадку. Ну, может быть не такой маленький по понятием человеческого рода, но ты понимаешь, что Трикс имеет в виду. Я не о многом прошу, не так ли?~ */
  IF ~~ THEN REPLY #41684 /* ~Хорошо, Трикс. Ты выиграл пари. Извини, Минск.~ */ DO ~SetGlobal("BD_Sacrifice_Minsc","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #41685 /* ~Подумай еще раз, бесчестный. Минск покинет это место вместе со мной.~ */ DO ~SetGlobal("BD_Saved_Minsc","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDMINSCJ~ 96
  IF ~~ THEN REPLY #41686 /* ~Ты полагаешь, я рискну таким другом, как Минск? Подумай еще раз. Если я не смогу ответить на твою загадку, забирай мою душу. Согласен?~ */ GOTO 113
  IF ~~ THEN REPLY #41687 /* ~С меня достаточно твоих игр, дьявол. Посторонись или поплатишься.~ */ GOTO 12
END

IF ~~ THEN BEGIN 103 // from: 21.1 22.9 23.11 24.6 26.1 27.9 28.11 29.6 30.1 31.9 32.11 33.6 34.1 35.9 36.11 37.6 38.1 39.9 40.11 41.6 42.1 43.9 44.11 45.6 46.1 47.9 48.11 49.6 50.1 51.9 52.11 53.6 54.1 55.9 56.11 57.6 58.1 59.9 60.11 61.6 62.1 63.9 64.11 65.6 66.1 67.9 68.11 69.6 70.1 71.9 72.11 73.6 74.1 75.9 76.11 77.6 78.1 79.9 80.11 81.6 82.1 83.9 84.11 85.6 86.1 87.9 88.11 89.6 90.1 91.9 92.11 93.6
  SAY #38900 /* ~Монах подойдет. Столь аппетитная темнота окружает его. Ответь неправильно и монах будет принадлежать Триксу.~ */
  IF ~~ THEN REPLY #38901 /* ~Да будет так. Давай свою загадку. Если я не смогу ответить правильно, Расаад твой.~ */ DO ~SetGlobal("BD_Sacrifice_Rasaad","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38902 /* ~Расаад слишком хорош для твоей грязной душонки, Трикс.~ */ DO ~SetGlobal("BD_Saved_Rasaad","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDRASAAJ~ 44
  IF ~~ THEN REPLY #38903 /* ~Кем же я стану, если выставлю на кон честную душу Расаада? Нет, вот наше пари: если я не отвечу правильно, ты заберешь мою душу. Идет?~ */ GOTO 113
  IF ~~ THEN REPLY #38904 /* ~Посторонись и дай мне пройти в башню, Трикс, иначе я покажу тебе подлинную тьму, что зиждется во мне.~ */ GOTO 12
END

IF ~~ THEN BEGIN 104 // from: 21.2 22.10 23.12 24.15 26.2 27.10 28.12 29.15 30.2 31.10 32.12 33.15 34.2 35.10 36.12 37.15 38.2 39.10 40.12 41.15 42.2 43.10 44.12 45.15 46.2 47.10 48.12 49.15 50.2 51.10 52.12 53.15 54.2 55.10 56.12 57.15 58.2 59.10 60.12 61.15 62.2 63.10 64.12 65.15 66.2 67.10 68.12 69.15 70.2 71.10 72.12 73.15 74.2 75.10 76.12 77.15 78.2 79.10 80.12 81.15 82.2 83.10 84.12 85.15 86.2 87.10 88.12 89.15 90.2 91.10 92.12 93.15
  SAY #38905 /* ~Вот эта женщина с тусклой улыбкой. Если ты ответишь неверно, Трикс заберет ее.~ */
  IF ~~ THEN REPLY #38906 /* ~Давай уже загадку. Если я провалюсь, забирай ее. Прости, Сафана. Мне нужно пройти через эту дверь.~ */ DO ~SetGlobal("BD_Sacrifice_Safana","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38907 /* ~В Сафане есть нечто большее, чем улыбка. Я не позволю тебе забрать ее.~ */ DO ~SetGlobal("BD_Saved_Safana","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDSAFANJ~ 101
  IF ~~ THEN REPLY #38908 /* ~Нет. Я не поставлю жизнь Сафаны на кон в пари с дьяволом. Если я не разгадаю твою загадку, ты заберешь мою душу. По рукам?~ */ GOTO 113
  IF ~~ THEN REPLY #38909 /* ~Больше никаких игр, Трикс. Я не в настроении играть. Пропусти меня в башню или заплатишь суровую цену.~ */ GOTO 12
END

IF ~~ THEN BEGIN 105 // from: 21.3 22.11 23.13 24.2 26.3 27.11 28.13 29.2 30.3 31.11 32.13 33.2 34.3 35.11 36.13 37.2 38.3 39.11 40.13 41.2 42.3 43.11 44.13 45.2 46.3 47.11 48.13 49.2 50.3 51.11 52.13 53.2 54.3 55.11 56.13 57.2 58.3 59.11 60.13 61.2 62.3 63.11 64.13 65.2 66.3 67.11 68.13 69.2 70.3 71.11 72.13 73.2 74.3 75.11 76.13 77.2 78.3 79.11 80.13 81.2 82.3 83.11 84.13 85.2 86.3 87.11 88.13 89.2 90.3 91.11 92.13 93.2
  SAY #38910 /* ~Красный Волшебник станет великолепной закуской. Если Трикс выиграет пари, он сегодня же ночью насладится плотью колдуна.~ */
  IF ~~ THEN REPLY #38911 /* ~Тебе нужен Эдвин? Идет. Давай свою загадку. Если я не смогу ответить верно, забирай его.~ */ DO ~SetGlobal("BD_Sacrifice_Edwin","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38912 /* ~Посиди на диете, Трикс... тэец нужен мне, и ты не наложишь на него свои лапы. Выбери кого-нибудь другого или отойди и дай мне пройти.~ */ DO ~SetGlobal("BD_Saved_Edwin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDEDWINJ~ 83
  IF ~~ THEN REPLY #38913 /* ~У него, конечно, есть свои грешки, но я не буду рисковать душой Эдвина Одессейрона. Если я не смогу ответить на твою загадку, ты заберешь мою душу. Согласен?~ */ GOTO 113
  IF ~~ THEN REPLY #38914 /* ~Я накормлю тебя твоими же потрохами, если ты не дашь мне пройти. Хватит игр.~ */ GOTO 12
END

IF ~~ THEN BEGIN 106 // from: 21.4 22.12 23.14 24.3 26.4 27.12 28.14 29.3 30.4 31.12 32.14 33.3 34.4 35.12 36.14 37.3 38.4 39.12 40.14 41.3 42.4 43.12 44.14 45.3 46.4 47.12 48.14 49.3 50.4 51.12 52.14 53.3 54.4 55.12 56.14 57.3 58.4 59.12 60.14 61.3 62.4 63.12 64.14 65.3 66.4 67.12 68.14 69.3 70.4 71.12 72.14 73.3 74.4 75.12 76.14 77.3 78.4 79.12 80.14 81.3 82.4 83.12 84.14 85.3 86.4 87.12 88.14 89.3 90.4 91.12 92.14 93.3
  SAY #38915 /* ~Твой колдун дроу, кажется, сможет меня поразвлечь. Если ты не ответишь на мой вопрос и проиграешь пари, ты его потеряешь.~ */
  IF ~~ THEN REPLY #38916 /* ~Отлично. Если я проиграю, надеюсь он доставит тебе удовольствие.~ */ DO ~SetGlobal("BD_Sacrifice_Baeloth","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38917 /* ~Мне не с руки терять такого лакея, как Баелот. Ну что я тут могу сказать? Наивная деревенщина всегда меня смешила.~ */ DO ~SetGlobal("BD_Saved_Baeloth","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDBAELOJ~ 38
  IF ~~ THEN REPLY #38918 /* ~Я не прощу себе, если поставлю друга на кон. Если я не отвечу на твой вопрос, то ты заберешь мою душу, не Баелота. Ну как?~ */ GOTO 113
  IF ~~ THEN REPLY #38919 /* ~Пусти меня в башню, Трикс, или я лично развлеку тебя в последний раз.~ */ GOTO 12
END

IF ~~ THEN BEGIN 107 // from: 21.5 22.13 23.15 24.1 26.5 27.13 28.15 29.1 30.5 31.13 32.15 33.1 34.5 35.13 36.15 37.1 38.5 39.13 40.15 41.1 42.5 43.13 44.15 45.1 46.5 47.13 48.15 49.1 50.5 51.13 52.15 53.1 54.5 55.13 56.15 57.1 58.5 59.13 60.15 61.1 62.5 63.13 64.15 65.1 66.5 67.13 68.15 69.1 70.5 71.13 72.15 73.1 74.5 75.13 76.15 77.1 78.5 79.13 80.15 81.1 82.5 83.13 84.15 85.1 86.5 87.13 88.15 89.1 90.5 91.13 92.15 93.1
  SAY #38920 /* ~Трикс видит что-то в гоблине, который следует за тобой... он заинтригован ее потенциалом. Если победа останется за Триксом, он, пожалуй, заберет ее.~ */
  IF ~~ THEN REPLY #38921 /* ~Давай свою загадку. Если я не смогу ответить, М'Кхиин твоя.~ */ DO ~SetGlobal("BD_Sacrifice_Mkhiin","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38922 /* ~М'Кхиин натерпелась достаточно боли в своей жизни. Я не собираюсь добавлять еще. Выбери себе другую награду, дьявол.~ */ DO ~SetGlobal("BD_Saved_Mkhiin","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDMKHIIJ~ 106
  IF ~~ THEN REPLY #38923 /* ~М'Кхиин слишком часто становилась разменной монетой, в угоду чужому желанию... она заслуживает лучшего отношения и она его получит, по крайней мере, от меня. Вот тебе сделка, дьявол: если я не разгадаю твою загадку, ты забираешь мою душу. Согласен?~ */ GOTO 113
  IF ~~ THEN REPLY #38924 /* ~Я не собираюсь играть в твои игры, дьявол. Посторонись или заплатишь.~ */ GOTO 12
END

IF ~~ THEN BEGIN 108 // from: 21.6 22.14 23.1 24.11 26.6 27.14 28.1 29.11 30.6 31.14 32.1 33.11 34.6 35.14 36.1 37.11 38.6 39.14 40.1 41.11 42.6 43.14 44.1 45.11 46.6 47.14 48.1 49.11 50.6 51.14 52.1 53.11 54.6 55.14 56.1 57.11 58.6 59.14 60.1 61.11 62.6 63.14 64.1 65.11 66.6 67.14 68.1 69.11 70.6 71.14 72.1 73.11 74.6 75.14 76.1 77.11 78.6 79.14 80.1 81.11 82.6 83.14 84.1 85.11 86.6 87.14 88.1 89.11 90.6 91.14 92.1 93.11
  SAY #38925 /* ~Триксу не нравится как блестят глаза этого гнома. Если ты не ответишь правильно на загадку, Трикс заберет его. Посмотрим, долго ли он тогда проулыбается.~ */
  IF ~~ THEN REPLY #38926 /* ~Я не так долго знаю Глинта Гарднерсонсона, но, как мне кажется, даже тебе будет проблематично стереть эту улыбку с его лица, нечестивый. Загадывай загадку. Если я не отвечу, ты сможешь это проверить.~ */ DO ~SetGlobal("BD_Sacrifice_Glint","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38927 /* ~Нет, мы отказываемся. Я не оставлю Глинта в твоих когтях, Трикс. Если ты действительно хочешь заключить пари, то выбери себе другой приз.~ */ DO ~SetGlobal("BD_Saved_Glint","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDGLINTJ~ 110
  IF ~~ THEN REPLY #38928 /* ~Тут нужно нечто большее, чем просто демон, чтобы смутить Глинта, Трикс... но ты вряд ли это узнаешь, так как спорить мы будем на мою душу. Солгласен?~ */ GOTO 113
  IF ~~ THEN REPLY #38929 /* ~Посторонись и пусти нас в башню, демон, или, клянусь тебе, ты больше никогда не будешь улыбаться.~ */ GOTO 12
END

IF ~~ THEN BEGIN 109 // from: 21.7 22.15 23.2 24.12 26.7 27.15 28.2 29.12 30.7 31.15 32.2 33.12 34.7 35.15 36.2 37.12 38.7 39.15 40.2 41.12 42.7 43.15 44.2 45.12 46.7 47.15 48.2 49.12 50.7 51.15 52.2 53.12 54.7 55.15 56.2 57.12 58.7 59.15 60.2 61.12 62.7 63.15 64.2 65.12 66.7 67.15 68.2 69.12 70.7 71.15 72.2 73.12 74.7 75.15 76.2 77.12 78.7 79.15 80.2 81.12 82.7 83.15 84.2 85.12 86.7 87.15 88.2 89.12 90.7 91.15 92.2 93.12
  SAY #38930 /* ~Трикс всегда узнает запах слуги Ур-Готоза, если учует такового. Полуорк станет наградой Трикса, если ты не разгадаешь на загадку.~ */
  IF ~~ THEN REPLY #38931 /* ~Согласен.~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38932 /* ~Ха! Я уже почти готов<PRO_HIMHER> согласиться на твое предложение, так как знаю, что если Дорн Иль-Кхан станет твоим пленником, долго тебе не прожить. Но нет, он слишком важен для меня. Выбери кого-нибудь другого.~ */ DO ~SetGlobal("BD_Saved_Dorn","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDDORNJ~ 60
  IF ~~ THEN REPLY #38933 /* ~Я подозреваю, что хозяин Дорн Иль-Кхана предъявит нам претензии, если я соглашусь на твое предложение и проиграю. Есть только одна душа, за которую я могу говорить уверенно, и она принадлежит мне. Если я не отвечу правильно, забирай ее. Как тебе?~ */ GOTO 113
  IF ~~ THEN REPLY #38934 /* ~Я не буду играть в твои мудреные игры, дьявол. Посторонись или дорого заплатишь.~ */ GOTO 12
END

IF ~~ THEN BEGIN 110 // from: 21.8 22.1 23.5 24.13 26.8 27.1 28.5 29.13 30.8 31.1 32.5 33.13 34.8 35.1 36.5 37.13 38.8 39.1 40.5 41.13 42.8 43.1 44.5 45.13 46.8 47.1 48.5 49.13 50.8 51.1 52.5 53.13 54.8 55.1 56.5 57.13 58.8 59.1 60.5 61.13 62.8 63.1 64.5 65.13 66.8 67.1 68.5 69.13 70.8 71.1 72.5 73.13 74.8 75.1 76.5 77.13 78.8 79.1 80.5 81.13 82.8 83.1 84.5 85.13 86.8 87.1 88.5 89.13 90.8 91.1 92.5 93.13
  SAY #38935 /* ~Необузданный маг, на мой взгляд, достаточно пылкая, не так ли? Трикс хорошо с ней позабавится. Если ты не отгадаешь загадку и не дашь правильный ответ, Трикс заберет ее, хорошо?~ */
  IF ~~ THEN REPLY #38936 /* ~Я согласен на твои условия, но ты должен знать: если существует способ спалить все Круги Ада, то он у Ниры.~ */ DO ~SetGlobal("BD_Sacrifice_Neera","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38937 /* ~Не более пылкая, чем честная. Ты всерьез думаешь, что я рискну ей? В таком случае подумай еще раз. Пусть твоим трофеем станет кто-то другой... ты никогда не получишь Ниру.~ */ DO ~SetGlobal("BD_Saved_Neera","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDNEERAJ~ 61
  IF ~~ THEN REPLY #38938 /* ~Я ни за что не поставлю на кон души друзей — только свою собственную. Если я проиграю, можешь забирать мою. Что скажешь?~ */ GOTO 113
  IF ~~ THEN REPLY #38939 /* ~Я не буду играть в твои мудреные игры, дьявол. Посторонись или дорого заплатишь.~ */ GOTO 12
END

IF ~~ THEN BEGIN 111 // from: 21.9 22.2 23.6 24.7 26.9 27.2 28.6 29.7 30.9 31.2 32.6 33.7 34.9 35.2 36.6 37.7 38.9 39.2 40.6 41.7 42.9 43.2 44.6 45.7 46.9 47.2 48.6 49.7 50.9 51.2 52.6 53.7 54.9 55.2 56.6 57.7 58.9 59.2 60.6 61.7 62.9 63.2 64.6 65.7 66.9 67.2 68.6 69.7 70.9 71.2 72.6 73.7 74.9 75.2 76.6 77.7 78.9 79.2 80.6 81.7 82.9 83.2 84.6 85.7 86.9 87.2 88.6 89.7 90.9 91.2 92.6 93.7
  SAY #38940 /* ~А здесь у нас действительно необычная дроу. Почти все они принадлежат Паучьей Королеве... но не эта. Если ты не дашь Триксу правильный ответ, она будет принадлежать ему.~ */
  IF ~~ THEN REPLY #38941 /* ~Она сродни Паучьей Королеве. Я принимаю твои условия. Если я не отвечу на твою загадку, Викония твоя.~ */ DO ~SetGlobal("BD_Sacrifice_Viconia","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38942 /* ~Викония никогда не будет твоей, Трикс. Тебе придется выбрать другой приз.~ */ DO ~SetGlobal("BD_Saved_Viconia","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDVICONJ~ 52
  IF ~~ THEN REPLY #38943 /* ~Викония принадлежит Шар и так всё и останется. Если я не отгадаю твою загадку, забирай мою душу. Что скажешь?~ */ GOTO 113
  IF ~~ THEN REPLY #38944 /* ~Я не буду играть в твои мудреные игры, дьявол. Посторонись или дорого заплатишь.~ */ GOTO 12
END

IF ~~ THEN BEGIN 112 // from: 21.10 22.3 23.7 24.8 26.10 27.3 28.7 29.8 30.10 31.3 32.7 33.8 34.10 35.3 36.7 37.8 38.10 39.3 40.7 41.8 42.10 43.3 44.7 45.8 46.10 47.3 48.7 49.8 50.10 51.3 52.7 53.8 54.10 55.3 56.7 57.8 58.10 59.3 60.7 61.8 62.10 63.3 64.7 65.8 66.10 67.3 68.7 69.8 70.10 71.3 72.7 73.8 74.10 75.3 76.7 77.8 78.10 79.3 80.7 81.8 82.10 83.3 84.7 85.8 86.10 87.3 88.7 89.8 90.10 91.3 92.7 93.8
  SAY #38945 /* ~Лусканский скальд скрасит скучное пребывание в этой унылой бездне. Если ты не ответишь на вопрос Трикса, я заберу его к себе.~ */
  IF ~~ THEN REPLY #38946 /* ~Несомненно, он сможет это сделать, но только если я не отгадаю твою загадку, чему не бывать. Я согласен на твои условия, дьявол. Если ты выиграешь пари, то Вогильн останется с тобой.~ */ DO ~SetGlobal("BD_Sacrifice_Voghiln","bd4500",1)
SetGlobal("bd_thrix_sacrifice_companion","global",1)
~ GOTO 116
  IF ~~ THEN REPLY #38947 /* ~Я не собираюсь отказывать себе в удовольствии, которое доставляет компания Вогильна. Ты не получишь его, выбери себе другой приз.~ */ DO ~SetGlobal("BD_Saved_Voghiln","bd4500",1)
IncrementGlobal("BD_NumInParty","bd4500",1)
~ EXTERN ~BDVOGHIJ~ 36
  IF ~~ THEN REPLY #38948 /* ~Только <PRO_MANWOMAN> без жалости пожертвует таким другом. Если я не отгадаю твою загадку, забирай меня. Согласен?~ */ GOTO 113
  IF ~~ THEN REPLY #38949 /* ~Я не буду играть в твои мудреные игры, дьявол. Посторонись или дорого заплатишь.~ */ GOTO 12
END

IF ~~ THEN BEGIN 113 // from: 18.0 20.4 25.0 96.2 98.2 100.2 102.2 103.2 104.2 105.2 106.2 107.2 108.2 109.2 110.2 111.2 112.2 114.0
  SAY #38950 /* ~Ты охотно ставишь на кон свою душу? Ох, Триксу это НРАВИТСЯ. И он согласен... пополнить свою коллекцию. А теперь слушай загадку.~ [BD38950] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_sacrifice_self","global",1)
SetGlobal("bd_thrix_sacrifice_companion","global",0)
~ GOTO 116
END

IF ~~ THEN BEGIN 114 // from: 94.4 94.9 94.15
  SAY #39831 /* ~Что за игру ты затеваешь, <CHARNAME>? Чью душу ты поставишь, если не одну из этих?~ */
  IF ~~ THEN REPLY #39832 /* ~Я отвечаю только за одну душу — свою собственную.~ */ GOTO 113
  IF ~~ THEN REPLY #39833 /* ~Никаких душ, демон. Призом победителя будет жизнь, а проигравшего ждет небытие. И итог определится в бою!~ */ GOTO 115
END

IF ~~ THEN BEGIN 115 // from: 114.1 117.6
  SAY #39834 /* ~Ха! Ты считаешь, что Трикс Осквернитель запачкает когти твоей кровью? Нет, <CHARNAME>, мы не будем сражаться. Не сегодня, когда демоны дружные Триксу могут сражаться за него. И пока ты пробиваешься сквозь их ряды, господин Трикса уже покончит с Сияющей Леди.~ [BD39834] */
  IF ~~ THEN DO ~Unlock("door01")
SetGlobal("bd_thrix_plot","global",20)
SetGlobal("bd_thrix_mark_player","global",1)
AddJournalEntry(69988,QUEST_DONE)
AddJournalEntry(59846,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 116 // from: 96.0 98.0 100.0 102.0 103.0 104.0 105.0 106.0 107.0 108.0 109.0 110.0 111.0 112.0 113.0
  SAY #38952 /* ~Тебе должна понравиться моя загадка, дитя Баала. Она придумана специально для тебя.~ [BD38952] */
  IF ~~ THEN GOTO 117
END

IF ~~ THEN BEGIN 117 // from: 116.0
  SAY #38743 /* ~Скажи мне, о чём я веду речь:

Это полезный инструмент, но многие его презирают.
На свету оно свергает царства; во тьме же нации хранит.
Нищие боятся его ежедневно; короли при этом во страхе глубоко.
Ты рожден<PRO_HIMHER> ему в услужение, но от этого, скорей всего, падешь.

Что это?~ [BD38743] */
  IF ~~ THEN REPLY #38953 /* ~Это может быть только мой отец.~ */ DO ~SetGlobal("BD_Thrix_riddle_lost","GLOBAL",1)
SetGlobal("BD_Thrix_plot","GLOBAL",10)
~ GOTO 121
  IF ~~ THEN REPLY #38954 /* ~Это я, Порождение Баала.~ */ DO ~SetGlobal("BD_Thrix_riddle_lost","GLOBAL",1)
SetGlobal("BD_Thrix_plot","GLOBAL",10)
~ GOTO 122
  IF ~~ THEN REPLY #38955 /* ~Ты говоришь об убийстве, дьявол.~ */ DO ~SetGlobal("BD_Thrix_riddle_won","GLOBAL",1)
SetGlobal("BD_Thrix_plot","GLOBAL",10)
~ GOTO 142
  IF ~~ THEN REPLY #38956 /* ~Саботаж!~ */ DO ~SetGlobal("BD_Thrix_riddle_lost","GLOBAL",1)
SetGlobal("BD_Thrix_plot","GLOBAL",10)
~ GOTO 120
  IF ~~ THEN REPLY #69983 /* ~Ответ - судьба.~ */ DO ~SetGlobal("BD_Thrix_riddle_lost","GLOBAL",1)
SetGlobal("BD_Thrix_plot","GLOBAL",10)
~ GOTO 118
  IF ~~ THEN REPLY #69984 /* ~Это, должно быть, яд.~ */ DO ~SetGlobal("BD_Thrix_riddle_lost","GLOBAL",1)
SetGlobal("BD_Thrix_plot","GLOBAL",10)
~ GOTO 119
  IF ~~ THEN REPLY #38957 /* ~Это какая-то бессмыслица, нелепое пари. Нужно было уйти с моего пути, когда у тебя был шанс, Трикс.~ */ DO ~SetGlobal("BD_Thrix_riddle_lost","GLOBAL",1)
SetGlobal("BD_Thrix_plot","GLOBAL",10)
~ GOTO 115
END

IF ~~ THEN BEGIN 118 // from: 117.4
  SAY #69985 /* ~Судьба? ХА-ХА-ХА-ХА! Если ты был рожден, чтобы управлять судьбой, тебе это не слишком удалось, дитя Баала. Ты проиграл. Теперь Трикс заберет свое.~ */
  IF ~~ THEN GOTO 138
  IF ~  Global("BD_Sacrifice_Rasaad","bd4500",1)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 123
  IF ~  Global("BD_Sacrifice_Safana","bd4500",1)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 124
  IF ~  Global("BD_Sacrifice_Edwin","bd4500",1)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 125
  IF ~  Global("BD_Sacrifice_Baeloth","bd4500",1)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 126
  IF ~  Global("BD_Sacrifice_Mkhiin","bd4500",1)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 127
  IF ~  Global("BD_Sacrifice_Glint","bd4500",1)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 128
  IF ~  Global("BD_Sacrifice_Dorn","bd4500",1)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 129
  IF ~  Global("BD_Sacrifice_Neera","bd4500",1)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 130
  IF ~  Global("BD_Sacrifice_Viconia","bd4500",1)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 132
  IF ~  Global("BD_Sacrifice_Voghiln","bd4500",1)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 133
  IF ~  Global("BD_Sacrifice_Minsc","bd4500",1)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 137
  IF ~  Global("BD_Sacrifice_Khalid","bd4500",1)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 135
  IF ~  Global("BD_Sacrifice_Jaheira","bd4500",1)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 136
  IF ~  Global("BD_Sacrifice_Dynaheir","bd4500",1)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 134
END

IF ~~ THEN BEGIN 119 // from: 117.5
  SAY #69986 /* ~Яд? Нет, это - всего лишь одна форма из многих, которые оно может принимать. Теперь Трикс заберет своё.~ */
  IF ~~ THEN GOTO 138
  IF ~  Global("BD_Sacrifice_Rasaad","bd4500",1)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 123
  IF ~  Global("BD_Sacrifice_Safana","bd4500",1)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 124
  IF ~  Global("BD_Sacrifice_Edwin","bd4500",1)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 125
  IF ~  Global("BD_Sacrifice_Baeloth","bd4500",1)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 126
  IF ~  Global("BD_Sacrifice_Mkhiin","bd4500",1)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 127
  IF ~  Global("BD_Sacrifice_Glint","bd4500",1)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 128
  IF ~  Global("BD_Sacrifice_Dorn","bd4500",1)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 129
  IF ~  Global("BD_Sacrifice_Neera","bd4500",1)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 130
  IF ~  Global("BD_Sacrifice_Viconia","bd4500",1)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 132
  IF ~  Global("BD_Sacrifice_Voghiln","bd4500",1)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 133
  IF ~  Global("BD_Sacrifice_Minsc","bd4500",1)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 137
  IF ~  Global("BD_Sacrifice_Khalid","bd4500",1)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 135
  IF ~  Global("BD_Sacrifice_Jaheira","bd4500",1)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 136
  IF ~  Global("BD_Sacrifice_Dynaheir","bd4500",1)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 134
END

IF ~~ THEN BEGIN 120 // from: 117.3
  SAY #38958 /* ~Чересчур мелочно. Нет. Трикс заберет что ему причитается.~ */
  IF ~~ THEN GOTO 138
  IF ~  Global("BD_Sacrifice_Rasaad","bd4500",1)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 123
  IF ~  Global("BD_Sacrifice_Safana","bd4500",1)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 124
  IF ~  Global("BD_Sacrifice_Edwin","bd4500",1)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 125
  IF ~  Global("BD_Sacrifice_Baeloth","bd4500",1)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 126
  IF ~  Global("BD_Sacrifice_Mkhiin","bd4500",1)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 127
  IF ~  Global("BD_Sacrifice_Glint","bd4500",1)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 128
  IF ~  Global("BD_Sacrifice_Dorn","bd4500",1)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 129
  IF ~  Global("BD_Sacrifice_Neera","bd4500",1)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 130
  IF ~  Global("BD_Sacrifice_Viconia","bd4500",1)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 132
  IF ~  Global("BD_Sacrifice_Voghiln","bd4500",1)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 133
  IF ~  Global("BD_Sacrifice_Minsc","bd4500",1)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 137
  IF ~  Global("BD_Sacrifice_Khalid","bd4500",1)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 135
  IF ~  Global("BD_Sacrifice_Jaheira","bd4500",1)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 136
  IF ~  Global("BD_Sacrifice_Dynaheir","bd4500",1)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 134
END

IF ~~ THEN BEGIN 121 // from: 117.0
  SAY #38959 /* ~Мертвый Владыка Убийств? Нет. Это неправильный ответ.~ [BD38959] */
  IF ~~ THEN GOTO 138
  IF ~  Global("BD_Sacrifice_Rasaad","bd4500",1)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 123
  IF ~  Global("BD_Sacrifice_Safana","bd4500",1)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 124
  IF ~  Global("BD_Sacrifice_Edwin","bd4500",1)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 125
  IF ~  Global("BD_Sacrifice_Baeloth","bd4500",1)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 126
  IF ~  Global("BD_Sacrifice_Mkhiin","bd4500",1)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 127
  IF ~  Global("BD_Sacrifice_Glint","bd4500",1)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 128
  IF ~  Global("BD_Sacrifice_Dorn","bd4500",1)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 129
  IF ~  Global("BD_Sacrifice_Neera","bd4500",1)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 130
  IF ~  Global("BD_Sacrifice_Viconia","bd4500",1)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 132
  IF ~  Global("BD_Sacrifice_Voghiln","bd4500",1)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 133
  IF ~  Global("BD_Sacrifice_Minsc","bd4500",1)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 137
  IF ~  Global("BD_Sacrifice_Khalid","bd4500",1)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 135
  IF ~  Global("BD_Sacrifice_Jaheira","bd4500",1)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 136
  IF ~  Global("BD_Sacrifice_Dynaheir","bd4500",1)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 134
END

IF ~~ THEN BEGIN 122 // from: 117.1
  SAY #38960 /* ~Ты всего лишь инструмент, дитя Баала. Не верно. Ты не одолел<PRO_HIMHER> Трикса Осквернителя.~ */
  IF ~~ THEN GOTO 138
  IF ~  Global("BD_Sacrifice_Rasaad","bd4500",1)
IsValidForPartyDialogue("RASAAD")
~ THEN GOTO 123
  IF ~  Global("BD_Sacrifice_Safana","bd4500",1)
IsValidForPartyDialogue("SAFANA")
~ THEN GOTO 124
  IF ~  Global("BD_Sacrifice_Edwin","bd4500",1)
IsValidForPartyDialogue("EDWIN")
~ THEN GOTO 125
  IF ~  Global("BD_Sacrifice_Baeloth","bd4500",1)
IsValidForPartyDialogue("BAELOTH")
~ THEN GOTO 126
  IF ~  Global("BD_Sacrifice_Mkhiin","bd4500",1)
IsValidForPartyDialogue("MKHIIN")
~ THEN GOTO 127
  IF ~  Global("BD_Sacrifice_Glint","bd4500",1)
IsValidForPartyDialogue("GLINT")
~ THEN GOTO 128
  IF ~  Global("BD_Sacrifice_Dorn","bd4500",1)
IsValidForPartyDialogue("DORN")
~ THEN GOTO 129
  IF ~  Global("BD_Sacrifice_Neera","bd4500",1)
IsValidForPartyDialogue("NEERA")
~ THEN GOTO 130
  IF ~  Global("BD_Sacrifice_Viconia","bd4500",1)
IsValidForPartyDialogue("VICONIA")
~ THEN GOTO 132
  IF ~  Global("BD_Sacrifice_Voghiln","bd4500",1)
IsValidForPartyDialogue("VOGHILN")
~ THEN GOTO 133
  IF ~  Global("BD_Sacrifice_Minsc","bd4500",1)
IsValidForPartyDialogue("MINSC")
~ THEN GOTO 137
  IF ~  Global("BD_Sacrifice_Khalid","bd4500",1)
IsValidForPartyDialogue("KHALID")
~ THEN GOTO 135
  IF ~  Global("BD_Sacrifice_Jaheira","bd4500",1)
IsValidForPartyDialogue("JAHEIRA")
~ THEN GOTO 136
  IF ~  Global("BD_Sacrifice_Dynaheir","bd4500",1)
IsValidForPartyDialogue("DYNAHEIR")
~ THEN GOTO 134
END

IF ~~ THEN BEGIN 123 // from: 118.1 119.1 120.1 121.1 122.1
  SAY #38961 /* ~Отныне твоя душа принадлежит Триксу, почитатель Селуне. Впереди тебя ожидает темнейшая ночь, вглядываясь в которую, ты не увидишь ни капли света своей госпожи, лишь всеобъемлющий облик Трикса.~ */
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #38962 /* ~Прости, Расаад.~ */ DO ~SetGlobal("bd_thrix_mark_rasaad","global",1)
~ EXTERN ~BDVICONJ~ 53
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #38962 /* ~Прости, Расаад.~ */ DO ~SetGlobal("bd_thrix_mark_rasaad","global",1)
~ EXTERN ~BDRASAAJ~ 45
  IF ~~ THEN REPLY #38963 /* ~Ничего подобного. Мертвые дьяволы не забирают души.~ */ GOTO 10
END

IF ~~ THEN BEGIN 124 // from: 118.2 119.2 120.2 121.2 122.2
  SAY #38964 /* ~Твоя душа покинет тебя, женщина. Живи и знай, что ты отмечена клеймом Трикса.~ */
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #38965 /* ~Я подвел<PRO_HIMHER> тебя, Сафана. Но сделка есть сделка.~ */ DO ~SetGlobal("bd_thrix_mark_safana","global",1)
~ EXTERN ~BDEDWINJ~ 84
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #38965 /* ~Я подвел<PRO_HIMHER> тебя, Сафана. Но сделка есть сделка.~ */ DO ~SetGlobal("bd_thrix_mark_safana","global",1)
~ EXTERN ~BDSAFANJ~ 102
  IF ~~ THEN REPLY #38966 /* ~Ничего подобного. Мертвые дьяволы не забирают души.~ */ GOTO 10
END

IF ~~ THEN BEGIN 125 // from: 118.3 119.3 120.3 121.3 122.3
  SAY #38967 /* ~Однажды Трикс попирует душой Красного Волшебника. Цени каждое мгновение жизни, тэйский маг, ибо неизвестно, когда она оборвется.~ */
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #38968 /* ~Очень жаль потерять тебя, Эдвин.~ */ DO ~SetGlobal("bd_thrix_mark_edwin","global",1)
~ EXTERN ~BDDYNAHJ~ 110
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #38968 /* ~Очень жаль потерять тебя, Эдвин.~ */ DO ~SetGlobal("bd_thrix_mark_edwin","global",1)
~ EXTERN ~BDEDWINJ~ 85
  IF ~~ THEN REPLY #38969 /* ~Ничего подобного. Мертвые дьяволы не забирают души.~ */ GOTO 10
END

IF ~~ THEN BEGIN 126 // from: 118.4 119.4 120.4 121.4 122.4
  SAY #38970 /* ~Душа дроу теперь под прицелом. Когда придется время, хозяин ямы станет рабом Трикса.~ */
  IF ~~ THEN REPLY #38971 /* ~Прости, Баэлот, но ты как никто другой должен понимать важность обязательств.~ */ DO ~SetGlobal("bd_thrix_mark_baeloth","global",1)
~ EXTERN ~BDBAELOJ~ 39
  IF ~~ THEN REPLY #38972 /* ~Ничего подобного. Мертвые дьяволы не могут повелевать. Твой конец близок!~ */ GOTO 10
END

IF ~~ THEN BEGIN 127 // from: 118.5 119.5 120.5 121.5 122.5
  SAY #38973 /* ~Твоя душа больше не принадлежит тебе, мелкая гоблинша. Однажды Трикс возьмет то, что его по праву.~ */
  IF ~~ THEN REPLY #38974 /* ~Я подставил<PRO_HIMHER> тебя, М'Кхиин. Прости меня.~ */ DO ~SetGlobal("bd_thrix_mark_mkhiin","global",1)
~ EXTERN ~BDMKHIIJ~ 107
  IF ~~ THEN REPLY #38975 /* ~Ты ничего не сможешь взять, Трикс, потому что будешь мертв.~ */ GOTO 10
END

IF ~~ THEN BEGIN 128 // from: 118.6 119.6 120.6 121.6 122.6
  SAY #38976 /* ~В тебе разливается много света, гном, но отныне он покрыт чернильными пятнами. Трикс отметил твою душу и однажды заберет ее.~ */
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #38977 /* ~Это ужасно, Глинт, я знаю. Но сделка есть сделка.~ */ DO ~SetGlobal("bd_thrix_mark_glint","global",1)
~ EXTERN ~BDJAHEIJ~ 60
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #38977 /* ~Это ужасно, Глинт, я знаю. Но сделка есть сделка.~ */ DO ~SetGlobal("bd_thrix_mark_glint","global",1)
~ EXTERN ~BDGLINTJ~ 111
  IF ~~ THEN REPLY #38978 /* ~Ты ничего не заберешь, Трикс, потому что будешь мертв.~ */ GOTO 10
END

IF ~~ THEN BEGIN 129 // from: 118.7 119.7 120.7 121.7 122.7
  SAY #38979 /* ~Трикс пометил твою душу, полуорк. Преклонись же перед новым господином!~ */
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #38980 /* ~Ну же, Дорн, встань на колени.~ */ DO ~SetGlobal("bd_thrix_mark_dorn","global",1)
~ EXTERN ~BDGLINTJ~ 112
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #38980 /* ~Ну же, Дорн, встань на колени.~ */ DO ~SetGlobal("bd_thrix_mark_dorn","global",1)
~ EXTERN ~BDDORNJ~ 62
  IF ~~ THEN REPLY #38981 /* ~Дорн Иль-Кхан поклоняется только одному единственному дьяволу, Трикс. И ты  — не он. Готовься к забвению.~ */ GOTO 10
END

IF ~~ THEN BEGIN 130 // from: 118.8 119.8 120.8 121.8 122.8
  SAY #38982 /* ~Твоя душа отмечена, эльфийка.~ */
  IF ~~ THEN EXTERN ~BDNEERAJ~ 62
END

IF ~~ THEN BEGIN 131 // from:
  SAY #38984 /* ~Теперь ты принадлежишь Триксу. В тот день, когда я приду за твоей душой, магия тебе не поможет.~ */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #38985 /* ~Пари есть пари, Нира. Прости.~ */ DO ~SetGlobal("bd_thrix_mark_neera","global",1)
~ EXTERN ~BDMINSCJ~ 98
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #38985 /* ~Пари есть пари, Нира. Прости.~ */ DO ~SetGlobal("bd_thrix_mark_neera","global",1)
~ EXTERN ~BDNEERAJ~ 63
  IF ~~ THEN REPLY #38986 /* ~Ты ее не получишь, Трикс, ибо умрешь.~ */ GOTO 10
END

IF ~~ THEN BEGIN 132 // from: 118.9 119.9 120.9 121.9 122.9
  SAY #38987 /* ~Твоя душа отмечена моей, дочь Шар. Придет время и темнейшая тьма окутает тебя, когда Трикс явится за тобой. Ты станешь служить Осквернителю.~ */
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #38988 /* ~Я этого не предугадал<PRO_HIMHER>, Викония, но, увы, проиграл<PRO_HIMHER> пари. Прости меня.~ */ DO ~SetGlobal("bd_thrix_mark_viconia","global",1)
~ EXTERN ~BDVOGHIJ~ 37
  IF ~  !IsValidForPartyDialogue("VOGHILN")
~ THEN REPLY #38988 /* ~Я этого не предугадал<PRO_HIMHER>, Викония, но, увы, проиграл<PRO_HIMHER> пари. Прости меня.~ */ DO ~SetGlobal("bd_thrix_mark_viconia","global",1)
~ EXTERN ~BDVICONJ~ 54
  IF ~~ THEN REPLY #38989 /* ~Она не станет никому служить, Трикс, тем более тому, кто скоро умрет.~ */ GOTO 10
END

IF ~~ THEN BEGIN 133 // from: 118.10 119.10 120.10 121.10 122.10
  SAY #38990 /* ~Теперь на твоей душе клеймо Трикса, скальд! Твоя история закончится на службе у Осквернителя.~ */
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN REPLY #38991 /* ~Прости, Вогильн. Я не думал<PRO_HIMHER>, что проиграю.~ */ DO ~SetGlobal("bd_thrix_mark_voghiln","global",1)
~ EXTERN ~BDRASAAJ~ 46
  IF ~  !IsValidForPartyDialogue("rasaad")
~ THEN REPLY #38991 /* ~Прости, Вогильн. Я не думал<PRO_HIMHER>, что проиграю.~ */ DO ~SetGlobal("bd_thrix_mark_voghiln","global",1)
~ EXTERN ~BDVOGHIJ~ 38
  IF ~~ THEN REPLY #38992 /* ~Ничего подобного. Это твоя история сейчас оборвется, демон.~ */ GOTO 10
END

IF ~~ THEN BEGIN 134 // from: 118.14 119.14 120.14 121.14 122.14
  SAY #41689 /* ~Твоя душа принадлежит Триксу, вичларан. Печать Осквернителя теперь не смыть. Ты принадлежишь ему.~ */
  IF ~~ THEN REPLY #41690 /* ~Прости меня, Динахейр. Мне... прости.~ */ DO ~SetGlobal("bd_thrix_mark_dynaheir","global",1)
~ EXTERN ~BDDYNAHJ~ 111
  IF ~~ THEN REPLY #41691 /* ~А твоя мне, изверг. Эта глупая игра окончена, как и твое жалкое существование.~ */ GOTO 10
END

IF ~~ THEN BEGIN 135 // from: 118.12 119.12 120.12 121.12 122.12
  SAY #41692 /* ~Возрадуйся, з-з-заика. Твоя душа принадлежит Триксу. Чувствуешь печать Осквернителя на ней? Трикс может...~ */
  IF ~~ THEN REPLY #41693 /* ~Попытка не удалась, Кхалид. Прости.~ */ DO ~SetGlobal("bd_thrix_mark_khalid","global",1)
~ EXTERN ~BDKHALIJ~ 43
  IF ~~ THEN REPLY #41694 /* ~Чувствуешь свою приближающуюся смерть, Трикс? Я — да.~ */ GOTO 10
END

IF ~~ THEN BEGIN 136 // from: 118.13 119.13 120.13 121.13 122.13
  SAY #41695 /* ~Ты себя плохо ведешь, друид. Трикс поможет тебе с этим.~ */
  IF ~~ THEN REPLY #41696 /* ~Извини, Джахейра. Мне показалось, я справлюсь... но нет.~ */ DO ~SetGlobal("bd_thrix_mark_jaheira","global",1)
~ EXTERN ~BDJAHEIJ~ 61
  IF ~~ THEN REPLY #41697 /* ~Ты скоро испробуешь на себе, как Я себя плохо веду, изверг.~ */ GOTO 10
END

IF ~~ THEN BEGIN 137 // from: 118.11 119.11 120.11 121.11 122.11
  SAY #41698 /* ~Твоя душа отмечена Триксом, следопыт... а из хомяка Осквернитель сделает закуску.~ */
  IF ~~ THEN REPLY #41699 /* ~Что же я наделал<PRO_HIMHER>? Минск, прости меня, друг мой. Мне так, так жаль.~ */ DO ~SetGlobal("bd_thrix_mark_minsc","global",1)
~ EXTERN ~BDMINSCJ~ 99
  IF ~~ THEN REPLY #41700 /* ~Ты зашел слишком далеко, изверг. Тебе не стоило вмешивать в это Бу.~ */ GOTO 10
  IF ~~ THEN REPLY #41701 /* ~Ты ничего не получишь, дьявол... ничего, кроме конца твоего жалкого существования!~ */ GOTO 10
END

IF ~~ THEN BEGIN 138 // from: 118.0 119.0 120.0 121.0 122.0
  SAY #40859 /* ~Твоя душа теперь принадлежит Триксу, дитя Баала. Отпечаток крови твоего отца переписан знаком Осквернителя.~ [BD40859] */
  IF ~~ THEN REPLY #40860 /* ~Попробуй забрать ее... если сможешь.~ */ DO ~SetGlobal("bd_thrix_mark_player","global",1)
~ GOTO 139
  IF ~~ THEN REPLY #40861 /* ~Я отдам ее тебе, как только закончу с этим.~ */ DO ~SetGlobal("bd_thrix_mark_player","global",1)
~ GOTO 139
  IF ~~ THEN REPLY #40862 /* ~Я не отдам свою душу тебе, дьявол.~ */ DO ~SetGlobal("bd_thrix_mark_player","global",1)
~ GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 138.0 138.1 138.2
  SAY #40863 /* ~Трикс не заберет тебя сейчас. Он будет смотреть, как твоя душа... маринуется в крови и хаосе, которые являются твоими правами по рождению. Но ты помечен<PRO_HIMHER>. Скоро, совсем скоро, Осквернитель заберет то, что принадлежит ему. Следи за своей тенью, дитя убийств. Однажды, ты заметишь, как в ней прячется Трикс.~ */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_plot","global",15)
~ GOTO 147
END

IF ~~ THEN BEGIN 140 // from:
  SAY #38993 /* ~Страх, ужас... Триксу нравятся эти чувства. Ступай, маленькое смертное существо, но не забывай, что твоя душа отмечена мною. Ты принадлежишь Осквернителю. Скоро, очень скоро, он возьмет то, что его по праву.~ */
  IF ~~ THEN REPLY #38994 /* ~Главное, что не сейчас. Наслаждайся нашей сделкой, демон. А теперь очисти путь и исчезни с моих глаз.~ */ GOTO 141
  IF ~~ THEN REPLY #38995 /* ~Не будет никакого «скоро», демон, потому что я прямо сейчас заберу твою жизнь!~ */ GOTO 10
END

IF ~~ THEN BEGIN 141 // from: 140.0
  SAY #38996 /* ~Повелитель Трикса должно быть уже закончил с Сияющей Леди. Проходи, если осмелишься.~ [BD39028] */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
Unlock("door01")
SetGlobal("bd_thrix_plot","global",20)
AddJournalEntry(59846,QUEST)
SetGlobal("BD_Thrix_Leaves","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 142 // from: 117.2
  SAY #39017 /* ~Ты верно ответил<PRO_HIMHER> на мою загадку. Наверное гордишься своим непревзойденным умом? Гордись, дитя Баала. А теперь выбирай свой приз.~ [BD39017] */
  IF ~~ THEN REPLY #39018 /* ~Я возьму этот меч.~ */ GOTO 145
  IF ~~ THEN REPLY #39019 /* ~Дай мне шлем.~ */ GOTO 146
  IF ~~ THEN REPLY #39020 /* ~Я хочу посох.~ */ GOTO 143
END

IF ~~ THEN BEGIN 143 // from: 142.2
  SAY #39021 /* ~Ты хочешь этот корявый кусок деревяшки? Нет, Трикс думает иначе. Меч то, что тебе нужно, меч или шлем.~ */
  IF ~~ THEN REPLY #39022 /* ~У нас был договор, Трикс. Дай мне посох.~ */ GOTO 144
  IF ~~ THEN REPLY #39023 /* ~Ты прав. Дай мне меч.~ */ GOTO 145
  IF ~~ THEN REPLY #39024 /* ~Возможно, ты прав. Тогда, я возьму шлем.~ */ GOTO 146
END

IF ~~ THEN BEGIN 144 // from: 143.0
  SAY #39025 /* ~Тогда забирай его.~ */
  IF ~~ THEN DO ~GiveItemCreate("bdstaf03",Player1,1,0,0)
~ GOTO 147
END

IF ~~ THEN BEGIN 145 // from: 142.0 143.1
  SAY #39026 /* ~Отличный выбор. Ты не пожалеешь.~ */
  IF ~~ THEN DO ~GiveItemCreate("bdsw1h02",Player1,1,0,0)
~ GOTO 147
END

IF ~~ THEN BEGIN 146 // from: 142.1 143.2
  SAY #39027 /* ~Мудрости тебе не занимать. Он хорошо послужит тебе в предстоящей борьбе.~ */
  IF ~~ THEN DO ~GiveItemCreate("bdhelm04",Player1,1,0,0)
~ GOTO 147
END

IF ~~ THEN BEGIN 147 // from: 13.1 139.0 144.0 145.0 146.0
  SAY #39028 /* ~Повелитель Трикса должно быть уже закончил с Сияющей Леди. Проходи, если осмелишься.~ [BD39028] */
  IF ~  !Global("bd_thrix_mark_player","global",1)
~ THEN DO ~SetGlobal("bd_thrix_plot","global",20)
SetGlobal("BD_Thrix_Leaves","LOCALS",1)
Unlock("door01")
AddJournalEntry(59845,QUEST_DONE)
AddJournalEntry(59846,QUEST)
~ EXIT
  IF ~  Global("bd_thrix_mark_player","global",1)
~ THEN DO ~SetGlobal("bd_thrix_plot","global",20)
SetGlobal("BD_Thrix_Leaves","LOCALS",1)
Unlock("door01")
AddJournalEntry(69987,QUEST_DONE)
AddJournalEntry(59846,QUEST)
~ EXIT
END
