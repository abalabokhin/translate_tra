// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDM02.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDM02~

IF ~~ THEN BEGIN 0 // from:
  SAY #50197 /* ~Не сопротивляйся. Отдай свою жизнь нам, а тело - ему.~ [BD50197] */
  IF ~~ THEN REPLY #50198 /* ~Освободи этого мужчину!~ */ EXTERN ~BDDM01~ 1
  IF ~  NumInPartyAliveGT(2)
!IsValidForPartyDialogue("rasaad")
~ THEN REPLY #50199 /* ~Всем молчать. Я хочу посмотреть, чем всё это закончится.~ */ EXTERN ~BDDM01~ 2
  IF ~  NumInPartyAliveGT(2)
IsValidForPartyDialogue("rasaad")
~ THEN REPLY #50199 /* ~Всем молчать. Я хочу посмотреть, чем всё это закончится.~ */ EXTERN ~BDRASAAJ~ 128
  IF ~  !NumInPartyAliveGT(2)
!IsValidForPartyDialogue("rasaad")
~ THEN REPLY #50213 /* ~Замечательно. И на какой кровавый кошмар я наткнулся в этот раз...? ~ */ EXTERN ~BDDM01~ 2
  IF ~  !NumInPartyAliveGT(2)
IsValidForPartyDialogue("rasaad")
~ THEN REPLY #50213 /* ~Замечательно. И на какой кровавый кошмар я наткнулся в этот раз...? ~ */ EXTERN ~BDRASAAJ~ 128
  IF ~  !IsValidForPartyDialogue("viconia")
~ THEN REPLY #50200 /* ~Интригующе...~ */ EXTERN ~BDDM01~ 2
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN REPLY #50200 /* ~Интригующе...~ */ EXTERN ~BDVICONJ~ 132
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #50202 /* ~Братья! Херруин! Мы не одни!~ [BD50202] */
  IF ~~ THEN GOTO 3
  IF ~  NumInPartyGT(1)
~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #50203 /* ~Убить их!~ [BD50203] */
  IF ~~ THEN DO ~Enemy()
SetGlobal("BD_AREA_HOSTILE","BD5300",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #50204 /* ~Убейте <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~Enemy()
SetGlobal("BD_AREA_HOSTILE","BD5300",1)
~ EXIT
END
