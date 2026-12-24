// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : XANP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~XANP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #15906 /* ~Хотя мое пребывание с тобой оказалось бесплодным, зато мы неплохо повеселились. Возможно, я даже не откажусь поучаствовать вместе с тобой еще в одном обреченном на неудачу приключении, если тебе когда-нибудь понадобятся мои выдающиеся таланты.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetDialogue("XanP")
LeaveParty()
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 1 // from:
  SAY #15907 /* ~Вся эта миссия с самого начала была обречена на провал. Считай, что мой долг выплачен, <PRO_GIRLBOY>, поскольку так оно и есть.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetDialogue("XanP")
LeaveParty()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #15908 /* ~Приветствую тебя, <GIRLBOY>-неудачн<MANWOMAN>. Не сомневаюсь, что один или двое из твоих товарищей расстались с жизнью, и теперь ты хочешь, чтобы я занял это еще не остывшее место.~ */
  IF ~~ THEN REPLY #15911 /* ~Ничего настолько ужасного не происходило, хотя мне действительно снова пригодились бы твои навыки.~ */ GOTO 3
  IF ~~ THEN REPLY #15912 /* ~Пока что, я предпочту постоянно видеть призраков на их местах, чем терпеть твое нескончаемое уныние.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15913 /* ~Тогда я постараюсь сделать для тебя всё, что смогу, хотя я уверен, что худшее неизбежно, и мы оба знаем об этом.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #15914 /* ~Твое решение понятно и не скажу, что неприемлемо. В твое отсутствие я постараюсь ничего не предпринимать. Ты ведь знаешь, мы обречены.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16678 /* ~Если тебя это интересует, <GIRLBOY>, я — Серый Плащ из Эверески. Мой долг наблюдать за политическими событиями государств людей, расположенных вдоль наших границ. Судя по тому, что мне известно, некая торговая организация, известная как Железный Трон, пытается посеять смуту на Побережье Меча. С какой целью, не могу сказать, я попал в плен раньше, чем мне удалось это выяснить.~ */
  IF ~~ THEN EXIT
END
