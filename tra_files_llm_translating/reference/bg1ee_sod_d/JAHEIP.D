// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : JAHEIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~JAHEIP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
!InParty("Khalid")
~ THEN BEGIN 0 // from:
  SAY #16097 /* ~Очень сомневаюсь в правильности твоего решения, но выбор за тобой. В тебе есть задатки лидерства, и я буду рада помочь тебе в будущем.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
InParty("Khalid")
~ THEN BEGIN 1 // from:
  SAY #16098 /* ~Очень сомневаюсь в правильности твоего решения, но выбор за тобой. В тебе есть задатки лидерства, и я буду рада помочь тебе в будущем. Пойдем, Кхалид, нам пора уходить.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Khalid",ChangeAIScript("",DEFAULT))
ActionOverride("Khalid",LeaveParty())
ActionOverride("Khalid",SetDialogue("KHALIP"))
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
!InParty("Khalid")
~ THEN BEGIN 2 // from:
  SAY #16099 /* ~Может, это и к лучшему. Пожалуй, я отправлюсь куда-нибудь еще, поскольку тебе, как мне кажется, уже не помочь. У тебя ум Гориона, но тебе не хватает его мудрости.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
InParty("Khalid")
~ THEN BEGIN 3 // from:
  SAY #16100 /* ~Может, это и к лучшему. Пожалуй, я отправлюсь куда-нибудь еще, поскольку тебе, как мне кажется, уже не помочь. У тебя ум Гориона, но тебе не хватает его мудрости. Пойдем, Кхалид, для нас найдется место получше.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Khalid",ChangeAIScript("",DEFAULT))
ActionOverride("Khalid",LeaveParty())
ActionOverride("Khalid",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
Dead("Khalid")
~ THEN BEGIN 4 // from:
  SAY #16101 /* ~Ты снова здесь. Возможно, тебе удалось обрести часть той мудрости, которой пытался наделить тебя Горион? Должны ли мы объединить усилия ради всеобщего блага?~ */
  IF ~~ THEN REPLY #16106 /* ~Я здесь собственному выбору, а не по воле своего приемного отца. Если присоединишься ко мне, ты будешь идти со МНОЙ, а не с Горионом.~ */ GOTO 7
  IF ~~ THEN REPLY #16108 /* ~Независимо от того, чему учил меня Горион, думаю, сейчас не лучшее время нам объединяться.~ */ GOTO 6
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
!Dead("Khalid")
~ THEN BEGIN 5 // from:
  SAY #16102 /* ~Ты снова здесь. Возможно, тебе удалось обрести часть той мудрости, которой пытался наделить тебя Горион? Должны ли мы объединить усилия ради всеобщего блага?~ */
  IF ~~ THEN REPLY #16107 /* ~Я здесь собственному выбору, а не по воле своего приемного отца. Если присоединишься ко мне, ты будешь идти со МНОЙ, а не с Горионом.~ */ GOTO 8
  IF ~~ THEN REPLY #16109 /* ~Независимо от того, чему учил меня Горион, думаю, сейчас не лучшее время нам объединяться.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.1
  SAY #16103 /* ~Тогда я стану ждать того дня, когда к тебе вернется разум, поскольку пренебрегать верными и полезными союзниками по меньшей мере глупо.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Khalid",ChangeAIScript("",DEFAULT))
ActionOverride("Khalid",LeaveParty())
ActionOverride("Khalid",SetDialogue("KhaliP"))
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #16104 /* ~Как и должно быть. Горион сделал всё, чтобы обучить тебя и, похоже, сумел-таки передать тебе часть своего опыта.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #16105 /* ~Как и должно быть. Горион сделал всё, чтобы обучить тебя и, похоже, сумел-таки передать тебе часть своего опыта.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
ActionOverride("Khalid",JoinParty())
JoinParty()
~ EXIT
END
