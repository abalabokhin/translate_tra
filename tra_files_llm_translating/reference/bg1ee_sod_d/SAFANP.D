// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAFANP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAFANP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #15870 /* ~Неужели мне нельзя остаться с тобой хотя бы еще чуть-чуть? Время, которое мы провели вместе, было... довольно приятным. Что ж, может, еще встретимся.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 1 // from:
  SAY #15871 /* ~Хм, похоже, жители севера не только бессильны, но и безмозглы. Уходи, если хочешь, у меня есть свои собственные планы.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #15872 /* ~Что ж, приятно видеть тебя снова. Полагаю, ты хочешь возобновить наши деловые отношения?~ */
  IF ~~ THEN REPLY #15875 /* ~Извини, но мне не интересно поддерживать с тобой какие-либо отношения. Может, как-нибудь в другой раз?~ */ GOTO 4
  IF ~~ THEN REPLY #15876 /* ~В самом деле. Мне определенно пригодятся имеющиеся у тебя... таланты.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #15877 /* ~Не сомневаюсь в этом. Веди, я последую за тобой.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #15878 /* ~Понимаю. Что ж, не советую тебе продолжать испытывать мое терпение. У меня есть и свои дела, о которых я должна позаботиться.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END
