// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPXITHIS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPXITHIS~

IF ~  GlobalLT("OPENING","LOCALS",1)
OR(2)
Global("TIER","GLOBAL",0)
Global("TIER","GLOBAL",1)
~ THEN BEGIN 0 // from: 12.3
  SAY #29390 /* ~...~ [BPI101] */
  IF ~~ THEN REPLY #29905 /* ~Мне нужны кольца, жезлы и амулеты. Что у тебя есть на продажу?~ [BP_29965] */ DO ~SetGlobal("OPENING","LOCALS",1)
StartStore("BPXITH01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29906 /* ~Ты — иллитид, верно?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 1
  IF ~~ THEN REPLY #29907 /* ~Истязатель разума! Эй, все, это же истязатель разума! Прячьте головы!~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #29390 /* ~...~ [BPI101] */
  IF ~~ THEN REPLY #29908 /* ~Вижу, ты не очень разговорчив.~ */ GOTO 2
  IF ~~ THEN REPLY #29909 /* ~А разве ты не в состоянии формулировать свои мысли прямо в моей голове, или что-то в этом роде?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #29390 /* ~...~ [BPI101] */
  IF ~~ THEN REPLY #29905 /* ~Мне нужны кольца, жезлы и амулеты. Что у тебя есть на продажу?~ [BP_29965] */ DO ~StartStore("BPXITH01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29910 /* ~Эти монологи очень скучны. Пойду я, поищу кого-нибудь, кто может разговаривать.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",2)
Global("TIER","GLOBAL",2)
~ THEN BEGIN 3 // from: 12.4
  SAY #29911 /* ~...~ [BPI201] */
  IF ~~ THEN REPLY #29905 /* ~Мне нужны кольца, жезлы и амулеты. Что у тебя есть на продажу?~ [BP_29965] */ DO ~SetGlobal("OPENING","LOCALS",2)
StartStore("BPXITH02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29912 /* ~Я вижу, с какой злостью ты таращишься на Баэлота. Похоже, ты хочешь что-то рассказать.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ GOTO 4
  IF ~~ THEN REPLY #29913 /* ~Всё еще игнорируешь меня, да?~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ GOTO 5
  IF ~~ THEN REPLY #7069 /* ~Прощай.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #29911 /* ~...~ [BPI201] */
  IF ~~ THEN REPLY #29914 /* ~Не понимаю, то ли ты не можешь говорить, то ли не хочешь.~ */ GOTO 5
  IF ~~ THEN REPLY #29915 /* ~Разве у тебя нет рта, клюва или чего-то там еще под этими щупальцами?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.2 4.0 4.1
  SAY #29911 /* ~...~ [BPI201] */
  IF ~~ THEN REPLY #29905 /* ~Мне нужны кольца, жезлы и амулеты. Что у тебя есть на продажу?~ [BP_29965] */ DO ~StartStore("BPXITH02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29916 /* ~*вздыхает* Только не говори, что я не пытаюсь проявить дружелюбие.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",3)
Global("TIER","GLOBAL",3)
GlobalLT("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 6 // from: 12.5
  SAY #29917 /* ~Хс-с-с-с-с!..~ [BPI301] */
  IF ~~ THEN REPLY #29918 /* ~Просто продай мне кольца и что-нибудь еще.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
StartStore("BPXITH03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29919 /* ~Не шипи на меня. Не моя вина, что тебя поработили.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ GOTO 7
  IF ~~ THEN REPLY #29920 /* ~Значит, МОЖЕШЬ... ну, если не говорить, то, по крайней мере, издавать звуки.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1 6.2
  SAY #29921 /* ~...~ [BPI302] */
  IF ~~ THEN REPLY #29922 /* ~Так-то лучше. Пялься на Баэлота. Он с тобой это сделал.~ */ EXIT
  IF ~~ THEN REPLY #29923 /* ~Знаю, мне он тоже не нравится.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",4)
Global("TIER","GLOBAL",3)
Global("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 8 // from: 12.6
  SAY #29924 /* ~...<RACE>...~ [BPI401] */
  IF ~~ THEN REPLY #29925 /* ~Так ты МОЖЕШЬ говорить!~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 9
  IF ~~ THEN REPLY #29926 /* ~Иллитид...~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 9
  IF ~~ THEN REPLY #29927 /* ~Не хочу это даже слышать. Просто покажи мне свои кольца и всё остальное.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
StartStore("BPXITH03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1
  SAY #29928 /* ~Тебе... предстоит сразить... Баэлота.~ [BPI402] */
  IF ~~ THEN REPLY #29929 /* ~Так я и сделаю, и тогда мы все будем свободны.~ */ EXIT
  IF ~~ THEN REPLY #29930 /* ~Хочешь помочь мне в этом?~ */ GOTO 10
  IF ~~ THEN REPLY #29931 /* ~Возможно, ты помог бы, предложив мне скидку. Покажи свои кольца и всё остальное.~ */ DO ~StartStore("BPXITH03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #29932 /* ~Не... могу. Мой разум поврежден... разрознен.~ [BPI403] */
  IF ~~ THEN REPLY #29933 /* ~Скоро правосудие свершится, клянусь.~ */ EXIT
  IF ~~ THEN REPLY #29934 /* ~Я буду чувствовать себя гораздо лучше, если перестану видеть твой голодный взгляд, уставившийся на мой череп.~ */ EXIT
  IF ~~ THEN REPLY #29935 /* ~Просто покажи мне свои кольца и всё остальное.~ */ DO ~StartStore("BPXITH03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  Global("BAELOTH_DEFEATED","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #29936 /* ~Прими мою... признательность, представите<SONDAUGHTER> гуманоидной расы. Я не стану лакомиться... твоими мозгами... сегодня.~ [BPTZ105A] */
  IF ~~ THEN DO ~SmallWait(15)
CreateVisualEffectObject("spdimndr","BPXITHIS")
PlaySound("EFF_M13")
SmallWait(45)
Deactivate("BPXITHIS")
~ EXTERN ~BPDEVLIN~ 18
END

IF ~  True()
~ THEN BEGIN 12 // from:
  SAY #32145 /* ~(Истязатель разума бросает на тебя пристальный взгляд, но не говорит ни слова.)~ */
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #29935 /* ~Просто покажи мне свои кольца и всё остальное.~ */ DO ~StartStore("BPXITH01",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #29935 /* ~Просто покажи мне свои кольца и всё остальное.~ */ DO ~StartStore("BPXITH02",LastTalkedToBy(Myself))
~ EXIT
  IF ~  GlobalGT("OPENING","LOCALS",2)
~ THEN REPLY #29935 /* ~Просто покажи мне свои кольца и всё остальное.~ */ DO ~StartStore("BPXITH03",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 0
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 3
  IF ~  Global("OPENING","LOCALS",3)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 6
  IF ~  Global("OPENING","LOCALS",4)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 8
  IF ~~ THEN REPLY #29781 /* ~Мне ничего не надо. Я лучше пойду.~ */ EXIT
END
