// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CORANJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CORANJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  !Global("wyvernp","GLOBAL",1)
!Global("wyvernp","GLOBAL",1)
Dead("CORWYVRN")
InParty("Coran")
Global("CoranReward","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #16789 /* ~Теперь мы должны забрать голову этой твари и отнести ее в Храм Утренней Песни в Берегосте. Там мы сможем получить нашу награду.~ */
  IF ~~ THEN DO ~SetGlobal("CoranReward","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #16790 /* ~У меня есть дочь?! Это... это, э-э... прекрасно.~ */
  IF ~~ THEN EXTERN ~BRIELB~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #16791 /* ~Ее зовут Намара... Проклятие, что за проклятие? Погоди и дай мне...~ */
  IF ~~ THEN EXTERN ~BRIELB~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #16792 /* ~Хорошо, я сделаю это ради своей... хм... дочери. Ну что, <PRO_GIRLBOY>, ты со мной? Потому что, если нет, мне придется заняться этим в одиночку.~ */
  IF ~~ THEN REPLY #16793 /* ~У меня нет времени на дурацкие семейные проблемы, так что разбирайтесь сами.~ */ DO ~LeaveParty()
EscapeArea()
~ EXTERN ~BRIELB~ 11
  IF ~~ THEN REPLY #16794 /* ~Конечно, я помогу тебе.~ */ EXTERN ~BRIELB~ 7
END

IF ~~ THEN BEGIN 4 // from:
  SAY #16795 /* ~Мне жаль, Бриель, но у меня нет ни времени, ни желания заниматься твоим... в смысле, нашим ребенком.~ */
  IF ~~ THEN EXTERN ~BRIELB~ 14
END

IF WEIGHT #1 ~  !Dead("CORWYVRN")
GlobalTimerExpired("Coran","GLOBAL")
Global("CoranWyvern","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #17222 /* ~Как бы ни были приятны наши веселые шутливые беседы, но мне пора идти. Надо убить виверну, и я больше не могу терять время.~ */
  IF ~~ THEN DO ~SetGlobal("CoranWyvern","GLOBAL",2)
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #2 ~  !Dead("CORWYVRN")
GlobalTimerExpired("Coran","GLOBAL")
Global("CoranWyvern","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #17223 /* ~Я мог бы коротать дни напролет в компании друзей, но нужно и делами заняться. Нам надо поскорее отправиться на охоту за виверной, иначе мы упустим свой шанс.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Coran","GLOBAL",EIGHT_DAYS)
SetGlobal("CoranWyvern","GLOBAL",1)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 8 even though they appear after this state */
~  False()
~ THEN BEGIN 7 // from:
  SAY #11839 /* ~Ну что ж, даже самое лучшее рано или поздно заканчивается. Твое общество было мне приятно, пока я имел возможность им наслаждаться. Может, еще встретимся.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("CoranP")
~ EXIT
END

IF WEIGHT #3 ~  HappinessLT(Myself,-290)
~ THEN BEGIN 8 // from:
  SAY #11840 /* ~Непросто оставаться незаметным рядом с тобой. Я должен был сразу понять, что к тебе не следует присоединяться.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #28172 /* ~Ты ведь не ко мне обращаешься?~ [NEE2E] */
  IF ~~ THEN EXTERN ~NEMEKLIN~ 4
END

IF ~~ THEN BEGIN 10 // from:
  SAY #30383 /* ~Никто не станет прислушиваться к словам полуорка.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 94
END

IF ~~ THEN BEGIN 11 // from:
  SAY #30530 /* ~Но я вообще не говорил...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 145
END

IF ~~ THEN BEGIN 12 // from:
  SAY #30383 /* ~Никто не станет прислушиваться к словам полуорка.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 185
END

IF ~~ THEN BEGIN 13 // from:
  SAY #30530 /* ~Но я вообще не говорил...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 236
END
