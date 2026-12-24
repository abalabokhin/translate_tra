// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFLOSS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFLOSS~

IF ~~ THEN BEGIN 0 // from: 3.5 5.4 16.3 19.3 20.2 21.2 22.2 26.0
  SAY #40516 /* ~Ах! Оно угрожает нам!~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #40518 /* ~Я не хочу стать филе, Гургл...~ */
  IF ~~ THEN DO ~AddJournalEntry(66740,QUEST_DONE)
AddexperienceParty(5000)
DisplayStringHead("bdgurgle",40519)
SetGlobal("bd_sdd700_gf","GLOBAL",6)
ApplySpellRES("bdpspace","bdgurgle")
ApplySpellRES("bdpspace","bdfloss")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #40529 /* ~Влиятельные личности? Какие? Что они собираются сделать?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #40531 /* ~Скажи нам, скажи, что там, сейчас же!~ */
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #40532 /* ~Если вы хотите узнать, то пойдите и посмотрите сами.~ */ GOTO 6
  IF ~  !CheckStatGT(Player1,16,CHR)
~ THEN REPLY #40532 /* ~Если вы хотите узнать, то пойдите и посмотрите сами.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #40533 /* ~Это... это слишком ужасно. Нет, я не могу не только говорить об этом, но и даже думать из-за страха обезуметь.~ */ GOTO 6
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #40533 /* ~Это... это слишком ужасно. Нет, я не могу не только говорить об этом, но и даже думать из-за страха обезуметь.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,12,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #40534 /* ~Ничто по сравнению с тем, что тут. Отойдите в сторону, чешуйчатые твари, я больше не собираюсь терпеть вашей вони.~ */ EXTERN ~BDGURGLE~ 2
  IF ~  OR(2)
!CheckStatGT(Player1,12,CHR)
!CheckStatGT(Player1,15,STR)
~ THEN REPLY #40534 /* ~Ничто по сравнению с тем, что тут. Отойдите в сторону, чешуйчатые твари, я больше не собираюсь терпеть вашей вони.~ */ GOTO 0
END

IF ~~ THEN BEGIN 4 // from: 3.1 5.1
  SAY #40535 /* ~Ты пытаешься нас обмануть. Тут <PRO_RACE> пытается нас обхитрить, Гургл!~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 1
END

IF ~~ THEN BEGIN 5 // from: 3.3
  SAY #40536 /* ~Скажи нам, что там!~ */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #40537 /* ~Это сложно описать. Если вы хотите знать, то просто пойдите и посмотрите.~ */ GOTO 6
  IF ~  !CheckStatGT(Player1,14,CHR)
