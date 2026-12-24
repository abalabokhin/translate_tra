// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : VICONP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~VICONP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #15863 /* ~Я не встречала никого доброжелательнее тебя в этом странном и светлом мире. Но, возможно, ты поступаешь верно. Дроу не должны знаться с другими расами... Береги себя, ладно?~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 1 // from:
  SAY #15864 /* ~Долгожданное освобождение. Твоя немощная жизнь на поверхности вызывает отвращение. Возможно, мне лучше вновь укрыться под землей. По крайней мере, своих сородичей я понимала.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #15865 /* ~Шар пересекла наши пути снова. Я буду рада твоему обществу, поскольку в этих землях я больше ни в ком не обрела поддержки.~ */
  IF ~~ THEN REPLY #15866 /* ~Ты оказываешь слишком разрушительное влияние на всех, кто тебя окружает, а я не хочу привлекать к себе излишнее внимание. Нет, я не приму тебя обратно.~ */ GOTO 4
  IF ~~ THEN REPLY #15867 /* ~Многие составили бы о тебе мнение, руководствуясь лишь твоей расой, но я дам тебе возможность проявить себя как личность.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #15868 /* ~Мне большего и не нужно.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #15869 /* ~Выбор за тобой. Скорее всего, я буду прятаться где-нибудь поблизости, если вдруг ты передумаешь.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16644 /* ~Я родом из города Мензоберранзан. Вся моя семья была безжалостно убита, и мне пришлось бежать на поверхность. Когда я добралась до королевств света, предательница Лолт оставила меня. Не знаю, чтобы со мной стало, если бы не помощь великой Шар! Она приняла меня к себе и дала мне волю и силы выжить! Я так счастлива, что встретила тебя, <BROTHERSISTER>, и что ты помогаешь мне приспособиться к жизни на поверхности.~ */
  IF ~~ THEN EXIT
END
