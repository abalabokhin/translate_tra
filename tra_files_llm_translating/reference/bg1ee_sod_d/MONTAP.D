// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONTAP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONTAP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
!InParty("Xzar")
~ THEN BEGIN 0 // from:
  SAY #16063 /* ~Как хочешь. Когда-нибудь я воткну в тебя кинжал, но пока что, от тебя было достаточно пользы.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
InParty("Xzar")
~ THEN BEGIN 1 // from:
  SAY #16064 /* ~Как хочешь. Когда-нибудь я воткну в тебя кинжал, но пока что, от тебя было достаточно пользы. Пойдем, волшебник, ведь мы с тобой неразлучны до самой твоей смерти.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Xzar",ChangeAIScript("",DEFAULT))
ActionOverride("Xzar",LeaveParty())
ActionOverride("Xzar",SetDialogue("XZARP"))
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
!InParty("Xzar")
~ THEN BEGIN 2 // from:
  SAY #16065 /* ~Скатертью дорога, ничтожество! Отныне, советую спать с одним открытым глазом.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
InParty("Xzar")
~ THEN BEGIN 3 // from:
  SAY #16066 /* ~Скатертью дорога, ничтожество! Отныне, советую спать с одним открытым глазом. Пойдем, волшебник! Я не собираюсь оставлять тебя здесь и тем самым пропустить момент твоей неминуемой смерти!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Xzar",ChangeAIScript("",DEFAULT))
ActionOverride("Xzar",LeaveParty())
ActionOverride("Xzar",SetDialogue("XZARP"))
ActionOverride("Xzar",EscapeArea())
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF ~  Global("KickedOut","LOCALS",1)
Dead("XZAR")
~ THEN BEGIN 4 // from:
  SAY #16067 /* ~Я знал, что в итоге ты вернешься. Тебе снова потребовались мои услуги?~ */
  IF ~~ THEN REPLY #16072 /* ~Да, это так.~ */ GOTO 6
  IF ~~ THEN REPLY #16074 /* ~Сейчас я не нуждаюсь в тебе.~ */ GOTO 7
END

IF ~  Global("KickedOut","LOCALS",1)
!Dead("XZAR")
~ THEN BEGIN 5 // from:
  SAY #16068 /* ~Я знал, что в итоге ты вернешься. Тебе снова потребовались наши услуги?~ */
  IF ~~ THEN REPLY #16073 /* ~Да, это так.~ */ GOTO 8
  IF ~~ THEN REPLY #16075 /* ~Сейчас я не нуждаюсь в вас.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #16069 /* ~И вправду, мудрый выбор. По крайней мере, это избавит меня от необходимости убивать тебя в ближайшие несколько дней.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1 5.1
  SAY #16070 /* ~Хорошо, но знай, если мой клинок не работает на тебя, то, скорее всего, однажды он тебя проткнет.~ */
  IF ~~ THEN DO ~ActionOverride("Xzar",ChangeAIScript("",DEFAULT))
ActionOverride("Xzar",LeaveParty())
ActionOverride("Xzar",SetDialogue("XzarP"))
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #16071 /* ~И вправду, мудрый выбор. По крайней мере, это избавит меня от необходимости убивать тебя в ближайшие несколько дней. Шевелись, волшебник! Я не позволю, чтобы твоя медлительность задержала нас.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
ActionOverride("Xzar",JoinParty())
JoinParty()
~ EXIT
END