~ THEN REPLY #40537 /* ~Это сложно описать. Если вы хотите знать, то просто пойдите и посмотрите.~ */ GOTO 4
  IF ~~ THEN REPLY #40538 /* ~Нет, мои рыбоподобные друзья, я не могу. Я не столкну вас с невыразимым ужасам, который скрывается за этой дверью. Ради вашего же блага, вы должны остаться здесь. Не ходите туда, если только вы не хотите потерять свой рассудок.~ */ GOTO 6
  IF ~  CheckStatGT(Player1,12,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #40539 /* ~Ужас снаружи ничто по сравнению с тем, что ждет вас, если вы останетесь здесь. Уйдите с моей дороги, рыбоподобные негодяи!~ */ EXTERN ~BDGURGLE~ 2
  IF ~  OR(2)
!CheckStatGT(Player1,12,CHR)
!CheckStatGT(Player1,15,STR)
~ THEN REPLY #40539 /* ~Ужас снаружи ничто по сравнению с тем, что ждет вас, если вы останетесь здесь. Уйдите с моей дороги, рыбоподобные негодяи!~ */ GOTO 0
END

IF ~~ THEN BEGIN 6 // from: 3.0 3.2 5.0 5.2
  SAY #40541 /* ~Я хочу посмотреть.~ */
  IF ~~ THEN DO ~AddJournalEntry(66740,QUEST_DONE)
SetGlobal("bd_sdd700_gf","GLOBAL",4)
ApplySpellRES("bdpspace","bdgurgle")
ApplySpellRES("bdpspace","bdfloss")
DisplayStringHead("bdgurgle",40542)
ActionOverride("bdgurgle",SaveObjectLocation("LOCALS","bd_default_loc","Eye1"))
ActionOverride("bdgurgle",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdgurgle",SetGlobal("bd_retreat_escape","locals",1))
ActionOverride("bdgurgle",DialogueInterrupt(FALSE))
SaveObjectLocation("LOCALS","bd_default_loc","Eye1")
SetGlobal("bd_retreat","locals",1)
SetGlobal("bd_retreat_escape","locals",1)
DialogueInterrupt(FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #40545 /* ~Тут <PRO_RACE> хочет убить нас, Гургл. Что нам делать?~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 1
END

IF ~~ THEN BEGIN 8 // from:
  SAY #40552 /* ~Что-что?~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #40554 /* ~Я знаю! Расскажи нам историю, <PRO_RACE>. Расскажи нам историю и мы пропустим тебя.~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 8
END

IF ~~ THEN BEGIN 10 // from:
  SAY #40558 /* ~Почему?~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 9
END

IF ~~ THEN BEGIN 11 // from: 12.2 13.2
  SAY #40563 /* ~Что-что?~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 10
END

IF ~~ THEN BEGIN 12 // from: 22.0
  SAY #40565 /* ~Девочка-сахуагин?~ */
  IF ~~ THEN REPLY #40566 /* ~Скорей всего. Были споры о ее происхождение. Некоторые говорили, что она дитя богов — аазимар. Некоторые считали, что она всего лишь человек. Возможно, в действительности, она была сахуагином. Мало что известно о ней, кроме ее легенды.~ */ GOTO 13
  IF ~~ THEN REPLY #40567 /* ~Нет, не сахуагин. Кто тут рассказывает историю?~ */ EXTERN ~BDGURGLE~ 11
  IF ~~ THEN REPLY #40568 /* ~У тебя был шанс пережить это, сахуагин, с моего позволения. Но сейчас ты его потерял.~ */ GOTO 11
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #40573 /* ~Ее легенду? Какую легенду?~ */
  IF ~~ THEN REPLY #40574 /* ~Она должна была стать великим паладином, но что-то пошло не так. Тьма окутала ее и свела с предначертанного пути.~ */ EXTERN ~BDGURGLE~ 13
  IF ~~ THEN REPLY #40575 /* ~Типичная героическая баллада. Понимаешь ли, она была избранной, ее ожидали великие свершения, но всё это забылось, когда она пошла по неверному пути.~ */ EXTERN ~BDGURGLE~ 12
  IF ~~ THEN REPLY #40576 /* ~Легенда, которая закончится, когда я встану над ее мертвым телом. Над твоим тоже в мгновение ока.~ */ GOTO 11
END

IF ~~ THEN BEGIN 14 // from:
  SAY #40585 /* ~Что было дальше?~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 14
END

IF ~~ THEN BEGIN 15 // from:
  SAY #40590 /* ~Зачем ей это делать?~ */
  IF ~~ THEN REPLY #40591 /* ~Кто-то, несомненно, знает, но не я. Пока что. Но они сообщат, потому что именно меня и пытались убить. Я найду Каэлар Аргент, и в этот день она ответит за все свои преступления.~ */ GOTO 16
  IF ~~ THEN REPLY #40592 /* ~Некоторым хочется разворошить осиное гнездо, чтобы просто узнать, ужалят ли их. И в итоге их жалят.~ */ GOTO 16
  IF ~~ THEN REPLY #40593 /* ~Потому что она дура. Когда я доберусь до нее, то станет мертвой дурой.~ */ EXTERN ~BDGURGLE~ 15
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1
  SAY #40595 /* ~История не закончилась?~ */
  IF ~~ THEN REPLY #40596 /* ~Еще нет.~ */ EXTERN ~BDGURGLE~ 16
  IF ~~ THEN REPLY #40597 /* ~Нет. Судя по всему, история немного затянулась. Но я верю, что вскоре интрига вновь появится.~ */ EXTERN ~BDGURGLE~ 16
  IF ~  CheckStatGT(Player1,12,CHR)
CheckStatGT(Player1,12,STR)
~ THEN REPLY #40598 /* ~Скоро закончится. Но если вы не отойдете в сторону, то не доживете, чтобы услышать конец.~ */ EXTERN ~BDGURGLE~ 2
  IF ~  OR(2)
CheckStatLT(Player1,13,CHR)
CheckStatLT(Player1,13,STR)
~ THEN REPLY #40598 /* ~Скоро закончится. Но если вы не отойдете в сторону, то не доживете, чтобы услышать конец.~ */ GOTO 0
END

IF ~~ THEN BEGIN 17 // from:
  SAY #40600 /* ~Но <PRO_HESHE> рассказал<PRO_HIMHER> нам историю, а мы сказали, что пропустим <PRO_HISHER>, если <PRO_HESHE> сделает это.~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 17
END

IF ~~ THEN BEGIN 18 // from:
  SAY #40602 /* ~Всё-таки это история.~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 18
END

IF ~~ THEN BEGIN 19 // from:
  SAY #40606 /* ~Дети-сахуагины.~ */
  IF ~~ THEN REPLY #40607 /* ~Да, да, именно они. Ты уже слышал эту историю? Тогда я не буду ее рассказывать.~ */ GOTO 21
  IF ~~ THEN REPLY #40608 /* ~Нет, не сахуагины. Кто тут рассказывает историю?~ */ EXTERN ~BDGURGLE~ 19
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #40609 /* ~С меня хватит. Готовьтесь оба умереть.~ */ EXTERN ~BDGURGLE~ 2
  IF ~  !CheckStatGT(Player1,15,STR)
~ THEN REPLY #40609 /* ~С меня хватит. Готовьтесь оба умереть.~ */ GOTO 0
END

IF ~~ THEN BEGIN 20 // from:
  SAY #40613 /* ~Мы хотим услышать ее, мы хотим услышать ее. Расскажи.~ */
  IF ~~ THEN REPLY #40615 /* ~Их отец был очень плохим человеком... даже не человеком, а богом.~ */ EXTERN ~BDGURGLE~ 20
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #40616 /* ~Я лучше расскажу историю о мертвом сахуагине.~ */ EXTERN ~BDGURGLE~ 2
  IF ~  OR(2)
!CheckStatGT(Player1,14,CHR)
!CheckStatGT(Player1,14,STR)
~ THEN REPLY #40616 /* ~Я лучше расскажу историю о мертвом сахуагине.~ */ GOTO 0
END

IF ~~ THEN BEGIN 21 // from: 19.0
  SAY #40617 /* ~Нет, нет, нет, нет, нет, мы не слышали ее. Расскажи историю, расскажи нам о двух братьях сахуагинах.~ */
  IF ~~ THEN REPLY #40619 /* ~Их отец был очень плохим человеком... даже не человеком, а богом.~ */ EXTERN ~BDGURGLE~ 20
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #40620 /* ~Я лучше расскажу историю о мертвом сахуагине.~ */ EXTERN ~BDGURGLE~ 2
  IF ~  OR(2)
!CheckStatGT(Player1,14,CHR)
!CheckStatGT(Player1,14,STR)
~ THEN REPLY #40620 /* ~Я лучше расскажу историю о мертвом сахуагине.~ */ GOTO 0
END

IF ~~ THEN BEGIN 22 // from:
  SAY #40626 /* ~Ты обещал<PRO_HIMHER> нам историю!~ */
  IF ~~ THEN REPLY #40627 /* ~Возможно, вам захочется услышать историю о Каэлар Аргент... яркой и способной девочке, которой была предначертана великая судьба.~ */ GOTO 12
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #40628 /* ~Я передумал<PRO_HIMHER>. Прочь с моей дороги, или от ваших мозгов останутся только кровавые пятна на стенах этой пещеры.~ */ EXTERN ~BDGURGLE~ 2
  IF ~  OR(2)
!CheckStatGT(Player1,14,CHR)
!CheckStatGT(Player1,14,STR)
~ THEN REPLY #40628 /* ~Я передумал<PRO_HIMHER>. Прочь с моей дороги, или от ваших мозгов останутся только кровавые пятна на стенах этой пещеры.~ */ GOTO 0
END

IF ~~ THEN BEGIN 23 // from:
  SAY #40633 /* ~Уф! Он... он преуспел?~ */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #40634 /* ~Почти. Его смелая сводная сестра не позволила ему достичь своих зловещих целей.~ */ EXTERN ~BDGURGLE~ 22
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #40635 /* ~Ему почти удалось, но его остановил его смелый сводный брат.~ */ EXTERN ~BDGURGLE~ 22
  IF ~~ THEN REPLY #40636 /* ~Нет. Потому что я остановил<PRO_HIMHER> его.~ */ GOTO 25
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #40637 /* ~Чтобы остановить великое зло, порою требуется еще большее зло. Так было и в этом случае. Злодеяниям Саревока смогла помешать только его дьявольская сестра, <CHARNAME>.~ */ GOTO 24
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #40638 /* ~Чтобы остановить великое зло, порою требуется еще большее зло. Так было и в этом случае. Злодеяниям Саревока смог помешать только его дьявольский брат, <CHARNAME>.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.3 23.4
  SAY #40639 /* ~<CHARNAME>? Звучит не так уж и плохо.~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 22
END

IF ~~ THEN BEGIN 25 // from: 23.2
  SAY #40641 /* ~Постой... ты часть этой истории?~ */
  IF ~~ THEN EXTERN ~BDGURGLE~ 22
END

IF ~~ THEN BEGIN 26 // from:
  SAY #40652 /* ~Э-э... Что?~ */
  IF ~~ THEN GOTO 0
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN EXTERN ~BDGURGLE~ 2
END

IF ~~ THEN BEGIN 27 // from:
  SAY #40664 /* ~Это честно, Гургл. Верно, <PRO_RACE>. Ты рассказал<PRO_HIMHER> хорошую историю, ты заслуживаешь это.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd700_gf","GLOBAL",3)
AddJournalEntry(61949,QUEST_DONE)
GiveItemCreate("BDWAND01",Player1,5,0,0)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 28 // from:
  SAY #40665 /* ~Ты еще тут? Расскажи нам еще историю. Ну же, расскажи.~ */
  IF ~~ THEN REPLY #40666 /* ~Одной истории более чем достаточно. Оставьте меня в покое.~ */ GOTO 29
  IF ~~ THEN REPLY #40667 /* ~Боюсь, что у меня закончились истории.~ */ GOTO 29
  IF ~~ THEN REPLY #40668 /* ~Не выдвигай условия, амфибия. Тебе не понравится то, что получишь взамен.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0 28.1 28.2
  SAY #40669 /* ~Ах, ты совсем не понимаешь шуток, не так ли?~ */
  IF ~~ THEN EXIT
END
