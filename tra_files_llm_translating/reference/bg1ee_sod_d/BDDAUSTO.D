// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDAUSTO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDAUSTO~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #58405 /* ~А, привет, привет. Как поживаешь в этот прекрасный день - ночь - что бы там ни было?~ */
  IF ~~ THEN EXTERN ~BDFFXXII~ 0
END

IF ~~ THEN BEGIN 1 // from: 2.2 3.3
  SAY #58406 /* ~Сэр Даустон из Ордена Астры - последний из Ордена Астры - живу, чтобы служить. Прощайте.~ */
  IF ~~ THEN EXIT
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",0)
OR(2)
Alignment(Player1,MASK_LCNEUTRAL)
Alignment(Player1,MASK_EVIL)
~ THEN DO ~SetGlobal("BD_GONE_THROUGH_HERE","BD0030",1)
AddexperienceParty(100)
AddJournalEntry(61637,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58413 /* ~Вы оказываете мне пло... ИК! ...плохую услугу. Я не получаю удовольствия от рассказа моей истории - но надеюсь, что она... ИК! послужит уроком тем, кто испытывает соблазн свернуть на порочную тропу питья, разврата и... ИК! и разврата.~ */
  IF ~~ THEN REPLY #58414 /* ~Расскажите мне свою историю, лорд Даустон.~ */ GOTO 3
  IF ~~ THEN REPLY #58415 /* ~Есть мало вещей, которые мне нравятся больше, чем истории о разврате и разврате. Хочу послушать.~ */ EXTERN ~BDFFXXII~ 2
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",0)
~ THEN REPLY #58416 /* ~У меня нет времени слушать рассказ о горе падшего рыцаря. Прочь.~ */ GOTO 1
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",1)
~ THEN REPLY #58416 /* ~У меня нет времени слушать рассказ о горе падшего рыцаря. Прочь.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #58418 /* ~Прислушайтесь к моим словам! Обратите внимание, что вы можете остаться сильным там, где я был слабым, остаться верным там, где я колебался, остаться, остаться... Я упоминал о силе? Хм! Ну ладно. Как паладин, в Ордене Астры, я... ИК!... служил великому человеку. Его звали Аун Аргент. Более достойного слуги Латандера никогда не было!~ */
  IF ~~ THEN REPLY #58419 /* ~Тогда это достойный образец. Но если вы служили ему, как вы дошли до этого?~ */ GOTO 5
  IF ~  OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #58420 /* ~Аун ордена Астры? Я слышал об этом человеке - он легенда в некоторых кругах. Он был благородным воином, могучим и правдивым по всем рассказам, которые я слышал. Но вы говорите, он Аргент? Он каким-то образом связан с Каэлар Аргент?~ */ GOTO 4
  IF ~  OR(2)
!Class(Player1,PALADIN_ALL)
Kit(Player1,Blackguard)
!Class(Player1,CLERIC_ALL)
~ THEN REPLY #58421 /* ~Аун Аргент, говорите? Имеет ли он какое-то отношение к Каэлар Аргент?~ */ GOTO 4
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",0)
~ THEN REPLY #58422 /* ~Меня не интересуют рассказы о куклах Латандера. Довольно.~ */ GOTO 1
  IF ~  Global("BD_GONE_THROUGH_HERE","BD0030",1)
~ THEN REPLY #58422 /* ~Меня не интересуют рассказы о куклах Латандера. Довольно.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.2 5.0
  SAY #58423 /* ~Я могу рассказать вам историю Каэлар, <PRO_SIRMAAM>. Она была милым ребенком, но её дядя, благородный Аун, слишком много ей позволял. Это стоило ему всего. Это стоило мне всего. Я...~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("BD_PASSOUT_DAUSTON","BD0030",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #58431 /* ~Аун Аргент был великим человеком. Но и великие люди падают, а никто не падает больнее тех, кто падает сверху. Когда мой хозяин пал, я тоже. Как это случилось, спросите вы? Это была вина его проклятой племянницы. Каэлар Аргент...~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 2.3 3.4
  SAY #64879 /* ~Как пожелаете, <PRO_SIRMAAM>. Сэр Даустон из Ордена Астры - бывшего Ордена Астры, живу... живу... чтобы с-с-служить...~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
ActionOverride("bdffxxii",DialogueInterrupt(FALSE))
SetGlobal("BD_COME_BDFFXXII","BD0030",1)
ReallyForceSpellRES("bdgassa1",Myself)
ActionOverride("bdffxxii",MoveToObjectOffset("bddausto",[3.3]))
Wait(1)
ActionOverride("bdffxxii",DialogueInterrupt(TRUE))
ActionOverride("bdffxxii",StartDialogNoSet([PC]))
~ EXIT
END
