// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDALORA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDALORA~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66366 /* ~Ты хочешь, чтобы я тебя покинул? В этом месте? Это не... это совсем не... приятно.~ */
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("alora")
~ THEN REPLY #66367 /* ~Отправляйся туда, куда мы пришли в начале. Я буду искать тебя там, если мне понадобятся твои способности.~ */ GOTO 2
  IF ~~ THEN REPLY #66368 /* ~Дома мёртвых редко доброжелательны. Оставайся здесь на некоторое время — если ты мне понадобишься, я найду тебя.~ */ GOTO 1
  IF ~~ THEN REPLY #66369 /* ~Нет, оставайся со мной. Если повезет, мы не задержимся здесь надолго.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #66370 /* ~О. Я не знаю, что мне чувствовать по этому поводу... но я доверяю тебе. Я буду ждать тебя здесь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #66371 /* ~Я могу это сделать - если ты уверен, что без меня все будет в порядке... Да? Хорошо. Я буду ждать тебя у входа.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #66372 /* ~Это мне нравится.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 4 // from:
  SAY #66373 /* ~Эй, <CHARNAME>. У тебя есть что-нибудь для меня? Мне скучно.~ */
  IF ~~ THEN REPLY #66374 /* ~Я уверен, что смогу что-нибудь найти, Алора. Пойдём со мной.~ */ GOTO 5
  IF ~~ THEN REPLY #66375 /* ~Есть вещи похуже скуки. Жди меня здесь.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #66376 /* ~Вау!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #66377 /* ~Если ты так говоришь. Будь осторожен.~ */
  IF ~~ THEN EXIT
END
