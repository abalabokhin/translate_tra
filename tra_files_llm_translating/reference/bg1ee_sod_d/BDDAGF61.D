// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDAGF61.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDAGF61~

IF ~  Global("bd_sdd1248_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #66150 /* ~Я думаю, этот кубок из чистого золота.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd1248_plot","global",1)
~ EXTERN ~BDWTR62~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66168 /* ~Ты слишком занят важными делами, чтобы беспокоиться о том, что делают такие, как мы, герой.~ */
  IF ~~ THEN EXTERN ~BDFIST64~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66172 /* ~Эй, это мы нашли всё это барахло! Ты не заслужил доли.~ */
  IF ~  OR(2)
Class(Player1,FIGHTER_ALL)
Kit(Player1,Blackguard)
~ THEN REPLY #66173 /* ~Или ты отдашь мне часть сокровища, или я убью тебя и заберу всё. Как поступим?~ */ EXTERN ~BDFIST64~ 5
  IF ~  Class(Player1,THIEF_ALL)
~ THEN REPLY #66174 /* ~Называй это профессиональной вежливостью. Либо ты меня берёшь в долю, либо я тебя сдаю. Понял?~ */ EXTERN ~BDFIST64~ 5
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #66175 /* ~Возможно, нет. Но вы всё равно дадите мне долю, если хотите сохранить свои действия в тайне.~ */ EXTERN ~BDFIST64~ 5
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #66175 /* ~Возможно, нет. Но вы всё равно дадите мне долю, если хотите сохранить свои действия в тайне.~ */ EXTERN ~BDFIST64~ 6
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #66176 /* ~Я сказал, что сделаю. Если не верите, примите какое-нибудь решение и увидите, к чему это приведёт.~ */ EXTERN ~BDFIST64~ 5
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #66176 /* ~Я сказал, что сделаю. Если не верите, примите какое-нибудь решение и увидите, к чему это приведёт.~ */ EXTERN ~BDFIST64~ 6
  IF ~~ THEN REPLY #66177 /* ~У меня нет желания спорить с тобой об этом. Я ухожу.~ */ EXTERN ~BDFIST64~ 7
END

IF ~  GlobalGT("bd_sdd1248_plot","global",1)
~ THEN BEGIN 3 // from:
  SAY #66184 /* ~У тебя есть более важные дела, чем болтать со мной, я уверен.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd1248_plot","global",1)
~ THEN BEGIN 4 // from:
  SAY #66187 /* ~Что ты слоняешься вокруг?~ */
  IF ~~ THEN EXTERN ~BDWTR62~ 3
END
